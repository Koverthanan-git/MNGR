import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../core/sync/sync_models.dart';
import '../core/sync/sync_transport.dart';
import 'providers.dart';

class SyncScreen extends ConsumerStatefulWidget {
  const SyncScreen({super.key});

  @override
  ConsumerState<SyncScreen> createState() => _SyncScreenState();
}

class _SyncScreenState extends ConsumerState<SyncScreen> {
  List<DiscoveredPeer> _discovered = const [];
  bool _serverRunning = false;
  int? _port;
  String? _localIp;
  PairingPayload? _myPairing;
  String? _statusMsg;
  bool _busy = false;

  final _manualIpCtrl = TextEditingController();
  final _manualPortCtrl = TextEditingController(text: '48721');

  @override
  void initState() {
    super.initState();
    _initNetwork();
  }

  Future<void> _initNetwork() async {
    final ip = await SyncTransport.getLocalIpv4Address();
    final transport = ref.read(syncTransportProvider);
    final engine = ref.read(syncEngineProvider);
    final mdns = ref.read(mdnsDiscoveryProvider);

    final snap = ref.read(homeBookControllerProvider).value;
    final memberName = snap?.activeMember.name ?? 'Owner';
    final memberId = snap?.activeMember.id ?? 'member_owner';

    int? port;
    try {
      port = await transport.startServer(
        onSyncComplete: (summary) {
          if (!mounted) return;
          setState(() {
            _statusMsg =
                'Synced with ${summary.peerDeviceName}: sent ${summary.sentOps}, applied ${summary.receivedApplied}, rejected ${summary.receivedRejected}.';
          });
          ref.read(homeBookControllerProvider.notifier).refresh();
        },
      );
      await mdns.startAdvertising(
        deviceId: engine.localDeviceId,
        deviceName: Platform.localHostname.isNotEmpty ? Platform.localHostname : memberName,
        port: port,
      );
      await mdns.startDiscovery(
        localDeviceId: engine.localDeviceId,
        onPeersChanged: (peers) {
          if (mounted) setState(() => _discovered = peers);
        },
      );
    } on Object catch (e) {
      if (mounted) setState(() => _statusMsg = 'Server bind failed: $e');
    }

    if (snap != null && port != null) {
      final pairing = await engine.createPairingPayload(
        deviceName: Platform.localHostname.isNotEmpty ? Platform.localHostname : 'Home Book',
        activeMember: snap.activeMember,
        ip: ip,
        port: port,
      );
      if (mounted) {
        setState(() {
          _myPairing = pairing;
          _localIp = ip;
          _port = port;
          _serverRunning = true;
        });
      }
    } else if (mounted) {
      setState(() {
        _localIp = ip;
        _port = port;
        _serverRunning = port != null;
        if (memberId.isNotEmpty) {
          _statusMsg ??= 'Listening on $ip:$port';
        }
      });
    }
  }

  Future<void> _showMyQrDialog(HomeBookSnapshot snap) async {
    final engine = ref.read(syncEngineProvider);
    final ip = _localIp ?? await SyncTransport.getLocalIpv4Address();
    final port = _port ?? 48721;
    final payload = _myPairing ??
        await engine.createPairingPayload(
          deviceName: Platform.localHostname.isNotEmpty ? Platform.localHostname : 'Home Book',
          activeMember: snap.activeMember,
          ip: ip,
          port: port,
        );
    _myPairing = payload;
    final encoded = payload.encode();
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pair This Device (QR / Code)'),
        content: SizedBox(
          width: 340,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                QrImageView(data: encoded, size: 220, backgroundColor: Colors.white),
                const SizedBox(height: 8),
                Text('IP: $ip:$port', style: Theme.of(ctx).textTheme.bodySmall),
                const SizedBox(height: 8),
                SelectableText(
                  encoded,
                  maxLines: 3,
                  style: const TextStyle(fontSize: 10),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.copy, size: 16),
            label: const Text('Copy Code'),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: encoded));
              ScaffoldMessenger.of(ctx).showSnackBar(
                const SnackBar(content: Text('Pairing code copied.')),
              );
            },
          ),
          FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  Future<void> _pairFromCodeDialog() async {
    final ctrl = TextEditingController();
    String? error;
    final supportsCamera = Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Pair With Another Device'),
          content: SizedBox(
            width: 360,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (supportsCamera)
                    OutlinedButton.icon(
                      icon: const Icon(Icons.qr_code_scanner),
                      label: const Text('Scan QR Code with Camera'),
                      onPressed: () async {
                        final scanned = await Navigator.push<String>(
                          ctx,
                          MaterialPageRoute(builder: (_) => const _QrScannerPage()),
                        );
                        if (scanned != null && scanned.isNotEmpty) {
                          ctrl.text = scanned;
                        }
                      },
                    ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: ctrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Paste Pairing Code',
                      errorText: error,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                try {
                  final payload = PairingPayload.decode(ctrl.text);
                  await ref.read(syncEngineProvider).savePairedDevice(payload);
                  await ref.read(homeBookControllerProvider.notifier).refresh();
                  if (ctx.mounted) Navigator.pop(ctx);
                } on Object catch (e) {
                  setLocal(() => error = 'Invalid pairing code: $e');
                }
              },
              child: const Text('Pair Device'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _syncWith(PairedDeviceRecord peer, {String? hostOverride, int? portOverride}) async {
    final snap = ref.read(homeBookControllerProvider).value;
    if (snap == null) return;
    final host = (hostOverride ?? peer.lastIp ?? '').trim();
    final port = portOverride ?? peer.lastPort ?? 48721;
    if (host.isEmpty) {
      setState(() => _statusMsg = 'Enter peer IP address or wait for Wi-Fi discovery.');
      return;
    }

    setState(() {
      _busy = true;
      _statusMsg = 'Syncing with ${peer.deviceName} ($host:$port)...';
    });
    try {
      final summary = await ref.read(syncTransportProvider).syncWithPeer(
            host: host,
            port: port,
            peer: peer,
            localDeviceName: Platform.localHostname.isNotEmpty ? Platform.localHostname : 'Home Book',
            localMemberId: snap.activeMember.id,
          );
      await ref.read(homeBookControllerProvider.notifier).refresh();
      if (mounted) {
        setState(() {
          _busy = false;
          _statusMsg =
              'Synced with ${summary.peerDeviceName}: sent ${summary.sentOps}, applied ${summary.receivedApplied}, duplicates ${summary.receivedDuplicates}, conflicts ${summary.conflictsAdded}.';
        });
      }
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _statusMsg = 'Sync failed: $e';
        });
      }
    }
  }

  @override
  void dispose() {
    _manualIpCtrl.dispose();
    _manualPortCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final lastSync = snap.lastSyncIso == null
            ? 'Never'
            : snap.lastSyncIso!.replaceFirst('T', ' ').substring(0, 19);

        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Local-Network Sync (No Cloud)', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Text(
                      'Status: ${_serverRunning ? 'Listening on ${_localIp ?? '...'}:${_port ?? '...'}' : 'Starting server...'}',
                    ),
                    Text('Last sync: $lastSync · Pending changes: ${snap.pendingSyncCount}'),
                    if (_statusMsg != null) ...[
                      const SizedBox(height: 6),
                      Text(_statusMsg!, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          icon: const Icon(Icons.qr_code, size: 16),
                          label: const Text('Show Pairing QR'),
                          onPressed: () => _showMyQrDialog(snap),
                        ),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.qr_code_scanner, size: 16),
                          label: const Text('Pair Device'),
                          onPressed: _pairFromCodeDialog,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Paired Devices (${snap.pairedDevices.length})', style: Theme.of(context).textTheme.titleSmall),
                    const Divider(height: 12),
                    if (snap.pairedDevices.isEmpty)
                      const Text('No paired devices yet. Show QR on one device and scan/paste on the other.')
                    else
                      for (final peer in snap.pairedDevices)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text('${peer.deviceName} (${peer.lastIp ?? 'no IP'}:${peer.lastPort ?? 48721})'),
                          subtitle: Text('Last sync: ${peer.lastSyncedAtIso ?? 'Never'}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              FilledButton.tonal(
                                onPressed: _busy ? null : () => _syncWith(peer),
                                child: const Text('Sync Now'),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, size: 18),
                                onPressed: () async {
                                  await ref.read(syncEngineProvider).removePairedDevice(peer.deviceId);
                                  await ref.read(homeBookControllerProvider.notifier).refresh();
                                },
                              ),
                            ],
                          ),
                        ),
                    if (snap.pairedDevices.isNotEmpty) ...[
                      const Divider(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SizedBox(
                            width: 170,
                            child: TextField(
                              controller: _manualIpCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Manual IP fallback',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 90,
                            child: TextField(
                              controller: _manualPortCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Port',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                            ),
                          ),
                          OutlinedButton(
                            onPressed: _busy
                                ? null
                                : () => _syncWith(
                                      snap.pairedDevices.first,
                                      hostOverride: _manualIpCtrl.text,
                                      portOverride: int.tryParse(_manualPortCtrl.text) ?? 48721,
                                    ),
                            child: const Text('Sync via IP'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (_discovered.isNotEmpty) ...[
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nearby on Wi-Fi (mDNS)', style: Theme.of(context).textTheme.titleSmall),
                      for (final d in _discovered)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(d.deviceName),
                          subtitle: Text('${d.host}:${d.port}'),
                          trailing: snap.pairedDevices.any((p) => p.deviceId == d.deviceId)
                              ? FilledButton.tonal(
                                  onPressed: _busy
                                      ? null
                                      : () {
                                          final peer = snap.pairedDevices.firstWhere(
                                            (p) => p.deviceId == d.deviceId,
                                          );
                                          _syncWith(peer, hostOverride: d.host, portOverride: d.port);
                                        },
                                  child: const Text('Sync'),
                                )
                              : const Text('Unpaired'),
                        ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Needs Review (${snap.syncConflicts.length})',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const Divider(height: 12),
                    if (snap.syncConflicts.isEmpty)
                      const Text('No sync conflicts.')
                    else
                      for (final c in snap.syncConflicts)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text('${c.ruleCode}: ${c.description}'),
                          subtitle: Text(c.createdAtIso),
                          trailing: TextButton(
                            onPressed: () async {
                              await ref.read(syncEngineProvider).resolveConflict(c.id);
                              await ref.read(homeBookControllerProvider.notifier).refresh();
                            },
                            child: const Text('Resolve'),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _QrScannerPage extends StatelessWidget {
  const _QrScannerPage();

  @override
  Widget build(BuildContext context) {
    var popped = false;
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Device QR Code')),
      body: MobileScanner(
        onDetect: (capture) {
          if (popped) return;
          final raw = capture.barcodes.firstOrNull?.rawValue;
          if (raw != null && raw.isNotEmpty) {
            popped = true;
            Navigator.pop(context, raw);
          }
        },
      ),
    );
  }
}
