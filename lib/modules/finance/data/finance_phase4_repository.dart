import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/auth/role.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/hlc.dart';
import '../domain/models.dart';
import '../domain/phase4_engines.dart';
import 'finance_repository.dart';

class FinancePhase4Repository {
  FinancePhase4Repository({
    required AppDatabase db,
    required HlcClock clock,
    required FinanceRepository financeRepo,
    Uuid? uuid,
  }) : _db = db,
       _clock = clock,
       _financeRepo = financeRepo,
       _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final HlcClock _clock;
  final FinanceRepository _financeRepo;
  final Uuid _uuid;

  String nextId() => _uuid.v4();
  String nextHlc() => _clock.tick().encode();

  // ---------------- Budgets ----------------

  Future<List<BudgetAllocationRecord>> getBudgetAllocations() async {
    final rows = await _db.select(_db.budgetAllocations).get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => BudgetAllocationRecord(
            id: r.id,
            monthKey: r.monthKey,
            categoryId: r.categoryId,
            assignedPaise: r.assignedPaise,
            carryNegative: r.carryNegative,
          ),
        )
        .toList(growable: false);
  }

  Future<void> setBudgetAllocation({
    required FamilyMember actor,
    required String monthKey,
    required String categoryId,
    required int assignedPaise,
    bool? carryNegative,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageBudgets);
    final id = BudgetAllocationRecord.deterministicId(monthKey, categoryId);
    final existing = await (_db.select(_db.budgetAllocations)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    await _db.into(_db.budgetAllocations).insertOnConflictUpdate(
          BudgetAllocationsCompanion.insert(
            id: id,
            monthKey: monthKey,
            categoryId: categoryId,
            assignedPaise: assignedPaise,
            carryNegative: Value(carryNegative ?? existing?.carryNegative ?? false),
            isDeleted: const Value(false),
            updatedAtHlc: nextHlc(),
          ),
        );
  }

  Future<MonthBudgetSummary> computeMonthBudget(String monthKey) async {
    return EnvelopeBudgetEngine.computeMonth(
      targetMonth: monthKey,
      accounts: await _financeRepo.getAccounts(includeArchived: true),
      categories: await _financeRepo.getCategories(),
      transactions: await _financeRepo.getTransactions(),
      allocations: await getBudgetAllocations(),
    );
  }

  // ---------------- Recurring Schedules ----------------

  Future<List<RecurringScheduleRecord>> getSchedules() async {
    final rows = await _db.select(_db.recurringSchedules).get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => RecurringScheduleRecord(
            id: r.id,
            title: r.title,
            type: TransactionType.fromStorage(r.type),
            accountId: r.accountId,
            toAccountId: r.toAccountId,
            categoryId: r.categoryId,
            amountPaise: r.amountPaise,
            frequency: RecurrenceFrequency.fromStorage(r.frequency),
            intervalN: r.intervalN,
            anchorDay: r.anchorDay,
            startDateIso: r.startDateIso,
            endDateIso: r.endDateIso,
            isActive: r.isActive,
          ),
        )
        .toList(growable: false);
  }

  Future<RecurringScheduleRecord> saveSchedule({
    required FamilyMember actor,
    String? id,
    required String title,
    required TransactionType type,
    required String accountId,
    String? toAccountId,
    String? categoryId,
    required int amountPaise,
    required RecurrenceFrequency frequency,
    int intervalN = 1,
    required int anchorDay,
    required String startDateIso,
    String? endDateIso,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.createTransaction);
    final schedId = id ?? nextId();
    final hlc = nextHlc();
    await _db.into(_db.recurringSchedules).insertOnConflictUpdate(
          RecurringSchedulesCompanion.insert(
            id: schedId,
            title: title.trim(),
            type: type.storageValue,
            accountId: accountId,
            toAccountId: Value(toAccountId),
            categoryId: Value(categoryId),
            amountPaise: amountPaise,
            frequency: frequency.storageValue,
            intervalN: Value(intervalN),
            anchorDay: Value(anchorDay),
            startDateIso: startDateIso,
            endDateIso: Value(endDateIso),
            isActive: const Value(true),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
        );
    return RecurringScheduleRecord(
      id: schedId,
      title: title.trim(),
      type: type,
      accountId: accountId,
      toAccountId: toAccountId,
      categoryId: categoryId,
      amountPaise: amountPaise,
      frequency: frequency,
      intervalN: intervalN,
      anchorDay: anchorDay,
      startDateIso: startDateIso,
      endDateIso: endDateIso,
    );
  }

  /// Generates deterministic occurrences up to [horizonDateIso] without duplicating existing rows.
  Future<int> generateDueOccurrences({required String horizonDateIso}) async {
    final schedules = await getSchedules();
    final existingIds = (await _db.select(_db.recurringOccurrences).get()).map((r) => r.id).toSet();
    final hlc = nextHlc();
    var created = 0;

    for (final sched in schedules) {
      final dates = RecurrenceEngine.generateDueDates(
        schedule: sched,
        horizonDateIso: horizonDateIso,
      );
      for (final d in dates) {
        final occId = RecurringOccurrenceRecord.deterministicId(sched.id, d);
        if (existingIds.contains(occId)) continue;
        await _db.into(_db.recurringOccurrences).insertOnConflictUpdate(
              RecurringOccurrencesCompanion.insert(
                id: occId,
                scheduleId: sched.id,
                dueDateIso: d,
                status: const Value('pending'),
                isDeleted: const Value(false),
                updatedAtHlc: hlc,
              ),
            );
        existingIds.add(occId);
        created += 1;
      }
    }
    return created;
  }

  Future<List<RecurringOccurrenceRecord>> getOccurrences() async {
    final rows = await (_db.select(_db.recurringOccurrences)
          ..orderBy([(t) => OrderingTerm.asc(t.dueDateIso)]))
        .get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => RecurringOccurrenceRecord(
            id: r.id,
            scheduleId: r.scheduleId,
            dueDateIso: r.dueDateIso,
            status: OccurrenceStatus.fromStorage(r.status),
            transactionId: r.transactionId,
          ),
        )
        .toList(growable: false);
  }

  /// Marks an upcoming occurrence paid and creates its real Finance transaction.
  Future<TransactionRecord> markOccurrencePaid({
    required FamilyMember actor,
    required String occurrenceId,
    required String paidDateIso,
  }) async {
    final occ = await (_db.select(_db.recurringOccurrences)
          ..where((t) => t.id.equals(occurrenceId)))
        .getSingle();
    final sched = (await getSchedules()).firstWhere((s) => s.id == occ.scheduleId);

    final txn = await _financeRepo.saveTransaction(
      actor: actor,
      type: sched.type,
      accountId: sched.accountId,
      toAccountId: sched.toAccountId,
      categoryId: sched.categoryId,
      amountPaise: sched.amountPaise,
      dateIso: paidDateIso,
      payee: sched.title,
      note: 'Recurring (${sched.dueDateLabel(occ.dueDateIso)})',
      linkedModule: 'schedule',
      linkedEntityId: occ.id,
    );

    await (_db.update(_db.recurringOccurrences)..where((t) => t.id.equals(occurrenceId))).write(
      RecurringOccurrencesCompanion(
        status: const Value('paid'),
        transactionId: Value(txn.id),
        updatedAtHlc: Value(nextHlc()),
      ),
    );
    return txn;
  }

  // ---------------- Loans (Money Lent & Borrowed) ----------------

  Future<List<LoanSummary>> getLoanSummaries() async {
    final loanRows = await _db.select(_db.loans).get();
    final repRows = await _db.select(_db.loanRepayments).get();

    return loanRows.where((l) => !l.isDeleted).map((l) {
      final reps = repRows.where((r) => !r.isDeleted && r.loanId == l.id);
      final repaid = reps.fold<int>(0, (s, r) => s + r.principalPaise);
      final interest = reps.fold<int>(0, (s, r) => s + r.interestPaise);
      return LoanSummary(
        id: l.id,
        direction: LoanDirection.fromStorage(l.direction),
        counterparty: l.counterparty,
        principalPaise: l.principalPaise,
        repaidPrincipalPaise: repaid,
        interestPaidPaise: interest,
        outstandingPaise: l.principalPaise - repaid,
        linkedAccountId: l.linkedAccountId,
        startDateIso: l.startDateIso,
        dueDateIso: l.dueDateIso,
      );
    }).toList(growable: false);
  }

  Future<String> saveLoan({
    required FamilyMember actor,
    required LoanDirection direction,
    required String counterparty,
    required int principalPaise,
    int interestRateBps = 0,
    String? linkedAccountId,
    required String startDateIso,
    String? dueDateIso,
    String notes = '',
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.createTransaction);
    final id = nextId();
    await _db.into(_db.loans).insert(
          LoansCompanion.insert(
            id: id,
            direction: direction.storageValue,
            counterparty: counterparty.trim(),
            principalPaise: principalPaise,
            interestRateBps: Value(interestRateBps),
            linkedAccountId: Value(linkedAccountId),
            startDateIso: startDateIso,
            dueDateIso: Value(dueDateIso),
            notes: Value(notes.trim()),
            isDeleted: const Value(false),
            updatedAtHlc: nextHlc(),
          ),
        );
    return id;
  }

  /// Records a loan repayment:
  /// - Principal portion is a Transfer if `loan.linkedAccountId` is set (never income/expense).
  /// - Interest portion creates a Finance expense (borrowed) or income (lent).
  Future<void> recordLoanRepayment({
    required FamilyMember actor,
    required String loanId,
    required String dateIso,
    required int principalPaise,
    required int interestPaise,
    required String accountId,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.createTransaction);
    final loan = await (_db.select(_db.loans)..where((t) => t.id.equals(loanId))).getSingle();
    final direction = LoanDirection.fromStorage(loan.direction);

    String? principalTxnId;
    if (principalPaise > 0 && loan.linkedAccountId != null && loan.linkedAccountId != accountId) {
      final txn = await _financeRepo.saveTransaction(
        actor: actor,
        type: TransactionType.transfer,
        accountId: direction == LoanDirection.borrowed ? accountId : loan.linkedAccountId!,
        toAccountId: direction == LoanDirection.borrowed ? loan.linkedAccountId! : accountId,
        amountPaise: principalPaise,
        dateIso: dateIso,
        payee: 'Principal: ${loan.counterparty}',
        linkedModule: 'loan',
        linkedEntityId: loanId,
      );
      principalTxnId = txn.id;
    }

    String? interestTxnId;
    if (interestPaise > 0) {
      final txn = await _financeRepo.saveTransaction(
        actor: actor,
        type: direction == LoanDirection.borrowed
            ? TransactionType.expense
            : TransactionType.income,
        accountId: accountId,
        categoryId: direction == LoanDirection.borrowed ? 'cat_emi' : 'cat_interest',
        amountPaise: interestPaise,
        dateIso: dateIso,
        payee: 'Interest: ${loan.counterparty}',
        linkedModule: 'loan',
        linkedEntityId: loanId,
      );
      interestTxnId = txn.id;
    }

    await _db.into(_db.loanRepayments).insert(
          LoanRepaymentsCompanion.insert(
            id: nextId(),
            loanId: loanId,
            dateIso: dateIso,
            principalPaise: principalPaise,
            interestPaise: Value(interestPaise),
            accountId: accountId,
            principalTxnId: Value(principalTxnId),
            interestTxnId: Value(interestTxnId),
            isDeleted: const Value(false),
            updatedAtHlc: nextHlc(),
          ),
        );
  }

  // ---------------- Savings Goals ----------------

  Future<List<SavingsGoalRecord>> getGoals() async {
    final rows = await _db.select(_db.savingsGoals).get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => SavingsGoalRecord(
            id: r.id,
            name: r.name,
            targetPaise: r.targetPaise,
            savedPaise: r.savedPaise,
            linkedAccountId: r.linkedAccountId,
            targetDateIso: r.targetDateIso,
            note: r.note,
          ),
        )
        .toList(growable: false);
  }

  Future<void> saveGoal({
    required FamilyMember actor,
    String? id,
    required String name,
    required int targetPaise,
    required int savedPaise,
    String? linkedAccountId,
    String? targetDateIso,
    String note = '',
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageBudgets);
    await _db.into(_db.savingsGoals).insertOnConflictUpdate(
          SavingsGoalsCompanion.insert(
            id: id ?? nextId(),
            name: name.trim(),
            targetPaise: targetPaise,
            savedPaise: Value(savedPaise),
            linkedAccountId: Value(linkedAccountId),
            targetDateIso: Value(targetDateIso),
            note: Value(note.trim()),
            isDeleted: const Value(false),
            updatedAtHlc: nextHlc(),
          ),
        );
  }
}

extension on RecurringScheduleRecord {
  String dueDateLabel(String iso) => iso;
}
