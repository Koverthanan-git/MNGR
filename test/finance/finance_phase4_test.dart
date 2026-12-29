import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/sync/hlc.dart';
import 'package:home_book/modules/finance/data/finance_phase4_repository.dart';
import 'package:home_book/modules/finance/data/finance_repository.dart';
import 'package:home_book/modules/finance/domain/models.dart';
import 'package:home_book/modules/finance/domain/phase4_engines.dart';
import 'package:test/test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late FinanceRepository financeRepo;
  late FinancePhase4Repository p4;

  setUp(() async {
    db = AppDatabase.inMemory();
    final clock = HlcClock(deviceId: 'p4_test');
    financeRepo = FinanceRepository(db: db, clock: clock);
    p4 = FinancePhase4Repository(db: db, clock: clock, financeRepo: financeRepo);
  });

  tearDown(() async => db.close());

  test('envelope budget reconciles unassigned money across carry-forward, overspending reset, and carry-negative',
      () async {
    final owner = await financeRepo.getActiveMember();
    final bank = await financeRepo.saveAccount(
      actor: owner,
      name: 'SBI',
      type: AccountType.bank,
      openingBalancePaise: 1000000, // ₹10,000
    );
    final card = await financeRepo.saveAccount(
      actor: owner,
      name: 'HDFC Card',
      type: AccountType.creditCard,
      openingBalancePaise: 0,
    );

    // Month 1 (2026-10): Income ₹5,000 -> total budgetable cash = ₹15,000
    await financeRepo.saveTransaction(
      actor: owner,
      type: TransactionType.income,
      accountId: bank.id,
      categoryId: 'cat_salary',
      amountPaise: 500000,
      dateIso: '2026-10-01',
    );
    await p4.setBudgetAllocation(
      actor: owner,
      monthKey: '2026-10',
      categoryId: 'cat_grocery',
      assignedPaise: 400000, // ₹4,000 (default carryNegative=false)
    );
    await p4.setBudgetAllocation(
      actor: owner,
      monthKey: '2026-10',
      categoryId: 'cat_medical',
      assignedPaise: 200000, // ₹2,000 (carryNegative=true)
      carryNegative: true,
    );

    // Overspend Grocery by ₹1,000 (via Credit Card -> hits envelope immediately!)
    await financeRepo.saveTransaction(
      actor: owner,
      type: TransactionType.expense,
      accountId: card.id,
      categoryId: 'cat_grocery',
      amountPaise: 500000,
      dateIso: '2026-10-15',
    );
    // Overspend Medical by ₹500 (carryNegative=true)
    await financeRepo.saveTransaction(
      actor: owner,
      type: TransactionType.expense,
      accountId: bank.id,
      categoryId: 'cat_medical',
      amountPaise: 250000,
      dateIso: '2026-10-20',
    );
    // Pay ₹2,000 toward card bill (transfer -> does not affect envelopes!)
    await financeRepo.saveTransaction(
      actor: owner,
      type: TransactionType.transfer,
      accountId: bank.id,
      toAccountId: card.id,
      amountPaise: 200000,
      dateIso: '2026-10-25',
    );

    final oct = await p4.computeMonthBudget('2026-10');
    expect(oct.unassignedPaise, 900000); // 15,000 - 4,000 - 2,000
    // Conservation: unassigned + sum(available) == 15,000 - 7,500 == 7,500
    expect(oct.unassignedPaise + oct.totalAvailablePaise, 750000);

    // Month 2 (2026-11): Grocery resets to 0 and reduces unassigned by ₹1,000 (-> ₹8,000);
    // Medical carries -₹500 forward without reducing unassigned!
    final nov = await p4.computeMonthBudget('2026-11');
    expect(nov.unassignedPaise, 800000);
    final novGrocery = nov.lines.firstWhere((l) => l.category.id == 'cat_grocery');
    final novMedical = nov.lines.firstWhere((l) => l.category.id == 'cat_medical');
    expect(novGrocery.carriedPaise, 0);
    expect(novMedical.carriedPaise, -50000);
    // Conservation STILL holds identically in Month 2!
    expect(nov.unassignedPaise + nov.totalAvailablePaise, 750000);
  });

  test('recurring schedules handle month-end dates, never duplicate, and affect balance only when paid',
      () async {
    final owner = await financeRepo.getActiveMember();
    final bank = await financeRepo.saveAccount(
      actor: owner,
      name: 'Bank',
      type: AccountType.bank,
      openingBalancePaise: 100000,
    );

    await p4.saveSchedule(
      actor: owner,
      title: 'Rent Bill',
      type: TransactionType.expense,
      accountId: bank.id,
      categoryId: 'cat_other_expense',
      amountPaise: 25000,
      frequency: RecurrenceFrequency.monthly,
      anchorDay: 31,
      startDateIso: '2024-01-31',
    );

    // Generate through 2024-03-31 (2024 is leap year -> Feb 29!)
    expect(await p4.generateDueOccurrences(horizonDateIso: '2024-03-31'), 3);
    // Calling again (or from another offline device) creates 0 duplicates
    expect(await p4.generateDueOccurrences(horizonDateIso: '2024-03-31'), 0);

    final occs = await p4.getOccurrences();
    expect(occs.map((o) => o.dueDateIso).toList(), ['2024-01-31', '2024-02-29', '2024-03-31']);

    // Pending occurrences do NOT change balance yet
    expect((await financeRepo.computeNetWorth()).accountBalancesPaise[bank.id], 100000);

    // Mark first occurrence paid -> balance drops by ₹250
    await p4.markOccurrencePaid(
      actor: owner,
      occurrenceId: occs.first.id,
      paidDateIso: '2024-01-31',
    );
    expect((await financeRepo.computeNetWorth()).accountBalancesPaise[bank.id], 75000);
  });

  test('loans track principal repayments as transfers and interest as expense/income, plus goals',
      () async {
    final owner = await financeRepo.getActiveMember();
    final bank = await financeRepo.saveAccount(
      actor: owner,
      name: 'Bank',
      type: AccountType.bank,
      openingBalancePaise: 1000000, // ₹10,000
    );
    final loanAcc = await financeRepo.saveAccount(
      actor: owner,
      name: 'Gold Loan',
      type: AccountType.loan,
      openingBalancePaise: -500000, // ₹5,000 owed
    );

    final loanId = await p4.saveLoan(
      actor: owner,
      direction: LoanDirection.borrowed,
      counterparty: 'SBI Gold Loan',
      principalPaise: 500000,
      linkedAccountId: loanAcc.id,
      startDateIso: '2026-12-01',
    );

    // Repay ₹2,000 principal + ₹150 interest
    await p4.recordLoanRepayment(
      actor: owner,
      loanId: loanId,
      dateIso: '2026-12-29',
      principalPaise: 200000,
      interestPaise: 15000,
      accountId: bank.id,
    );

    final summary = (await p4.getLoanSummaries()).single;
    expect(summary.outstandingPaise, 300000);
    expect(summary.interestPaidPaise, 15000);

    // Net Worth started at ₹5,000; principal transfer leaves it unchanged; ₹150 interest reduces it to ₹4,850!
    final nw = await financeRepo.computeNetWorth();
    expect(nw.netWorthPaise, 485000);

    await p4.saveGoal(
      actor: owner,
      name: 'Emergency Fund',
      targetPaise: 1000000,
      savedPaise: 250000,
    );
    final goal = (await p4.getGoals()).single;
    expect(goal.remainingPaise, 750000);
  });
}
