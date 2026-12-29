import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

import '../database/app_database.dart';
import 'app_lock_service.dart';

/// OS keystore wrapper with a per-session in-memory cache so the OS Keychain
/// is queried at most once per key (used only for the master DB encryption key).
class FlutterSecureKeyStore implements SecretKeyStore {
  FlutterSecureKeyStore([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          const FlutterSecureStorage(
            mOptions: MacOsOptions(usesDataProtectionKeychain: false),
          );

  final FlutterSecureStorage _storage;
  final Map<String, String?> _cache = {};

  @override
  Future<String?> read(String key) async {
    if (_cache.containsKey(key)) return _cache[key];
    final val = await _storage.read(key: key);
    _cache[key] = val;
    return val;
  }

  @override
  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
    _cache[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    await _storage.delete(key: key);
    _cache.remove(key);
  }
}

/// Stores PIN hash, brute-force lockout counters, and auto-lock settings inside
/// the already-encrypted SQLite3MultipleCiphers `app_settings` table so UI
/// interactions never trigger repeated OS Keychain prompts.
class EncryptedDbSecretKeyStore implements SecretKeyStore {
  EncryptedDbSecretKeyStore(this._db);

  static const _prefix = '__sec__';
  final AppDatabase _db;
  final Map<String, String?> _cache = {};

  @override
  Future<String?> read(String key) async {
    if (_cache.containsKey(key)) return _cache[key];
    final row = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals('$_prefix$key')))
        .getSingleOrNull();
    _cache[key] = row?.value;
    return row?.value;
  }

  @override
  Future<void> write(String key, String value) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(key: '$_prefix$key', value: value),
        );
    _cache[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    await (_db.delete(_db.appSettings)
          ..where((t) => t.key.equals('$_prefix$key')))
        .go();
    _cache.remove(key);
  }
}

class LocalAuthBiometricVerifier implements BiometricVerifier {
  LocalAuthBiometricVerifier([LocalAuthentication? auth])
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<bool> isAvailable() async {
    try {
      final supported = await _auth.isDeviceSupported();
      final canCheck = await _auth.canCheckBiometrics;
      return supported || canCheck;
    } on Object {
      return false;
    }
  }

  @override
  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(localizedReason: reason);
    } on Object {
      return false;
    }
  }
}
