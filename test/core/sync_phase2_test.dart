import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:home_book/core/auth/role.dart';
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/sync/hlc.dart';
import 'package:home_book/core/sync/sync_engine.dart';
import 'package:home_book/core/sync/sync_models.dart';
import 'package:home_book/core/sync/sync_transport.dart';
import 'package:home_book/modules/finance/data/finance_repository.dart';
import 'package:home_book/modules/finance/domain/models.dart';
import 'package:test/test.dart';

class _SimDevice {
  _SimDevice(this.id, int Function() nowMs)
      : db = AppDatabase.inMemory(),
        clock = HlcClock(deviceId: id, nowMs: nowMs) {
    sync = SyncEngine(db: db, clock: clock);
    repo = FinanceRepository(db: db, clock: clock, syncEngine: sync);
  }

  final String id;
  final AppDatabase db;
  final HlcClock clock;
  late final SyncEngine sync;
  late final FinanceRepository repo;

  Future<Map<String, dynamic>> canonicalLedgerSnapshot() async {
    final accounts = await repo.getAccounts(includeDeleted: true, includeArchived: true)
      ..sort((a, b) => a.id.compareTo(b.id));
    final txns = await repo.getTransactions(includeDeleted: true)
      ..sort((a, b) => a.id.compareTo(b.id));
    return {
      'accounts': accounts
          .map((a) => '${a.id}|${a.name}|${a.openingBalancePaise}|${a.isDeleted}')
          .toList(),
      'transactions': txns
          .map(
            (t) =>
                '${t.id}|${t.type.storageValue}|${t.accountId}|${t.toAccountId}|${t.categoryId}|${t.amountPaise}|${t.payee}|${t.note}|${t.status.storageValue}|${t.isDeleted}',
          )
          .toList(),
    };
  }

  Future<void> close() => db.close();
}

Future<void> _gossipSync(_SimDevice a, _SimDevice b) async {
  final aHave = await a.sync.getHaveVector();
  final bHave = await b.sync.getHaveVector();
  final forB = await a.sync.getMissingOps(bHave);
  final forA = await b.sync.getMissingOps(aHave);
  await b.sync.applyIncomingOps(forB);
  await a.sync.applyIncomingOps(forA);
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('3 devices editing offline converge to identical data in any sync order (with duplicates)',
      () async {
    var sharedTime = DateTime.now().millisecondsSinceEpoch;
    final devA = _SimDevice('dev_A', () => sharedTime += 10);
    final devB = _SimDevice('dev_B', () => sharedTime += 10);
    final devC = _SimDevice('dev_C', () => sharedTime += 10);

    try {
      final ownerA = await devA.repo.getActiveMember();
      final priya = await devA.repo.saveFamilyMember(
        actor: ownerA,
        id: 'member_priya',
        name: 'Priya',
        role: FamilyRole.member,
      );
      final bank = await devA.repo.saveAccount(
        actor: ownerA,
        id: 'acc_sbi',
        name: 'SBI Bank',
        type: AccountType.bank,
        openingBalancePaise: 5000000,
      );
      final sharedTxn = await devA.repo.saveTransaction(
        actor: ownerA,
        id: 'txn_shared',
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_grocery',
        amountPaise: 10000,
        dateIso: '2026-12-29',
        payee: 'Initial Shop',
        note: 'Initial note',
      );

      // Seed B and C identically before going offline
      await _gossipSync(devA, devB);
      await _gossipSync(devA, devC);

      // --- Offline concurrent edits on all 3 devices ---
      // A edits payee on sharedTxn and adds txn_a
      await devA.repo.saveTransaction(
        actor: ownerA,
        id: sharedTxn.id,
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_grocery',
        amountPaise: 12000,
        dateIso: '2026-12-29',
        payee: 'Shop A Updated',
        note: 'Initial note',
      );
      await devA.repo.saveTransaction(
        actor: ownerA,
        id: 'txn_a',
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_milk',
        amountPaise: 6000,
        dateIso: '2026-12-29',
        payee: 'Aavin',
      );

      // B edits amount later on sharedTxn (should win over A's amount!) and adds txn_b as Priya
      await devB.repo.saveTransaction(
        actor: ownerA,
        id: sharedTxn.id,
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_grocery',
        amountPaise: 15000,
        dateIso: '2026-12-29',
        payee: 'Shop B Winner',
        note: 'Note B',
      );
      await devB.repo.saveTransaction(
        actor: priya,
        id: 'txn_b',
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_snacks',
        amountPaise: 2000,
        dateIso: '2026-12-29',
        payee: 'Bakery',
      );

      // C adds txn_c and soft-deletes it offline
      await devC.repo.saveTransaction(
        actor: priya,
        id: 'txn_c',
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_tea_coffee',
        amountPaise: 1500,
        dateIso: '2026-12-29',
        payee: 'Tea Stall',
      );
      await devC.repo.softDeleteTransaction(actor: priya, transactionId: 'txn_c');

      // Capture raw ops and deliver in reversed order + duplicate replay!
      final opsFromA = await devA.sync.getMissingOps({});
      final opsFromB = await devB.sync.getMissingOps({});
      final opsFromC = await devC.sync.getMissingOps({});

      await devA.sync.applyIncomingOps([...opsFromC.reversed, ...opsFromB, ...opsFromC]);
      await devB.sync.applyIncomingOps([...opsFromA, ...opsFromC.reversed, ...opsFromA]);
      await devC.sync.applyIncomingOps([...opsFromB.reversed, ...opsFromA.reversed]);

      final snapA = await devA.canonicalLedgerSnapshot();
      final snapB = await devB.canonicalLedgerSnapshot();
      final snapC = await devC.canonicalLedgerSnapshot();

      expect(snapA, equals(snapB));
      expect(snapB, equals(snapC));

      final mergedShared = (await devA.repo.getTransactions()).firstWhere((t) => t.id == 'txn_shared');
      expect(mergedShared.amountPaise, 15000);
      expect(mergedShared.payee, 'Shop B Winner');
      expect(mergedShared.note, 'Note B');

      // Verify delta sync only asks for missing ops
      await devA.repo.saveTransaction(
        actor: ownerA,
        id: 'txn_delta',
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_petrol',
        amountPaise: 50000,
        dateIso: '2026-12-29',
      );
      final delta = await devA.sync.getMissingOps(await devB.sync.getHaveVector());
      expect(delta.every((o) => o.rowId == 'txn_delta'), isTrue);
    } finally {
      await devA.close();
      await devB.close();
      await devC.close();
    }
  });

  test('rejects clock skew > 5 minutes and unauthorized Viewer/Member ops', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final dev = _SimDevice('dev_local', () => now);
    try {
      final owner = await dev.repo.getActiveMember();
      await dev.repo.saveFamilyMember(
        actor: owner,
        id: 'mem_viewer',
        name: 'Guest',
        role: FamilyRole.viewer,
      );
      await dev.repo.saveFamilyMember(
        actor: owner,
        id: 'mem_priya',
        name: 'Priya',
        role: FamilyRole.member,
      );
      await dev.repo.saveAccount(
        actor: owner,
        id: 'acc_1',
        name: 'Cash',
        type: AccountType.cash,
        openingBalancePaise: 10000,
      );
      await dev.repo.saveTransaction(
        actor: owner,
        id: 'txn_owner',
        type: TransactionType.expense,
        accountId: 'acc_1',
        categoryId: 'cat_food',
        amountPaise: 5000,
        dateIso: '2026-12-29',
      );

      // 1. Excessive clock skew is rejected
      final skewedOp = SyncOp(
        originDeviceId: 'dev_bad_clock',
        originSeq: 1,
        hlc: '${now + 6 * 60 * 1000}:0:dev_bad_clock',
        senderMemberId: owner.id,
        changeGroupId: 'g_skew',
        tableName: SyncTables.accounts,
        rowId: 'acc_1',
        fieldName: 'name',
        valueJson: jsonEncode('Skewed'),
      );
      await expectLater(
        () => dev.sync.applyIncomingOps([skewedOp]),
        throwsA(isA<ClockSkewException>()),
      );

      // 2. Viewer write is rejected into Needs Review conflicts
      final viewerOp = SyncOp(
        originDeviceId: 'dev_viewer',
        originSeq: 1,
        hlc: '${now + 10}:0:dev_viewer',
        senderMemberId: 'mem_viewer',
        changeGroupId: 'g_view',
        tableName: SyncTables.transactions,
        rowId: 'txn_owner',
        fieldName: 'amountPaise',
        valueJson: jsonEncode(100),
      );
      // 3. Member editing Owner's transaction is rejected
      final memberTamperOp = SyncOp(
        originDeviceId: 'dev_priya',
        originSeq: 1,
        hlc: '${now + 20}:0:dev_priya',
        senderMemberId: 'mem_priya',
        changeGroupId: 'g_mem',
        tableName: SyncTables.transactions,
        rowId: 'txn_owner',
        fieldName: 'amountPaise',
        valueJson: jsonEncode(200),
      );

      final res = await dev.sync.applyIncomingOps([viewerOp, memberTamperOp]);
      expect(res.rejectedOps, 2);
      expect(res.conflictsAdded, 2);
      final txn = (await dev.repo.getTransactions()).single;
      expect(txn.amountPaise, 5000); // Untouched!
      expect((await dev.sync.listConflicts()).length, 2);
    } finally {
      await dev.close();
    }
  });

  test('flags split sum mismatch into Needs Review conflicts after merge', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final dev = _SimDevice('dev_split', () => now);
    try {
      final owner = await dev.repo.getActiveMember();
      await dev.repo.saveAccount(
        actor: owner,
        id: 'acc_1',
        name: 'Cash',
        type: AccountType.cash,
        openingBalancePaise: 50000,
      );
      final ts = '$now:5:dev_remote';
      final ops = [
        SyncOp(
          originDeviceId: 'dev_remote',
          originSeq: 1,
          hlc: ts,
          senderMemberId: owner.id,
          changeGroupId: 'txn_bad_split',
          tableName: SyncTables.transactions,
          rowId: 'txn_bad_split',
          fieldName: 'type',
          valueJson: jsonEncode('expense'),
        ),
        SyncOp(
          originDeviceId: 'dev_remote',
          originSeq: 2,
          hlc: ts,
          senderMemberId: owner.id,
          changeGroupId: 'txn_bad_split',
          tableName: SyncTables.transactions,
          rowId: 'txn_bad_split',
          fieldName: 'accountId',
          valueJson: jsonEncode('acc_1'),
        ),
        SyncOp(
          originDeviceId: 'dev_remote',
          originSeq: 3,
          hlc: ts,
          senderMemberId: owner.id,
          changeGroupId: 'txn_bad_split',
          tableName: SyncTables.transactions,
          rowId: 'txn_bad_split',
          fieldName: 'amountPaise',
          valueJson: jsonEncode(5000),
        ),
        SyncOp(
          originDeviceId: 'dev_remote',
          originSeq: 4,
          hlc: ts,
          senderMemberId: owner.id,
          changeGroupId: 'txn_bad_split',
          tableName: SyncTables.transactions,
          rowId: 'txn_bad_split',
          fieldName: 'dateIso',
          valueJson: jsonEncode('2026-12-29'),
        ),
        SyncOp(
          originDeviceId: 'dev_remote',
          originSeq: 5,
          hlc: ts,
          senderMemberId: owner.id,
          changeGroupId: 'txn_bad_split',
          tableName: SyncTables.transactionSplits,
          rowId: 'spl_1',
          fieldName: 'transactionId',
          valueJson: jsonEncode('txn_bad_split'),
        ),
        SyncOp(
          originDeviceId: 'dev_remote',
          originSeq: 6,
          hlc: ts,
          senderMemberId: owner.id,
          changeGroupId: 'txn_bad_split',
          tableName: SyncTables.transactionSplits,
          rowId: 'spl_1',
          fieldName: 'categoryId',
          valueJson: jsonEncode('cat_snacks'),
        ),
        SyncOp(
          originDeviceId: 'dev_remote',
          originSeq: 7,
          hlc: ts,
          senderMemberId: owner.id,
          changeGroupId: 'txn_bad_split',
          tableName: SyncTables.transactionSplits,
          rowId: 'spl_1',
          fieldName: 'amountPaise',
          valueJson: jsonEncode(3000), // Mismatch: 3000 != 5000
        ),
      ];
      final res = await dev.sync.applyIncomingOps(ops);
      expect(res.conflictsAdded, 1);
      expect((await dev.sync.listConflicts()).first.ruleCode, 'split_sum_mismatch');
    } finally {
      await dev.close();
    }
  });

  test('live encrypted P2P TCP sync exchanges ops bidirectionally using X25519/Ed25519/ChaCha20',
      () async {
    var now = DateTime.now().millisecondsSinceEpoch;
    final devA = _SimDevice('tcp_A', () => now += 5);
    final devB = _SimDevice('tcp_B', () => now += 5);
    final transportA = SyncTransport(engine: devA.sync);
    final transportB = SyncTransport(engine: devB.sync);

    try {
      final ownerA = await devA.repo.getActiveMember();
      final ownerB = await devB.repo.getActiveMember();

      final portA = await transportA.startServer(
        port: 0,
        onServerError: (e, st) => fail('Server A error: $e\n$st'),
      );
      final portB = await transportB.startServer(
        port: 0,
        onServerError: (e, st) => fail('Server B error: $e\n$st'),
      );

      // Mutual QR pairing payloads
      final pairA = await devA.sync.createPairingPayload(
        deviceName: 'MacBook',
        activeMember: ownerA,
        ip: '127.0.0.1',
        port: portA,
      );
      final pairB = await devB.sync.createPairingPayload(
        deviceName: 'Android Phone',
        activeMember: ownerB,
        ip: '127.0.0.1',
        port: portB,
      );

      // Share the same pairing secret from A's QR code onto both sides (just like scanning QR!)
      final pairBShared = PairingPayload(
        deviceId: pairB.deviceId,
        deviceName: pairB.deviceName,
        memberId: pairB.memberId,
        memberName: pairB.memberName,
        memberRole: pairB.memberRole,
        publicKeyB64: pairB.publicKeyB64,
        sharedSecretB64: pairA.sharedSecretB64,
        ip: '127.0.0.1',
        port: portB,
      );
      await devA.sync.savePairedDevice(pairBShared);
      await devB.sync.savePairedDevice(pairA);

      // A adds account & expense; B waits offline
      final acc = await devA.repo.saveAccount(
        actor: ownerA,
        id: 'acc_shared',
        name: 'Family Bank',
        type: AccountType.bank,
        openingBalancePaise: 2500000,
      );
      await devA.repo.saveTransaction(
        actor: ownerA,
        id: 'txn_tcp_1',
        type: TransactionType.expense,
        accountId: acc.id,
        categoryId: 'cat_electricity',
        amountPaise: 145000,
        dateIso: '2026-12-29',
        payee: 'TNEB',
      );

      // B initiates encrypted sync directly to A over TCP loopback!
      final summary = await transportB.syncWithPeer(
        host: '127.0.0.1',
        port: portA,
        peer: (await devB.sync.getPairedDevice(devA.id))!,
        localDeviceName: 'Android Phone',
        localMemberId: ownerB.id,
      );

      expect(summary.receivedApplied, greaterThan(0));
      expect(await devA.canonicalLedgerSnapshot(), equals(await devB.canonicalLedgerSnapshot()));
      expect(await devB.sync.getLatestSyncIso(), isNotNull);
    } finally {
      await transportA.stopServer();
      await transportB.stopServer();
      await devA.close();
      await devB.close();
    }
  });
}
