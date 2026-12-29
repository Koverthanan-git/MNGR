import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

class BackupDecryptionException implements Exception {
  const BackupDecryptionException(this.message);
  final String message;

  @override
  String toString() => 'BackupDecryptionException: $message';
}

/// Encrypts and authenticates `.hbbackup` snapshots using PBKDF2-HMAC-SHA256
/// and ChaCha20-Poly1305 AEAD.
class BackupCrypto {
  BackupCrypto({this.pbkdf2Iterations = 150000});

  static const String formatId = 'HBBAK1';

  final int pbkdf2Iterations;
  final Random _random = Random.secure();

  Future<String> encryptJson(Map<String, dynamic> payload, String passphrase) async {
    if (passphrase.isEmpty) {
      throw ArgumentError('Backup passphrase cannot be empty');
    }
    final salt = List<int>.generate(16, (_) => _random.nextInt(256));
    final key = await _deriveKey(passphrase, salt, pbkdf2Iterations);

    final cipher = Chacha20.poly1305Aead();
    final nonce = cipher.newNonce();
    final plainBytes = utf8.encode(jsonEncode(payload));
    final secretBox = await cipher.encrypt(
      plainBytes,
      secretKey: key,
      nonce: nonce,
      aad: utf8.encode(formatId),
    );

    return jsonEncode({
      'format': formatId,
      'kdf': 'pbkdf2-hmac-sha256',
      'iterations': pbkdf2Iterations,
      'salt': base64Encode(salt),
      'nonce': base64Encode(secretBox.nonce),
      'ciphertext': base64Encode(secretBox.cipherText),
      'mac': base64Encode(secretBox.mac.bytes),
    });
  }

  Future<Map<String, dynamic>> decryptJson(String encodedEnvelope, String passphrase) async {
    if (passphrase.isEmpty) {
      throw const BackupDecryptionException('Passphrase cannot be empty');
    }
    final Map<String, dynamic> envelope;
    try {
      envelope = jsonDecode(encodedEnvelope) as Map<String, dynamic>;
    } on Object {
      throw const BackupDecryptionException('Invalid backup file format');
    }

    if (envelope['format'] != formatId) {
      throw const BackupDecryptionException('Unsupported backup format version');
    }

    try {
      final iterations = envelope['iterations'] as int;
      final salt = base64Decode(envelope['salt'] as String);
      final nonce = base64Decode(envelope['nonce'] as String);
      final cipherText = base64Decode(envelope['ciphertext'] as String);
      final macBytes = base64Decode(envelope['mac'] as String);

      final key = await _deriveKey(passphrase, salt, iterations);
      final cipher = Chacha20.poly1305Aead();
      final secretBox = SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes));

      final clearBytes = await cipher.decrypt(
        secretBox,
        secretKey: key,
        aad: utf8.encode(formatId),
      );
      return jsonDecode(utf8.decode(clearBytes)) as Map<String, dynamic>;
    } on SecretBoxAuthenticationError {
      throw const BackupDecryptionException('Wrong passphrase or corrupted backup file');
    } on Object catch (e) {
      if (e is BackupDecryptionException) rethrow;
      throw const BackupDecryptionException('Failed to decrypt backup file');
    }
  }

  Future<SecretKey> _deriveKey(String passphrase, List<int> salt, int iterations) {
    final kdf = Pbkdf2.hmacSha256(iterations: iterations, bits: 256);
    return kdf.deriveKeyFromPassword(password: passphrase, nonce: salt);
  }
}
