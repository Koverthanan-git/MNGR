import 'dart:async';

import 'package:bonsoir/bonsoir.dart';

import 'sync_models.dart';

/// mDNS/DNS-SD discovery adapter using `bonsoir` (`_homebook._tcp`).
/// Falls back cleanly when mDNS is unavailable on a network or platform.
class MdnsSyncDiscovery {
  static const String serviceType = '_homebook._tcp';

  BonsoirBroadcast? _broadcast;
  BonsoirDiscovery? _discovery;
  StreamSubscription<BonsoirDiscoveryEvent>? _sub;
  final Map<String, DiscoveredPeer> _peers = {};

  Future<void> startAdvertising({
    required String deviceId,
    required String deviceName,
    required int port,
  }) async {
    try {
      await stopAdvertising();
      final service = BonsoirService(
        name: 'HomeBook-${deviceId.substring(0, deviceId.length >= 6 ? 6 : deviceId.length)}',
        type: serviceType,
        port: port,
        attributes: {
          'deviceId': deviceId,
          'deviceName': deviceName,
        },
      );
      _broadcast = BonsoirBroadcast(service: service);
      await _broadcast!.initialize();
      await _broadcast!.start();
    } on Object {
      // Manual IP fallback remains available if mDNS fails.
    }
  }

  Future<void> stopAdvertising() async {
    try {
      await _broadcast?.stop();
    } on Object {
      // Ignore stop errors.
    }
    _broadcast = null;
  }

  Future<void> startDiscovery({
    required String localDeviceId,
    required void Function(List<DiscoveredPeer> peers) onPeersChanged,
  }) async {
    try {
      await stopDiscovery();
      _discovery = BonsoirDiscovery(type: serviceType);
      await _discovery!.initialize();
      _sub = _discovery!.eventStream?.listen((event) {
        final service = event.service;
        if (service == null) return;
        final deviceId = service.attributes['deviceId'] ?? '';
        if (deviceId.isEmpty || deviceId == localDeviceId) return;

        if (event is BonsoirDiscoveryServiceResolvedEvent) {
          final host = service.hostAddresses.firstWhere(
            (addr) => !addr.contains(':'),
            orElse: () => service.hostAddresses.firstOrNull ?? '',
          );
          if (host.isNotEmpty) {
            _peers[deviceId] = DiscoveredPeer(
              deviceId: deviceId,
              deviceName: service.attributes['deviceName'] ?? service.name,
              host: host,
              port: service.port,
            );
            onPeersChanged(_peers.values.toList(growable: false));
          }
        } else if (event is BonsoirDiscoveryServiceFoundEvent) {
          event.service.resolve(_discovery!.serviceResolver);
        } else if (event is BonsoirDiscoveryServiceLostEvent) {
          _peers.remove(deviceId);
          onPeersChanged(_peers.values.toList(growable: false));
        }
      });
      await _discovery!.start();
    } on Object {
      // Manual IP fallback remains available.
    }
  }

  Future<void> stopDiscovery() async {
    await _sub?.cancel();
    _sub = null;
    try {
      await _discovery?.stop();
    } on Object {
      // Ignore.
    }
    _discovery = null;
    _peers.clear();
  }
}
