import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

abstract interface class SecretKeyStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

abstract interface class BiometricVerifier {
  Future<bool> isAvailable();
  Future<bool> authenticate(String reason);
}

class InMemorySecretStore implements SecretKeyStore {
  final Map<String, String> _data = {};

  @override
  Future<String?> read(String key) async => _data[key];

  @override
  Future<void> write(String key, String value) async => _data[key] = value;

  @override
  Future<void> delete(String key) async => _data.remove(key);
}

/// Pure Dart app-lock service managing salted PBKDF2 PIN verification,
/// persisted brute-force lockout, auto-lock settings, database encryption key,
/// and optional biometric unlock.
class AppLockService {
  AppLockService({
    required SecretKeyStore secretStore,
    BiometricVerifier? biometricVerifier,
    this.pbkdf2Iterations = 100000,
    int Function()? nowMs,
  }) : _secretStore = secretStore,
       _biometricVerifier = biometricVerifier,
       _nowMs = nowMs ?? (() => DateTime.now().millisecondsSinceEpoch);

  static const _pinHashKey = 'home_book_pin_hash_v1';
  static const _biometricEnabledKey = 'home_book_biometric_enabled';
  static const _dbKeyHexKey = 'home_book_db_key_hex_v1';
  static const _failedAttemptsKey = 'home_book_pin_failed_attempts';
  static const _lockedUntilMsKey = 'home_book_pin_locked_until_ms';
  static const _autoLockMinutesKey = 'home_book_auto_lock_minutes';
  static const _lockOnBackgroundKey = 'home_book_lock_on_background';

  static const int maxAttemptsBeforeLockout = 5;

  final SecretKeyStore _secretStore;
  final BiometricVerifier? _biometricVerifier;
  final int pbkdf2Iterations;
  final int Function() _nowMs;
  final Random _random = Random.secure();

  Future<bool> isPinEnabled() async {
    final stored = await _secretStore.read(_pinHashKey);
    return stored != null && stored.isNotEmpty;
  }

  Future<bool> isBiometricEnabled() async {
    final val = await _secretStore.read(_biometricEnabledKey);
    if (val != 'true') return false;
    final verifier = _biometricVerifier;
    if (verifier == null) return false;
    return verifier.isAvailable();
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await _secretStore.write(_biometricEnabledKey, enabled ? 'true' : 'false');
  }

  Future<int> getAutoLockMinutes() async {
    final val = await _secretStore.read(_autoLockMinutesKey);
    final parsed = int.tryParse(val ?? '');
    if (parsed == null || parsed < 0) return 5;
    return parsed;
  }

  Future<void> setAutoLockMinutes(int minutes) async {
    await _secretStore.write(_autoLockMinutesKey, max(0, minutes).toString());
  }

  Future<bool> isLockOnBackgroundEnabled() async {
    final val = await _secretStore.read(_lockOnBackgroundKey);
    if (val == null) return true; // Secure default when PIN is enabled
    return val == 'true';
  }

  Future<void> setLockOnBackgroundEnabled(bool enabled) async {
    await _secretStore.write(_lockOnBackgroundKey, enabled ? 'true' : 'false');
  }

  Future<int> getFailedAttempts() async {
    final raw = await _secretStore.read(_failedAttemptsKey);
    return int.tryParse(raw ?? '') ?? 0;
  }

  /// Returns remaining lockout cooldown in seconds (`0` when unlocked).
  Future<int> getLockoutRemainingSeconds() async {
    final raw = await _secretStore.read(_lockedUntilMsKey);
    final lockedUntil = int.tryParse(raw ?? '') ?? 0;
    final diffMs = lockedUntil - _nowMs();
    if (diffMs <= 0) return 0;
    return (diffMs / 1000).ceil();
  }

  Future<void> setPin(String pin) async {
    final trimmed = pin.trim();
    if (trimmed.length < 4) {
      throw ArgumentError('PIN must be at least 4 characters');
    }
    final salt = List<int>.generate(16, (_) => _random.nextInt(256));
    final hash = await _derivePinHash(trimmed, salt, pbkdf2Iterations);
    final encoded = jsonEncode({
      'v': 1,
      'iter': pbkdf2Iterations,
      'salt': base64Encode(salt),
      'hash': base64Encode(hash),
    });
    await _secretStore.write(_pinHashKey, encoded);
    await _resetLockout();
  }

  Future<void> disablePin() async {
    await _secretStore.delete(_pinHashKey);
    await _secretStore.write(_biometricEnabledKey, 'false');
    await _resetLockout();
  }

  Future<bool> verifyPin(String pin) async {
    final encoded = await _secretStore.read(_pinHashKey);
    if (encoded == null || encoded.isEmpty) return true;

    if (await getLockoutRemainingSeconds() > 0) {
      return false;
    }

    final decoded = jsonDecode(encoded) as Map<String, dynamic>;
    final iter = decoded['iter'] as int;
    final salt = base64Decode(decoded['salt'] as String);
    final expected = base64Decode(decoded['hash'] as String);
    final actual = await _derivePinHash(pin.trim(), salt, iter);
    final ok = _constantTimeEquals(expected, actual);

    if (ok) {
      await _resetLockout();
    } else {
      final attempts = (await getFailedAttempts()) + 1;
      await _secretStore.write(_failedAttemptsKey, attempts.toString());
      if (attempts >= maxAttemptsBeforeLockout) {
        final step = attempts - maxAttemptsBeforeLockout;
        final cooldownSeconds = min(300, 30 * (1 << min(step, 4)));
        final until = _nowMs() + cooldownSeconds * 1000;
        await _secretStore.write(_lockedUntilMsKey, until.toString());
      }
    }
    return ok;
  }

  Future<void> _resetLockout() async {
    await _secretStore.delete(_failedAttemptsKey);
    await _secretStore.delete(_lockedUntilMsKey);
  }

  Future<bool> tryBiometricUnlock(String reason) async {
    if (!await isBiometricEnabled()) return false;
    final ok = await _biometricVerifier?.authenticate(reason) ?? false;
    if (ok) {
      await _resetLockout();
    }
    return ok;
  }

  /// Gets or generates the persistent 256-bit database encryption key (hex).
  Future<String> getOrCreateDatabaseKeyHex() async {
    final existing = await _secretStore.read(_dbKeyHexKey);
    if (existing != null && existing.length == 64) {
      return existing;
    }
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    await _secretStore.write(_dbKeyHexKey, hex);
    return hex;
  }

  Future<List<int>> _derivePinHash(String pin, List<int> salt, int iterations) async {
    final kdf = Pbkdf2.hmacSha256(iterations: iterations, bits: 256);
    final key = await kdf.deriveKeyFromPassword(password: pin, nonce: salt);
    return key.extractBytes();
  }

  bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
