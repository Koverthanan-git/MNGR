import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'hlc.dart';
import 'sync_crypto_channel.dart';
import 'sync_engine.dart';
import 'sync_models.dart';

class SyncSessionSummary {
  const SyncSessionSummary({
    required this.peerDeviceId,
    required this.peerDeviceName,
    required this.sentOps,
    required this.receivedApplied,
    required this.receivedDuplicates,
    required this.receivedRejected,
    required this.conflictsAdded,
  });

  final String peerDeviceId;
  final String peerDeviceName;
  final int sentOps;
  final int receivedApplied;
  final int receivedDuplicates;
  final int receivedRejected;
  final int conflictsAdded;
}

/// Length-prefixed TCP socket reader/writer for encrypted P2P sync frames.
class _FramedSocket {
  _FramedSocket(this.socket) : _sub = null {
    _sub = socket.listen(
      _onData,
      onDone: _onDone,
      onError: _onError,
      cancelOnError: true,
    );
  }

  final Socket socket;
  StreamSubscription<Uint8List>? _sub;
  final BytesBuilder _buffer = BytesBuilder(copy: false);
  Completer<Uint8List>? _waiter;
  int _expectedLen = -1;
  bool _closed = false;
  Object? _error;

  void _onData(Uint8List chunk) {
    _buffer.add(chunk);
    _tryComplete();
  }

  void _onDone() {
    _closed = true;
    _tryComplete();
  }

  void _onError(Object err) {
    _error = err;
    _closed = true;
    _tryComplete();
  }

  void _tryComplete() {
    final waiter = _waiter;
    if (waiter == null || waiter.isCompleted) return;

    final bytes = _buffer.toBytes();
    if (_expectedLen < 0 && bytes.length >= 4) {
      _expectedLen = ByteData.sublistView(bytes).getUint32(0, Endian.big);
      if (_expectedLen > 16 * 1024 * 1024) {
        waiter.completeError(const SyncAuthException('Sync frame exceeds 16 MB limit.'));
        return;
      }
    }
    if (_expectedLen >= 0 && bytes.length >= 4 + _expectedLen) {
      final frame = Uint8List.fromList(bytes.sublist(4, 4 + _expectedLen));
      final rest = bytes.sublist(4 + _expectedLen);
      _buffer.clear();
      if (rest.isNotEmpty) _buffer.add(rest);
      _expectedLen = -1;
      _waiter = null;
      waiter.complete(frame);
      return;
    }
    if (_closed) {
      _waiter = null;
      waiter.completeError(_error ?? const SocketException('Peer disconnected'));
    }
  }

  Future<Uint8List> readFrame({Duration timeout = const Duration(seconds: 20)}) {
    final waiter = Completer<Uint8List>();
    _waiter = waiter;
    _tryComplete();
    return waiter.future.timeout(timeout);
  }

  Future<void> writeFrame(Uint8List payload) async {
    final header = ByteData(4)..setUint32(0, payload.length, Endian.big);
    socket.add(header.buffer.asUint8List());
    socket.add(payload);
    await socket.flush();
  }

  Future<void> close() async {
    await _sub?.cancel();
    await socket.close();
  }
}

/// Direct peer-to-peer encrypted TCP sync server & client.
/// Any two paired devices can sync directly without a central server.
class SyncTransport {
  SyncTransport({
    required SyncEngine engine,
    this.defaultPort = 48721,
  }) : _engine = engine;

  final SyncEngine _engine;
  final int defaultPort;
  ServerSocket? _server;

  int? get listeningPort => _server?.port;
  bool get isRunning => _server != null;

  Future<int> startServer({
    int? port,
    void Function(SyncSessionSummary)? onSyncComplete,
    void Function(Object error, StackTrace stack)? onServerError,
  }) async {
    if (_server != null) return _server!.port;
    final bindPort = port ?? defaultPort;
    _server = await ServerSocket.bind(InternetAddress.anyIPv4, bindPort, shared: true);
    _server!.listen((socket) async {
      try {
        final summary = await _handleServerConnection(socket);
        onSyncComplete?.call(summary);
      } on Object catch (e, st) {
        onServerError?.call(e, st);
        await socket.close();
      }
    });
    return _server!.port;
  }

  Future<void> stopServer() async {
    final s = _server;
    _server = null;
    await s?.close();
  }

  static Future<String> getLocalIpv4Address() async {
    try {
      final ifaces = await NetworkInterface.list(type: InternetAddressType.IPv4);
      for (final iface in ifaces) {
        for (final addr in iface.addresses) {
          if (!addr.isLoopback) return addr.address;
        }
      }
    } on Object {
      // Fallback below.
    }
    return '127.0.0.1';
  }

  Future<SyncSessionSummary> syncWithPeer({
    required String host,
    required int port,
    required PairedDeviceRecord peer,
    required String localDeviceName,
    required String localMemberId,
  }) async {
    final identity = await _engine.ensureIdentity(
      defaultDeviceName: localDeviceName,
      memberId: localMemberId,
    );
    final identityKp = await SyncCryptoChannel.importIdentityKeyPair(
      privateKeySeedB64: identity.ed25519PrivateKeyB64,
      publicKeyB64: identity.ed25519PublicKeyB64,
    );

    final socket = await Socket.connect(host, port, timeout: const Duration(seconds: 10));
    final framed = _FramedSocket(socket);
    try {
      final x25519 = X25519();
      final ephKp = await x25519.newKeyPair();
      final ephPub = await ephKp.extractPublicKey();
      final nonce = _randomBytes(16);

      // Step 1: Client hello
      await framed.writeFrame(
        utf8.encode(
          jsonEncode({
            'deviceId': identity.deviceId,
            'ephPubB64': base64Encode(ephPub.bytes),
            'nonceB64': base64Encode(nonce),
            'wallMs': _engine.clock.tick().wallMs,
          }),
        ),
      );

      // Step 2: Server hello + signature
      final srvMsg = jsonDecode(utf8.decode(await framed.readFrame())) as Map<String, dynamic>;
      if (srvMsg['error'] != null) {
        throw SyncAuthException(srvMsg['error'] as String);
      }
      final srvDeviceId = srvMsg['deviceId'] as String;
      if (srvDeviceId != peer.deviceId) {
        throw const SyncAuthException('Connected device ID does not match paired peer.');
      }
      final srvWallMs = srvMsg['wallMs'] as int;
      _checkClockSkew(srvWallMs);

      final srvEphPubBytes = base64Decode(srvMsg['ephPubB64'] as String);
      final srvNonce = base64Decode(srvMsg['nonceB64'] as String);
      final transcript = _buildTranscript(
        clientDeviceId: identity.deviceId,
        clientEphPub: ephPub.bytes,
        clientNonce: nonce,
        serverDeviceId: srvDeviceId,
        serverEphPub: srvEphPubBytes,
        serverNonce: srvNonce,
      );

      await SyncCryptoChannel.verifyTranscript(
        peerPublicKeyB64: peer.publicKeyB64,
        transcriptBytes: transcript,
        signatureB64: srvMsg['sigB64'] as String,
      );

      // Step 3: Client signature
      final clientSig = await SyncCryptoChannel.signTranscript(
        identityKeyPair: identityKp,
        transcriptBytes: transcript,
      );
      await framed.writeFrame(utf8.encode(jsonEncode({'sigB64': clientSig})));

      // Encrypted session established
      final channel = await SyncCryptoChannel.deriveFromHandshake(
        localEphemeral: ephKp,
        remoteEphemeralPubBytes: srvEphPubBytes,
        pairingSecretB64: peer.sharedSecretB64,
        transcriptBytes: transcript,
        isInitiator: true,
      );

      // Step 4: Send our haveVector
      final localHave = await _engine.getHaveVector();
      await framed.writeFrame(
        await channel.encryptJson({'type': 'HAVE', 'have': localHave}),
      );

      // Step 5: Receive server's haveVector + missing ops for us
      final srvData = await channel.decryptJson(await framed.readFrame());
      final peerHave = _decodeVector(srvData['have'] as Map<String, dynamic>);
      final incomingOps = (srvData['ops'] as List<dynamic>)
          .map((e) => SyncOp.fromJson(e as Map<String, dynamic>))
          .toList(growable: false);

      // Step 6: Send our missing ops for server
      final outgoingOps = await _engine.getMissingOps(peerHave);
      await framed.writeFrame(
        await channel.encryptJson({
          'type': 'OPS',
          'have': localHave,
          'ops': outgoingOps.map((o) => o.toJson()).toList(),
        }),
      );

      // Step 7: Apply incoming ops locally
      final applyRes = await _engine.applyIncomingOps(incomingOps);

      // Step 8: Read server ACK
      final ack = await channel.decryptJson(await framed.readFrame());
      final finalPeerHave = _decodeVector(ack['have'] as Map<String, dynamic>);
      await _engine.markPeerSynced(
        deviceId: peer.deviceId,
        peerHaveVector: finalPeerHave,
        ip: host,
        port: port,
      );

      return SyncSessionSummary(
        peerDeviceId: peer.deviceId,
        peerDeviceName: peer.deviceName,
        sentOps: outgoingOps.length,
        receivedApplied: applyRes.appliedOps,
        receivedDuplicates: applyRes.skippedDuplicates,
        receivedRejected: applyRes.rejectedOps,
        conflictsAdded: applyRes.conflictsAdded,
      );
    } finally {
      await framed.close();
    }
  }

  Future<SyncSessionSummary> _handleServerConnection(Socket socket) async {
    final framed = _FramedSocket(socket);
    try {
      final cliMsg = jsonDecode(utf8.decode(await framed.readFrame())) as Map<String, dynamic>;
      final cliDeviceId = cliMsg['deviceId'] as String;
      final peer = await _engine.getPairedDevice(cliDeviceId);
      if (peer == null) {
        await framed.writeFrame(utf8.encode(jsonEncode({'error': 'Device is not paired.'})));
        throw const SyncAuthException('Rejected unpaired peer.');
      }

      final cliWallMs = cliMsg['wallMs'] as int;
      try {
        _checkClockSkew(cliWallMs);
      } on ClockSkewException catch (e) {
        await framed.writeFrame(utf8.encode(jsonEncode({'error': e.message})));
        rethrow;
      }

      final identity = await _engine.ensureIdentity(
        defaultDeviceName: 'Home Book Device',
        memberId: 'member_owner',
      );
      final identityKp = await SyncCryptoChannel.importIdentityKeyPair(
        privateKeySeedB64: identity.ed25519PrivateKeyB64,
        publicKeyB64: identity.ed25519PublicKeyB64,
      );

      final cliEphPubBytes = base64Decode(cliMsg['ephPubB64'] as String);
      final cliNonce = base64Decode(cliMsg['nonceB64'] as String);

      final x25519 = X25519();
      final srvEphKp = await x25519.newKeyPair();
      final srvEphPub = await srvEphKp.extractPublicKey();
      final srvNonce = _randomBytes(16);

      final transcript = _buildTranscript(
        clientDeviceId: cliDeviceId,
        clientEphPub: cliEphPubBytes,
        clientNonce: cliNonce,
        serverDeviceId: identity.deviceId,
        serverEphPub: srvEphPub.bytes,
        serverNonce: srvNonce,
      );

      final srvSig = await SyncCryptoChannel.signTranscript(
        identityKeyPair: identityKp,
        transcriptBytes: transcript,
      );
      await framed.writeFrame(
        utf8.encode(
          jsonEncode({
            'deviceId': identity.deviceId,
            'ephPubB64': base64Encode(srvEphPub.bytes),
            'nonceB64': base64Encode(srvNonce),
            'wallMs': _engine.clock.tick().wallMs,
            'sigB64': srvSig,
          }),
        ),
      );

      // Verify client signature
      final cliSigMsg = jsonDecode(utf8.decode(await framed.readFrame())) as Map<String, dynamic>;
      await SyncCryptoChannel.verifyTranscript(
        peerPublicKeyB64: peer.publicKeyB64,
        transcriptBytes: transcript,
        signatureB64: cliSigMsg['sigB64'] as String,
      );

      final channel = await SyncCryptoChannel.deriveFromHandshake(
        localEphemeral: srvEphKp,
        remoteEphemeralPubBytes: cliEphPubBytes,
        pairingSecretB64: peer.sharedSecretB64,
        transcriptBytes: transcript,
        isInitiator: false,
      );

      // Receive client's HAVE vector
      final cliHaveMsg = await channel.decryptJson(await framed.readFrame());
      final peerHave = _decodeVector(cliHaveMsg['have'] as Map<String, dynamic>);

      // Send our missing ops + our HAVE vector
      final localHave = await _engine.getHaveVector();
      final outgoingOps = await _engine.getMissingOps(peerHave);
      await framed.writeFrame(
        await channel.encryptJson({
          'type': 'OPS',
          'have': localHave,
          'ops': outgoingOps.map((o) => o.toJson()).toList(),
        }),
      );

      // Receive client's missing ops
      final cliOpsMsg = await channel.decryptJson(await framed.readFrame());
      final incomingOps = (cliOpsMsg['ops'] as List<dynamic>)
          .map((e) => SyncOp.fromJson(e as Map<String, dynamic>))
          .toList(growable: false);

      final applyRes = await _engine.applyIncomingOps(incomingOps);
      final updatedHave = await _engine.getHaveVector();
      await framed.writeFrame(
        await channel.encryptJson({'type': 'ACK', 'have': updatedHave}),
      );

      await _engine.markPeerSynced(
        deviceId: peer.deviceId,
        peerHaveVector: peerHave,
        ip: socket.remoteAddress.address,
      );

      return SyncSessionSummary(
        peerDeviceId: peer.deviceId,
        peerDeviceName: peer.deviceName,
        sentOps: outgoingOps.length,
        receivedApplied: applyRes.appliedOps,
        receivedDuplicates: applyRes.skippedDuplicates,
        receivedRejected: applyRes.rejectedOps,
        conflictsAdded: applyRes.conflictsAdded,
      );
    } finally {
      await framed.close();
    }
  }

  void _checkClockSkew(int remoteWallMs) {
    final localWallMs = _engine.clock.tick().wallMs;
    if ((remoteWallMs - localWallMs).abs() > _engine.clock.maxSkewMs) {
      throw ClockSkewException(
        'Remote clock differs by more than ${_engine.clock.maxSkewMs ~/ 60000} minutes. Please fix device time.',
      );
    }
  }

  List<int> _buildTranscript({
    required String clientDeviceId,
    required List<int> clientEphPub,
    required List<int> clientNonce,
    required String serverDeviceId,
    required List<int> serverEphPub,
    required List<int> serverNonce,
  }) {
    return utf8.encode(
      jsonEncode({
        'proto': 'home-book-sync-v1',
        'cId': clientDeviceId,
        'cEph': base64Encode(clientEphPub),
        'cN': base64Encode(clientNonce),
        'sId': serverDeviceId,
        'sEph': base64Encode(serverEphPub),
        'sN': base64Encode(serverNonce),
      }),
    );
  }

  Map<String, int> _decodeVector(Map<String, dynamic> raw) {
    return raw.map((k, v) => MapEntry(k, (v as num).toInt()));
  }

  Uint8List _randomBytes(int length) {
    final rng = Random.secure();
    return Uint8List.fromList(List<int>.generate(length, (_) => rng.nextInt(256)));
  }
}
