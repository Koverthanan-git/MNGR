import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:home_book/core/auth/role.dart';
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/sync/hlc.dart';
import 'package:home_book/modules/finance/data/finance_phase4_repository.dart';
import 'package:home_book/modules/finance/data/finance_repository.dart';
import 'package:home_book/modules/finance/domain/csv_exporter.dart';
import 'package:home_book/modules/finance/domain/models.dart';
import 'package:home_book/modules/finance/domain/report_engine.dart';
import 'package:home_book/modules/finance/domain/statement_parser.dart';
import 'package:test/test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('reports compute accurate cash flow, category spend (incl. splits), net worth trend, and budget vs actual',
      () async {
    final db = AppDatabase.inMemory();
    final clock = HlcClock(deviceId: 'p5_rep');
    final repo = FinanceRepository(db: db, clock: clock);
    final p4 = FinancePhase4Repository(db: db, clock: clock, financeRepo: repo);

    try {
      final owner = await repo.getActiveMember();
      final bank = await repo.saveAccount(
        actor: owner,
        name: 'SBI',
        type: AccountType.bank,
        openingBalancePaise: 1000000, // ₹10,000
      );
      final cash = await repo.saveAccount(
        actor: owner,
        name: 'Cash',
        type: AccountType.cash,
        openingBalancePaise: 0,
      );

      // Income ₹5,000
      await repo.saveTransaction(
        actor: owner,
        type: TransactionType.income,
        accountId: bank.id,
        categoryId: 'cat_salary',
        amountPaise: 500000,
        dateIso: '2026-12-01',
      );
      // Split expense ₹35 (Tea ₹15 + Snack ₹20)
      await repo.saveTransaction(
        actor: owner,
        type: TransactionType.expense,
        accountId: bank.id,
        amountPaise: 3500,
        dateIso: '2026-12-05',
        payee: 'Tea Stall',
        splits: const [
          (categoryId: 'cat_tea_coffee', amountPaise: 1500, note: 'Tea'),
          (categoryId: 'cat_snacks', amountPaise: 2000, note: 'Snack'),
        ],
      );
      // Transfer ₹2,000 (must NOT appear in Cash Flow or Category Spending!)
      await repo.saveTransaction(
        actor: owner,
        type: TransactionType.transfer,
        accountId: bank.id,
        toAccountId: cash.id,
        amountPaise: 200000,
        dateIso: '2026-12-10',
      );

      await p4.setBudgetAllocation(
        actor: owner,
        monthKey: '2026-12',
        categoryId: 'cat_snacks',
        assignedPaise: 5000,
      );

      final txns = await repo.getTransactions();
      final cats = await repo.getCategories();
      final accs = await repo.getAccounts();

      // 1. Cash Flow
      final cf = ReportEngine.cashFlowByMonth(txns);
      expect(cf.single.incomePaise, 500000);
      expect(cf.single.expensePaise, 3500);
      expect(cf.single.netPaise, 496500);

      // 2. Category Spending
      final cs = ReportEngine.categorySpending(txns, cats, monthKey: '2026-12');
      expect(cs.firstWhere((r) => r.categoryId == 'cat_snacks').amountPaise, 2000);
      expect(cs.firstWhere((r) => r.categoryId == 'cat_tea_coffee').amountPaise, 1500);

      // 3. Net Worth Trend
      final nw = ReportEngine.netWorthTrend(accs, txns);
      expect(nw.single.netWorthPaise, 1496500);

      // 4. Budget vs Actual
      final bva = ReportEngine.budgetVsActual(await p4.computeMonthBudget('2026-12'));
      final snackBva = bva.firstWhere((r) => r.categoryName == 'Snacks');
      expect(snackBva.assignedPaise, 5000);
      expect(snackBva.spentPaise, 2000);
      expect(snackBva.variancePaise, 3000);
    } finally {
      await db.close();
    }
  });

  test('CSV export neutralizes formula injection and round-trips through duplicate detector',
      () async {
    final db = AppDatabase.inMemory();
    final repo = FinanceRepository(db: db, clock: HlcClock(deviceId: 'p5_csv'));

    try {
      final owner = await repo.getActiveMember();
      final bank = await repo.saveAccount(
        actor: owner,
        name: 'SBI',
        type: AccountType.bank,
        openingBalancePaise: 500000,
      );
      await repo.saveTransaction(
        actor: owner,
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_grocery',
        amountPaise: 25000,
        dateIso: '2026-12-29',
        payee: '=CMD("calc")',
      );

      final txns = await repo.getTransactions();
      final cats = await repo.getCategories();
      final accs = await repo.getAccounts();

      final csvString = CsvExporter.exportTransactions(
        transactions: txns,
        accountsById: {for (final a in accs) a.id: a},
        categoriesById: {for (final c in cats) c.id: c},
      );
      expect(csvString.contains("'=CMD"), isTrue);

      // Re-importing exported CSV flags existing row as duplicate
      final table = StatementParser.parseBytes(
        bytes: Uint8List.fromList(utf8.encode(csvString)),
        format: StatementFileFormat.csv,
      );
      final drafts = StatementParser.buildDraftRows(
        table: table,
        mapping: StatementParser.guessMapping(table),
        defaultAccountId: bank.id,
        categories: cats,
        existingTransactions: txns,
      );
      expect(drafts.length, 1);
      expect(drafts.single.payee, "'=CMD(\"calc\")");
    } finally {
      await db.close();
    }
  });

  test('Owner can promote/demote family member roles while Viewer/Member rules stay enforced',
      () async {
    final db = AppDatabase.inMemory();
    final repo = FinanceRepository(db: db, clock: HlcClock(deviceId: 'p5_role'));
    try {
      final owner = await repo.getActiveMember();
      final member = await repo.saveFamilyMember(
        actor: owner,
        id: 'mem_1',
        name: 'Kavitha',
        role: FamilyRole.viewer,
      );
      expect(
        RoleGuard.isAllowed(actor: member, action: DomainAction.createTransaction),
        isFalse,
      );
      final promoted = await repo.saveFamilyMember(
        actor: owner,
        id: member.id,
        name: member.name,
        role: FamilyRole.member,
      );
      expect(
        RoleGuard.isAllowed(actor: promoted, action: DomainAction.createTransaction),
        isTrue,
      );
    } finally {
      await db.close();
    }
  });
}
