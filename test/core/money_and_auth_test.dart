import 'dart:io';

import 'package:home_book/core/auth/role.dart';
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/money/money.dart';
import 'package:home_book/core/security/app_lock_service.dart';
import 'package:home_book/core/security/backup_crypto.dart';
import 'package:home_book/core/sync/hlc.dart';
import 'package:test/test.dart';

void main() {
  group('Money & IndianMoneyFormatter', () {
    test('formats Indian lakhs and crores accurately', () {
      expect(IndianMoneyFormatter.format(const Money(0)), '₹0.00');
      expect(IndianMoneyFormatter.format(const Money(500)), '₹5.00');
      expect(IndianMoneyFormatter.format(const Money(12345600)), '₹1,23,456.00');
      expect(IndianMoneyFormatter.format(const Money(1234567890)), '₹1,23,45,678.90');
      expect(IndianMoneyFormatter.format(const Money(-12345600)), '-₹1,23,456.00');
    });

    test('parses rupee inputs cleanly to exact integer paise without floating point', () {
      expect(Money.parse('₹1,23,456.00').paise, 12345600);
      expect(Money.parse('19.99').paise, 1999);
      expect(Money.parse('0.1').paise, 10);
      expect(Money.parse('-250.50').paise, -25050);
      expect(() => Money.parse('12.345'), throwsFormatException);
      expect(() => Money.parse('abc'), throwsFormatException);
    });
  });

  group('HlcClock', () {
    test('ticks monotonically and rejects excessive clock skew', () {
      var now = 1000000;
      final clock = HlcClock(deviceId: 'dev_a', nowMs: () => now, maxSkewMs: 300000);
      final t1 = clock.tick();
      final t2 = clock.tick();
      expect(t2.compareTo(t1) > 0, isTrue);

      final skewedRemote = const HlcTimestamp(
        wallMs: 1000000 + 300001,
        counter: 0,
        deviceId: 'dev_b',
      );
      expect(() => clock.receive(skewedRemote), throwsA(isA<ClockSkewException>()));
    });
  });

  group('RoleGuard', () {
    const owner = FamilyMember(
      id: 'owner1',
      name: 'Ravi',
      role: FamilyRole.owner,
      updatedAtHlc: '1:0:a',
    );
    const memberA = FamilyMember(
      id: 'memA',
      name: 'Priya',
      role: FamilyRole.member,
      updatedAtHlc: '1:0:a',
    );
    const memberB = FamilyMember(
      id: 'memB',
      name: 'Karthik',
      role: FamilyRole.member,
      updatedAtHlc: '1:0:a',
    );
    const viewer = FamilyMember(
      id: 'view1',
      name: 'Guest',
      role: FamilyRole.viewer,
      updatedAtHlc: '1:0:a',
    );

    test('enforces Owner, Member (own entries only), and Viewer (read-only)', () {
      expect(
        RoleGuard.isAllowed(actor: owner, action: DomainAction.manageAccount),
        isTrue,
      );
      expect(
        RoleGuard.isAllowed(actor: memberA, action: DomainAction.createTransaction),
        isTrue,
      );
      expect(
        RoleGuard.isAllowed(actor: memberA, action: DomainAction.recordRentPayment),
        isTrue,
      );
      expect(
        RoleGuard.isAllowed(
          actor: memberA,
          action: DomainAction.editTransaction,
          entryCreatorMemberId: memberA.id,
        ),
        isTrue,
      );
      expect(
        RoleGuard.isAllowed(
          actor: memberA,
          action: DomainAction.editTransaction,
          entryCreatorMemberId: memberB.id,
        ),
        isFalse,
      );
      expect(
        RoleGuard.isAllowed(actor: memberA, action: DomainAction.manageAccount),
        isFalse,
      );
      expect(
        RoleGuard.isAllowed(actor: memberA, action: DomainAction.reconcileAccount),
        isFalse,
      );
      expect(
        RoleGuard.isAllowed(actor: viewer, action: DomainAction.createTransaction),
        isFalse,
      );
    });
  });

  group('Security: AppLock, BackupCrypto, Encrypted SQLite', () {
    test('PIN hashing and verification with salted PBKDF2', () async {
      final lock = AppLockService(
        secretStore: InMemorySecretStore(),
        pbkdf2Iterations: 1000, // fast in tests
      );
      expect(await lock.isPinEnabled(), isFalse);
      await lock.setPin('4321');
      expect(await lock.isPinEnabled(), isTrue);
      expect(await lock.verifyPin('4321'), isTrue);
      expect(await lock.verifyPin('1234'), isFalse);

      final key1 = await lock.getOrCreateDatabaseKeyHex();
      final key2 = await lock.getOrCreateDatabaseKeyHex();
      expect(key1.length, 64);
      expect(key1, key2);
    });

    test('BackupCrypto encrypts and authenticates payloads', () async {
      final crypto = BackupCrypto(pbkdf2Iterations: 1000);
      final encoded = await crypto.encryptJson({'hello': 'world', 'amount': 1500}, 'secret-pass');
      expect(encoded.contains('world'), isFalse);

      final decoded = await crypto.decryptJson(encoded, 'secret-pass');
      expect(decoded['amount'], 1500);

      await expectLater(
        () => crypto.decryptJson(encoded, 'wrong-pass'),
        throwsA(isA<BackupDecryptionException>()),
      );
    });

    test('AppDatabase.openEncrypted uses SQLite3MultipleCiphers and rejects wrong key', () async {
      final tempDir = await Directory.systemTemp.createTemp('hb_enc_test_');
      final dbFile = File('${tempDir.path}/homebook.db');
      const keyHex = '00112233445566778899aabbccddeeff00112233445566778899aabbccddeeff';

      final db1 = AppDatabase.openEncrypted(file: dbFile, encryptionKeyHex: keyHex);
      final members = await db1.select(db1.familyMembers).get();
      expect(members, isNotEmpty);
      await db1.close();

      // Verify raw file does not leak plaintext strings.
      final rawBytes = await dbFile.readAsBytes();
      final rawAscii = String.fromCharCodes(rawBytes.where((b) => b >= 32 && b < 127));
      expect(rawAscii.contains('Tea/Coffee'), isFalse);

      // Reopen with same key succeeds.
      final db2 = AppDatabase.openEncrypted(file: dbFile, encryptionKeyHex: keyHex);
      expect((await db2.select(db2.categories).get()).length, greaterThanOrEqualTo(16));
      await db2.close();

      // Reopen with wrong key fails.
      const wrongKeyHex = 'ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff';
      final dbWrong = AppDatabase.openEncrypted(file: dbFile, encryptionKeyHex: wrongKeyHex);
      await expectLater(
        () => dbWrong.select(dbWrong.categories).get(),
        throwsA(anything),
      );
      await dbWrong.close();

      await tempDir.delete(recursive: true);
    });
  });
}
