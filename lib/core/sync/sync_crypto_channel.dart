import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

class SyncAuthException implements Exception {
  const SyncAuthException(this.message);
  final String message;

  @override
  String toString() => 'SyncAuthException: $message';
}

/// Authenticated & encrypted session channel using vetted primitives from
/// `package:cryptography`:
/// - X25519 ephemeral ECDH key exchange
/// - Ed25519 identity signature verification
/// - HKDF-SHA256 key derivation bound to the QR pairing secret + transcript
/// - ChaCha20-Poly1305 AEAD per-frame encryption with monotonic nonces
class SyncCryptoChannel {
  SyncCryptoChannel({
    required SecretKey sendKey,
    required SecretKey receiveKey,
  }) : _sendKey = sendKey,
       _receiveKey = receiveKey;

  final SecretKey _sendKey;
  final SecretKey _receiveKey;
  final Cipher _aead = Chacha20.poly1305Aead();
  int _sendCounter = 0;
  int _recvCounter = 0;

  static Future<SimpleKeyPair> generateIdentityKeyPair() {
    return Ed25519().newKeyPair();
  }

  static Future<String> exportPublicKeyB64(SimpleKeyPair keyPair) async {
    final pub = await keyPair.extractPublicKey();
    return base64Encode(pub.bytes);
  }

  static Future<String> exportPrivateKeySeedB64(SimpleKeyPair keyPair) async {
    final data = await keyPair.extract();
    return base64Encode(data.bytes);
  }

  static Future<SimpleKeyPair> importIdentityKeyPair({
    required String privateKeySeedB64,
    required String publicKeyB64,
  }) async {
    return SimpleKeyPairData(
      base64Decode(privateKeySeedB64),
      publicKey: SimplePublicKey(base64Decode(publicKeyB64), type: KeyPairType.ed25519),
      type: KeyPairType.ed25519,
    );
  }

  static Uint8List _counterNonce(int counter) {
    final bytes = Uint8List(12);
    final bd = ByteData.sublistView(bytes);
    bd.setUint64(4, counter, Endian.big);
    return bytes;
  }

  /// Signs handshake transcript with local Ed25519 key.
  static Future<String> signTranscript({
    required SimpleKeyPair identityKeyPair,
    required List<int> transcriptBytes,
  }) async {
    final sig = await Ed25519().sign(transcriptBytes, keyPair: identityKeyPair);
    return base64Encode(sig.bytes);
  }

  /// Verifies peer's Ed25519 signature over handshake transcript.
  static Future<void> verifyTranscript({
    required String peerPublicKeyB64,
    required List<int> transcriptBytes,
    required String signatureB64,
  }) async {
    final pub = SimplePublicKey(base64Decode(peerPublicKeyB64), type: KeyPairType.ed25519);
    final sig = Signature(base64Decode(signatureB64), publicKey: pub);
    final ok = await Ed25519().verify(transcriptBytes, signature: sig);
    if (!ok) {
      throw const SyncAuthException('Peer identity signature verification failed.');
    }
  }

  /// Derives directional AEAD keys from ephemeral X25519 shared secret,
  /// paired shared PSK, and full handshake transcript.
  static Future<SyncCryptoChannel> deriveFromHandshake({
    required SimpleKeyPair localEphemeral,
    required List<int> remoteEphemeralPubBytes,
    required String pairingSecretB64,
    required List<int> transcriptBytes,
    required bool isInitiator,
  }) async {
    final x25519 = X25519();
    final remotePub = SimplePublicKey(remoteEphemeralPubBytes, type: KeyPairType.x25519);
    final ecdhSecret = await x25519.sharedSecretKey(
      keyPair: localEphemeral,
      remotePublicKey: remotePub,
    );
    final ecdhBytes = await ecdhSecret.extractBytes();
    final pskBytes = base64Decode(pairingSecretB64);

    final hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 64);
    final derived = await hkdf.deriveKey(
      secretKey: SecretKey([...ecdhBytes, ...pskBytes]),
      nonce: transcriptBytes,
      info: utf8.encode('home-book-sync-v1'),
    );
    final allKeyBytes = await derived.extractBytes();
    final c2s = SecretKey(allKeyBytes.sublist(0, 32));
    final s2c = SecretKey(allKeyBytes.sublist(32, 64));

    return SyncCryptoChannel(
      sendKey: isInitiator ? c2s : s2c,
      receiveKey: isInitiator ? s2c : c2s,
    );
  }

  Future<Uint8List> encryptJson(Map<String, dynamic> message) async {
    final nonce = _counterNonce(_sendCounter++);
    final box = await _aead.encrypt(
      utf8.encode(jsonEncode(message)),
      secretKey: _sendKey,
      nonce: nonce,
      aad: nonce,
    );
    return Uint8List.fromList([...box.cipherText, ...box.mac.bytes]);
  }

  Future<Map<String, dynamic>> decryptJson(Uint8List frame) async {
    if (frame.length < 16) {
      throw const SyncAuthException('Encrypted sync frame is truncated.');
    }
    final nonce = _counterNonce(_recvCounter++);
    final cipherText = frame.sublist(0, frame.length - 16);
    final macBytes = frame.sublist(frame.length - 16);
    try {
      final clear = await _aead.decrypt(
        SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes)),
        secretKey: _receiveKey,
        aad: nonce,
      );
      return jsonDecode(utf8.decode(clear)) as Map<String, dynamic>;
    } on SecretBoxAuthenticationError {
      throw const SyncAuthException('Encrypted sync frame failed authentication.');
    }
  }
}
