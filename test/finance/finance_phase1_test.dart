import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:home_book/core/auth/role.dart';
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/security/backup_crypto.dart';
import 'package:home_book/core/security/backup_service.dart';
import 'package:home_book/core/sync/hlc.dart';
import 'package:home_book/modules/finance/data/finance_repository.dart';
import 'package:home_book/modules/finance/domain/balance_engine.dart';
import 'package:home_book/modules/finance/domain/models.dart';
import 'package:home_book/modules/finance/domain/transaction_validator.dart';
import 'package:test/test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late FinanceRepository repo;
  late FamilyMember owner;
  late FamilyMember member;

  setUp(() async {
    db = AppDatabase.inMemory();
    repo = FinanceRepository(db: db, clock: HlcClock(deviceId: 'test_dev'));
    owner = await repo.getActiveMember();
    member = await repo.saveFamilyMember(
      actor: owner,
      id: 'member_priya',
      name: 'Priya',
      role: FamilyRole.member,
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('Indian categories and quick presets are seeded', () async {
    final cats = await repo.getCategories(includeSystem: false);
    final names = cats.map((c) => c.name).toSet();
    for (final requiredCat in [
      'Grocery',
      'Vegetables',
      'Milk',
      'Food',
      'Tea/Coffee',
      'Snacks',
      'Gas',
      'Electricity',
      'Mobile/Internet',
      'Petrol',
      'Bus/Auto',
      'Medical',
      'School',
      'EMI',
      'Temple/Donation',
      'Functions',
    ]) {
      expect(names.contains(requiredCat), isTrue, reason: 'Missing $requiredCat');
    }

    final presets = await repo.getPresets();
    expect(presets.map((p) => p.label), containsAll(['Tea', 'Coffee', 'Snack', 'Tea + Snack']));
  });

  test('transfers leave Net Worth unchanged across bank, cash, credit card, and loan', () async {
    final bank = await repo.saveAccount(
      actor: owner,
      name: 'SBI Bank',
      type: AccountType.bank,
      openingBalancePaise: 5000000, // ₹50,000
    );
    final cash = await repo.saveAccount(
      actor: owner,
      name: 'Cash Wallet',
      type: AccountType.cash,
      openingBalancePaise: 500000, // ₹5,000
    );
    final card = await repo.saveAccount(
      actor: owner,
      name: 'HDFC Card',
      type: AccountType.creditCard,
      openingBalancePaise: -1000000, // ₹10,000 owed
    );
    final loan = await repo.saveAccount(
      actor: owner,
      name: 'Home Loan',
      type: AccountType.loan,
      openingBalancePaise: -2000000, // ₹20,000 owed
    );

    final before = await repo.computeNetWorth();
    expect(before.totalAssetsPaise, 5500000);
    expect(before.totalLiabilitiesPaise, 3000000);
    expect(before.netWorthPaise, 2500000);

    // 1. Transfer Bank -> Cash (ATM withdrawal)
    await repo.saveTransaction(
      actor: owner,
      type: TransactionType.transfer,
      accountId: bank.id,
      toAccountId: cash.id,
      amountPaise: 200000,
      dateIso: '2026-12-29',
      paymentMethod: PaymentMethod.bankTransfer,
    );

    // 2. Card spending increases liability & reduces net worth
    await repo.saveTransaction(
      actor: owner,
      type: TransactionType.expense,
      accountId: card.id,
      categoryId: 'cat_grocery',
      amountPaise: 150000,
      dateIso: '2026-12-29',
      paymentMethod: PaymentMethod.card,
    );

    final afterSpend = await repo.computeNetWorth();
    expect(afterSpend.totalLiabilitiesPaise, 3150000);
    expect(afterSpend.netWorthPaise, 2350000);

    // 3. Paying credit card bill is a transfer: reduces bank & reduces card liability, net worth unchanged
    await repo.saveTransaction(
      actor: owner,
      type: TransactionType.transfer,
      accountId: bank.id,
      toAccountId: card.id,
      amountPaise: 500000,
      dateIso: '2026-12-29',
      paymentMethod: PaymentMethod.upi,
    );

    // 4. Paying loan principal is a transfer: net worth unchanged
    await repo.saveTransaction(
      actor: owner,
      type: TransactionType.transfer,
      accountId: bank.id,
      toAccountId: loan.id,
      amountPaise: 300000,
      dateIso: '2026-12-29',
      paymentMethod: PaymentMethod.bankTransfer,
    );

    final afterTransfers = await repo.computeNetWorth();
    expect(afterTransfers.netWorthPaise, 2350000);
    expect(afterTransfers.accountBalancesPaise[bank.id], 4000000);
    expect(afterTransfers.accountBalancesPaise[cash.id], 700000);
    expect(afterTransfers.accountBalancesPaise[card.id], -650000);
    expect(afterTransfers.accountBalancesPaise[loan.id], -1700000);
  });

  test('splits enforce exact total and Tea + Snack preset reports separately by category', () async {
    final cash = await repo.saveAccount(
      actor: owner,
      name: 'Pocket Cash',
      type: AccountType.cash,
      openingBalancePaise: 100000,
    );

    // Mismatched split is rejected
    await expectLater(
      () => repo.saveTransaction(
        actor: member,
        type: TransactionType.expense,
        accountId: cash.id,
        amountPaise: 5000,
        dateIso: '2026-12-29',
        splits: const [
          (categoryId: 'cat_tea_coffee', amountPaise: 2000, note: 'Tea'),
          (categoryId: 'cat_snacks', amountPaise: 2500, note: 'Snack'),
        ],
      ),
      throwsA(isA<LedgerValidationException>()),
    );

    // Execute Tea + Snack preset
    final presets = await repo.getPresets();
    final teaSnack = presets.firstWhere((p) => p.label == 'Tea + Snack');
    final saved = await repo.executeQuickPreset(
      actor: member,
      preset: teaSnack,
      fallbackAccountId: cash.id,
      dateIso: '2026-12-29',
    );
    expect(saved.isSplit, isTrue);
    expect(saved.amountPaise, 3500);

    final txns = await repo.getTransactions();
    final byCat = BalanceEngine.computeCategoryTotalsPaise(txns, filterType: TransactionType.expense);
    expect(byCat['cat_tea_coffee'], 1500);
    expect(byCat['cat_snacks'], 2000);
  });

  test('soft delete, restore, void, duplicate, and remembered defaults work cleanly', () async {
    final bank = await repo.saveAccount(
      actor: owner,
      name: 'Bank',
      type: AccountType.bank,
      openingBalancePaise: 100000,
    );

    final t1 = await repo.saveTransaction(
      actor: member,
      type: TransactionType.expense,
      accountId: bank.id,
      categoryId: 'cat_milk',
      amountPaise: 6000,
      dateIso: '2026-12-29',
      payee: 'Aavin',
    );

    final defaults = await repo.getRememberedDefaults(TransactionType.expense);
    expect(defaults.accountId, bank.id);
    expect(defaults.categoryId, 'cat_milk');

    // Duplicate creates a second transaction with same amounts & splits
    final t2 = await repo.duplicateTransaction(
      actor: member,
      source: t1,
      newDateIso: '2026-12-30',
    );
    expect(t2.id, isNot(t1.id));
    expect((await repo.computeNetWorth()).accountBalancesPaise[bank.id], 88000);

    // Soft delete t1 -> moves to trash and restores balance
    await repo.softDeleteTransaction(actor: member, transactionId: t1.id);
    expect((await repo.computeNetWorth()).accountBalancesPaise[bank.id], 94000);

    // Restore t1 -> balance reflects t1 again
    await repo.restoreTransaction(actor: member, transactionId: t1.id);
    expect((await repo.computeNetWorth()).accountBalancesPaise[bank.id], 88000);

    // Void t2 -> stays visible in ledger, excluded from balance
    await repo.setTransactionStatus(
      actor: member,
      transactionId: t2.id,
      status: TransactionStatus.voided,
    );
    expect((await repo.computeNetWorth()).accountBalancesPaise[bank.id], 94000);
  });

  test('reconciliation compares cleared balance and posts visible adjustment', () async {
    final bank = await repo.saveAccount(
      actor: owner,
      name: 'Axis Bank',
      type: AccountType.bank,
      openingBalancePaise: 1000000, // ₹10,000
    );

    await repo.saveTransaction(
      actor: owner,
      type: TransactionType.expense,
      accountId: bank.id,
      categoryId: 'cat_grocery',
      amountPaise: 250000, // ₹2,500 cleared
      dateIso: '2026-12-28',
      status: TransactionStatus.cleared,
    );
    // Uncleared expense should not count toward cleared balance
    await repo.saveTransaction(
      actor: owner,
      type: TransactionType.expense,
      accountId: bank.id,
      categoryId: 'cat_petrol',
      amountPaise: 100000,
      dateIso: '2026-12-29',
      status: TransactionStatus.none,
    );

    // Cleared balance is ₹7,500 (750000 paise); statement says ₹7,400 (740000 paise) -> ₹100 fee missing
    final adj = await repo.reconcileAccount(
      actor: owner,
      accountId: bank.id,
      statementBalancePaise: 740000,
      dateIso: '2026-12-29',
      createAdjustmentIfNeeded: true,
    );
    expect(adj, isNotNull);
    expect(adj!.isReconcileAdjustment, isTrue);
    expect(adj.type, TransactionType.expense);
    expect(adj.amountPaise, 10000);

    final txns = await repo.getTransactions();
    final clearedNow = BalanceEngine.computeAccountBalancePaise(
      (await repo.getAccounts()).first,
      txns,
      clearedOnly: true,
    );
    expect(clearedNow, 740000);
  });

  test('encrypted backup round-trip restores exact accounts and transactions', () async {
    final bank = await repo.saveAccount(
      actor: owner,
      name: 'ICICI',
      type: AccountType.bank,
      openingBalancePaise: 2500000,
    );
    await repo.saveTransaction(
      actor: owner,
      type: TransactionType.expense,
      accountId: bank.id,
      categoryId: 'cat_food',
      amountPaise: 45000,
      dateIso: '2026-12-29',
      payee: 'Lunch',
    );

    final backupSvc = BackupService(db: db, crypto: BackupCrypto(pbkdf2Iterations: 1000));
    final encrypted = await backupSvc.createEncryptedBackup(
      actor: owner,
      passphrase: 'family-vault-pass',
    );

    // Wipe / open fresh DB and restore into it
    final db2 = AppDatabase.inMemory();
    final repo2 = FinanceRepository(db: db2, clock: HlcClock(deviceId: 'dev2'));
    final owner2 = await repo2.getActiveMember();
    final backupSvc2 = BackupService(db: db2, crypto: BackupCrypto(pbkdf2Iterations: 1000));

    await backupSvc2.restoreEncryptedBackup(
      actor: owner2,
      encryptedEnvelope: encrypted,
      passphrase: 'family-vault-pass',
    );

    final restoredAccounts = await repo2.getAccounts();
    expect(restoredAccounts.single.name, 'ICICI');
    final nw = await repo2.computeNetWorth();
    expect(nw.netWorthPaise, 2455000);
    await db2.close();
  });
}
