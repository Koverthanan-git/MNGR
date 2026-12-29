import 'dart:math' as math;

import 'models.dart';

// ---------------------------------------------------------------------------
// Envelope Budget Engine
// ---------------------------------------------------------------------------

class BudgetAllocationRecord {
  const BudgetAllocationRecord({
    required this.id,
    required this.monthKey,
    required this.categoryId,
    required this.assignedPaise,
    this.carryNegative = false,
  });

  final String id;
  final String monthKey;
  final String categoryId;
  final int assignedPaise;
  final bool carryNegative;

  static String deterministicId(String monthKey, String categoryId) => '$monthKey::$categoryId';
}

class CategoryBudgetLine {
  const CategoryBudgetLine({
    required this.category,
    required this.carriedPaise,
    required this.assignedPaise,
    required this.spentPaise,
    required this.availablePaise,
    required this.carryNegative,
  });

  final CategoryRecord category;
  final int carriedPaise;
  final int assignedPaise;
  final int spentPaise;
  final int availablePaise;
  final bool carryNegative;
}

class MonthBudgetSummary {
  const MonthBudgetSummary({
    required this.monthKey,
    required this.unassignedPaise,
    required this.totalCarriedPaise,
    required this.totalAssignedPaise,
    required this.totalSpentPaise,
    required this.totalAvailablePaise,
    required this.lines,
  });

  final String monthKey;
  final int unassignedPaise;
  final int totalCarriedPaise;
  final int totalAssignedPaise;
  final int totalSpentPaise;
  final int totalAvailablePaise;
  final List<CategoryBudgetLine> lines;
}

class EnvelopeBudgetEngine {
  const EnvelopeBudgetEngine._();

  /// Computes envelope budget state for [targetMonth] (`YYYY-MM`), propagating
  /// carry-forward balances and overspending rules from the earliest activity
  /// month up to [targetMonth].
  ///
  /// Confirmed rules:
  /// - `bank`, `cash`, `upiWallet` (unless `isOffBudget`) feed available cash.
  /// - Credit card expenses deduct from category envelopes immediately; paying
  ///   the card bill is an uncategorized transfer.
  /// - Category available = carried + assigned - spent.
  /// - Overspending resets category to 0 next month and reduces next month's
  ///   unassigned money unless `carryNegative` is enabled for that category.
  static MonthBudgetSummary computeMonth({
    required String targetMonth,
    required List<AccountRecord> accounts,
    required List<CategoryRecord> categories,
    required List<TransactionRecord> transactions,
    required List<BudgetAllocationRecord> allocations,
  }) {
    final onBudgetAssetIds = {
      for (final a in accounts)
        if (!a.isDeleted && !a.type.isLiability && !a.isOffBudget) a.id,
    };
    final budgetedAccountIds = {
      for (final a in accounts)
        if (!a.isDeleted && !a.isOffBudget && a.type != AccountType.loan) a.id,
    };

    var openingCashPaise = 0;
    for (final a in accounts) {
      if (!a.isDeleted && onBudgetAssetIds.contains(a.id)) {
        openingCashPaise += a.openingBalancePaise;
      }
    }

    final expenseCategories = categories
        .where((c) => !c.isDeleted && !c.isSystem && c.kind == CategoryKind.expense)
        .toList(growable: false);

    // Collect months from earliest transaction/allocation up to targetMonth.
    final allMonths = <String>{targetMonth};
    final incomeByMonth = <String, int>{};
    final spentByMonthCat = <String, Map<String, int>>{};

    for (final txn in transactions) {
      if (txn.isDeleted || txn.status == TransactionStatus.voided) continue;
      if (txn.type == TransactionType.transfer) continue;
      if (!budgetedAccountIds.contains(txn.accountId)) continue;

      final mk = txn.dateIso.substring(0, 7);
      if (mk.compareTo(targetMonth) > 0) continue;
      allMonths.add(mk);

      if (txn.type == TransactionType.income) {
        incomeByMonth[mk] = (incomeByMonth[mk] ?? 0) + txn.amountPaise;
      } else if (txn.type == TransactionType.expense) {
        final catMap = spentByMonthCat.putIfAbsent(mk, () => <String, int>{});
        final activeSplits = txn.splits.where((s) => !s.isDeleted).toList();
        if (activeSplits.isNotEmpty) {
          for (final s in activeSplits) {
            catMap[s.categoryId] = (catMap[s.categoryId] ?? 0) + s.amountPaise;
          }
        } else if (txn.categoryId != null) {
          catMap[txn.categoryId!] = (catMap[txn.categoryId!] ?? 0) + txn.amountPaise;
        }
      }
    }

    final allocMap = <String, Map<String, BudgetAllocationRecord>>{};
    for (final a in allocations) {
      if (a.monthKey.compareTo(targetMonth) > 0) continue;
      allMonths.add(a.monthKey);
      allocMap.putIfAbsent(a.monthKey, () => {})[a.categoryId] = a;
    }

    final sortedMonths = allMonths.toList()..sort();
    final firstMonth = sortedMonths.first;
    final contiguousMonths = _monthRange(firstMonth, targetMonth);

    final carried = <String, int>{for (final c in expenseCategories) c.id: 0};
    var unassigned = openingCashPaise;
    var lastLines = <CategoryBudgetLine>[];
    var lastCarriedTotal = 0;
    var lastAssignedTotal = 0;
    var lastSpentTotal = 0;
    var lastAvailableTotal = 0;

    for (final mk in contiguousMonths) {
      unassigned += incomeByMonth[mk] ?? 0;

      final monthLines = <CategoryBudgetLine>[];
      var mCarried = 0;
      var mAssigned = 0;
      var mSpent = 0;
      var mAvailable = 0;
      var nonCarriedOverspent = 0;

      for (final cat in expenseCategories) {
        final alloc = allocMap[mk]?[cat.id];
        final assigned = alloc?.assignedPaise ?? 0;
        final carryNeg = alloc?.carryNegative ?? cat.carryNegativeDefault;
        final spent = spentByMonthCat[mk]?[cat.id] ?? 0;
        final startCarry = carried[cat.id] ?? 0;
        final available = startCarry + assigned - spent;

        unassigned -= assigned;
        mCarried += startCarry;
        mAssigned += assigned;
        mSpent += spent;
        mAvailable += available;

        monthLines.add(
          CategoryBudgetLine(
            category: cat,
            carriedPaise: startCarry,
            assignedPaise: assigned,
            spentPaise: spent,
            availablePaise: available,
            carryNegative: carryNeg,
          ),
        );

        // Prepare carry-forward into next month
        if (available >= 0) {
          carried[cat.id] = available;
        } else if (carryNeg) {
          carried[cat.id] = available;
        } else {
          carried[cat.id] = 0;
          nonCarriedOverspent += -available;
        }
      }

      if (mk == targetMonth) {
        lastLines = monthLines;
        lastCarriedTotal = mCarried;
        lastAssignedTotal = mAssigned;
        lastSpentTotal = mSpent;
        lastAvailableTotal = mAvailable;
        break;
      }

      // Default overspending reduces next month's unassigned money.
      unassigned -= nonCarriedOverspent;
    }

    return MonthBudgetSummary(
      monthKey: targetMonth,
      unassignedPaise: unassigned,
      totalCarriedPaise: lastCarriedTotal,
      totalAssignedPaise: lastAssignedTotal,
      totalSpentPaise: lastSpentTotal,
      totalAvailablePaise: lastAvailableTotal,
      lines: lastLines,
    );
  }

  static List<String> _monthRange(String startMonth, String endMonth) {
    final sParts = startMonth.split('-').map(int.parse).toList();
    final eParts = endMonth.split('-').map(int.parse).toList();
    var y = sParts[0];
    var m = sParts[1];
    final endY = eParts[0];
    final endM = eParts[1];
    final out = <String>[];
    while (y < endY || (y == endY && m <= endM)) {
      out.add('${y.toString().padLeft(4, '0')}-${m.toString().padLeft(2, '0')}');
      m += 1;
      if (m > 12) {
        m = 1;
        y += 1;
      }
    }
    return out;
  }
}

// ---------------------------------------------------------------------------
// Recurring Schedules Engine
// ---------------------------------------------------------------------------

enum RecurrenceFrequency {
  once('once', 'Once'),
  daily('daily', 'Daily'),
  weekly('weekly', 'Weekly'),
  monthly('monthly', 'Monthly'),
  yearly('yearly', 'Yearly'),
  everyN('every_n', 'Every N Days');

  const RecurrenceFrequency(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static RecurrenceFrequency fromStorage(String value) => RecurrenceFrequency.values.firstWhere(
        (f) => f.storageValue == value,
        orElse: () => RecurrenceFrequency.monthly,
      );
}

enum OccurrenceStatus {
  pending('pending', 'Pending'),
  paid('paid', 'Paid'),
  skipped('skipped', 'Skipped');

  const OccurrenceStatus(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static OccurrenceStatus fromStorage(String value) => OccurrenceStatus.values.firstWhere(
        (s) => s.storageValue == value,
        orElse: () => OccurrenceStatus.pending,
      );
}

class RecurringScheduleRecord {
  const RecurringScheduleRecord({
    required this.id,
    required this.title,
    required this.type,
    required this.accountId,
    this.toAccountId,
    this.categoryId,
    required this.amountPaise,
    required this.frequency,
    this.intervalN = 1,
    this.anchorDay = 1,
    required this.startDateIso,
    this.endDateIso,
    this.isActive = true,
  });

  final String id;
  final String title;
  final TransactionType type;
  final String accountId;
  final String? toAccountId;
  final String? categoryId;
  final int amountPaise;
  final RecurrenceFrequency frequency;
  final int intervalN;
  final int anchorDay;
  final String startDateIso;
  final String? endDateIso;
  final bool isActive;
}

class RecurringOccurrenceRecord {
  const RecurringOccurrenceRecord({
    required this.id,
    required this.scheduleId,
    required this.dueDateIso,
    required this.status,
    this.transactionId,
  });

  final String id;
  final String scheduleId;
  final String dueDateIso;
  final OccurrenceStatus status;
  final String? transactionId;

  static String deterministicId(String scheduleId, String dueDateIso) =>
      '$scheduleId::$dueDateIso';
}

class RecurrenceEngine {
  const RecurrenceEngine._();

  /// Generates all due date ISO strings for [schedule] up to [horizonDateIso],
  /// clamping month-end dates using `schedule.anchorDay` (e.g., Jan 31 -> Feb 28/29 -> Mar 31).
  static List<String> generateDueDates({
    required RecurringScheduleRecord schedule,
    required String horizonDateIso,
  }) {
    if (!schedule.isActive) return const [];
    final start = DateTime.parse(schedule.startDateIso);
    final horizon = DateTime.parse(horizonDateIso);
    final end = schedule.endDateIso != null && schedule.endDateIso!.isNotEmpty
        ? DateTime.parse(schedule.endDateIso!)
        : null;
    final limit = end != null && end.isBefore(horizon) ? end : horizon;
    if (start.isAfter(limit)) return const [];

    final dates = <String>[];
    var cursor = start;
    var monthOffset = 0;

    while (!cursor.isAfter(limit)) {
      dates.add(_fmtIso(cursor));
      switch (schedule.frequency) {
        case RecurrenceFrequency.once:
          return dates;
        case RecurrenceFrequency.daily:
          cursor = cursor.add(const Duration(days: 1));
        case RecurrenceFrequency.weekly:
          cursor = cursor.add(const Duration(days: 7));
        case RecurrenceFrequency.everyN:
          final step = math.max(1, schedule.intervalN);
          cursor = cursor.add(Duration(days: step));
        case RecurrenceFrequency.monthly:
          monthOffset += math.max(1, schedule.intervalN);
          cursor = _addMonthsClamped(start, monthOffset, schedule.anchorDay);
        case RecurrenceFrequency.yearly:
          monthOffset += 12 * math.max(1, schedule.intervalN);
          cursor = _addMonthsClamped(start, monthOffset, schedule.anchorDay);
      }
    }
    return dates;
  }

  static DateTime _addMonthsClamped(DateTime start, int addMonths, int anchorDay) {
    final zeroMonth = (start.month - 1) + addMonths;
    final year = start.year + (zeroMonth ~/ 12);
    final month = (zeroMonth % 12) + 1;
    final daysInTarget = DateTime.utc(year, month + 1, 0).day;
    final day = math.max(1, math.min(anchorDay, daysInTarget));
    return DateTime(year, month, day);
  }

  static String _fmtIso(DateTime dt) {
    return '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }
}

// ---------------------------------------------------------------------------
// Loans (Money Lent & Borrowed) & Savings Goals
// ---------------------------------------------------------------------------

enum LoanDirection {
  lent('lent', 'Money Lent'),
  borrowed('borrowed', 'Money Borrowed');

  const LoanDirection(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static LoanDirection fromStorage(String value) => LoanDirection.values.firstWhere(
        (d) => d.storageValue == value,
        orElse: () => LoanDirection.borrowed,
      );
}

class LoanSummary {
  const LoanSummary({
    required this.id,
    required this.direction,
    required this.counterparty,
    required this.principalPaise,
    required this.repaidPrincipalPaise,
    required this.interestPaidPaise,
    required this.outstandingPaise,
    this.linkedAccountId,
    required this.startDateIso,
    this.dueDateIso,
  });

  final String id;
  final LoanDirection direction;
  final String counterparty;
  final int principalPaise;
  final int repaidPrincipalPaise;
  final int interestPaidPaise;
  final int outstandingPaise;
  final String? linkedAccountId;
  final String startDateIso;
  final String? dueDateIso;
}

class SavingsGoalRecord {
  const SavingsGoalRecord({
    required this.id,
    required this.name,
    required this.targetPaise,
    required this.savedPaise,
    this.linkedAccountId,
    this.targetDateIso,
    this.note = '',
  });

  final String id;
  final String name;
  final int targetPaise;
  final int savedPaise;
  final String? linkedAccountId;
  final String? targetDateIso;
  final String note;

  int get remainingPaise => math.max(0, targetPaise - savedPaise);
}
