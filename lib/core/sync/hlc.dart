/// Hybrid Logical Clock timestamp formatted as `<wallMs>:<counter>:<deviceId>`.
/// Provides total deterministic ordering across offline devices.
class HlcTimestamp implements Comparable<HlcTimestamp> {
  const HlcTimestamp({
    required this.wallMs,
    required this.counter,
    required this.deviceId,
  });

  final int wallMs;
  final int counter;
  final String deviceId;

  String encode() => '$wallMs:$counter:$deviceId';

  static HlcTimestamp parse(String encoded) {
    final firstColon = encoded.indexOf(':');
    final secondColon = encoded.indexOf(':', firstColon + 1);
    if (firstColon <= 0 || secondColon <= firstColon + 1) {
      throw FormatException('Invalid HLC timestamp: "$encoded"');
    }
    final wallMs = int.parse(encoded.substring(0, firstColon));
    final counter = int.parse(encoded.substring(firstColon + 1, secondColon));
    final deviceId = encoded.substring(secondColon + 1);
    if (deviceId.isEmpty) {
      throw FormatException('Missing deviceId in HLC timestamp: "$encoded"');
    }
    return HlcTimestamp(wallMs: wallMs, counter: counter, deviceId: deviceId);
  }

  @override
  int compareTo(HlcTimestamp other) {
    final wallCmp = wallMs.compareTo(other.wallMs);
    if (wallCmp != 0) return wallCmp;
    final counterCmp = counter.compareTo(other.counter);
    if (counterCmp != 0) return counterCmp;
    return deviceId.compareTo(other.deviceId);
  }

  @override
  bool operator ==(Object other) =>
      other is HlcTimestamp &&
      other.wallMs == wallMs &&
      other.counter == counter &&
      other.deviceId == deviceId;

  @override
  int get hashCode => Object.hash(wallMs, counter, deviceId);

  @override
  String toString() => encode();
}

class ClockSkewException implements Exception {
  const ClockSkewException(this.message);
  final String message;

  @override
  String toString() => 'ClockSkewException: $message';
}

class HlcClock {
  HlcClock({
    required this.deviceId,
    int Function()? nowMs,
    this.maxSkewMs = 5 * 60 * 1000,
  }) : _nowMs = nowMs ?? (() => DateTime.now().millisecondsSinceEpoch);

  final String deviceId;
  final int Function() _nowMs;
  final int maxSkewMs;

  int _lastWallMs = 0;
  int _counter = 0;

  HlcTimestamp get current => HlcTimestamp(
        wallMs: _lastWallMs,
        counter: _counter,
        deviceId: deviceId,
      );

  HlcTimestamp tick() {
    final physical = _nowMs();
    if (physical > _lastWallMs) {
      _lastWallMs = physical;
      _counter = 0;
    } else {
      _counter += 1;
    }
    return current;
  }

  HlcTimestamp receive(HlcTimestamp remote) {
    final physical = _nowMs();
    if ((remote.wallMs - physical).abs() > maxSkewMs) {
      throw ClockSkewException(
        'Remote clock differs by more than ${maxSkewMs ~/ 60000} minutes. Please fix device time.',
      );
    }

    final maxWall = [physical, _lastWallMs, remote.wallMs].reduce((a, b) => a > b ? a : b);
    if (maxWall == _lastWallMs && maxWall == remote.wallMs) {
      _counter = (_counter > remote.counter ? _counter : remote.counter) + 1;
    } else if (maxWall == _lastWallMs) {
      _counter += 1;
    } else if (maxWall == remote.wallMs) {
      _lastWallMs = remote.wallMs;
      _counter = remote.counter + 1;
    } else {
      _lastWallMs = physical;
      _counter = 0;
    }
    return current;
  }
}
