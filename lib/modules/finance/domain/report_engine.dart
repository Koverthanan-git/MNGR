import 'models.dart';
import 'phase4_engines.dart';

class CashFlowPeriod {
  const CashFlowPeriod({
    required this.monthKey,
    required this.incomePaise,
    required this.expensePaise,
    required this.netPaise,
  });

  final String monthKey;
  final int incomePaise;
  final int expensePaise;
  final int netPaise;
}

class CategorySpendRow {
  const CategorySpendRow({
    required this.categoryId,
    required this.categoryName,
    required this.amountPaise,
  });

  final String categoryId;
  final String categoryName;
  final int amountPaise;
}

class NetWorthPoint {
  const NetWorthPoint({
    required this.monthKey,
    required this.assetsPaise,
    required this.liabilitiesPaise,
    required this.netWorthPaise,
  });

  final String monthKey;
  final int assetsPaise;
  final int liabilitiesPaise;
  final int netWorthPaise;
}

class BudgetVsActualRow {
  const BudgetVsActualRow({
    required this.categoryName,
    required this.assignedPaise,
    required this.spentPaise,
    required this.variancePaise,
  });

  final String categoryName;
  final int assignedPaise;
  final int spentPaise;
  final int variancePaise;
}

/// Pure Dart reporting engine computing integer-paise financial reports.
class ReportEngine {
  const ReportEngine._();

  static List<CashFlowPeriod> cashFlowByMonth(Iterable<TransactionRecord> transactions) {
    final byMonth = <String, ({int income, int expense})>{};
    for (final t in transactions) {
      if (t.isDeleted || t.status == TransactionStatus.voided) continue;
      if (t.type == TransactionType.transfer) continue;
      final mk = t.dateIso.substring(0, 7);
      final cur = byMonth[mk] ?? (income: 0, expense: 0);
      if (t.type == TransactionType.income) {
        byMonth[mk] = (income: cur.income + t.amountPaise, expense: cur.expense);
      } else {
        byMonth[mk] = (income: cur.income, expense: cur.expense + t.amountPaise);
      }
    }
    final keys = byMonth.keys.toList()..sort();
    return keys
        .map(
          (k) => CashFlowPeriod(
            monthKey: k,
            incomePaise: byMonth[k]!.income,
            expensePaise: byMonth[k]!.expense,
            netPaise: byMonth[k]!.income - byMonth[k]!.expense,
          ),
        )
        .toList(growable: false);
  }

  static List<CategorySpendRow> categorySpending(
    Iterable<TransactionRecord> transactions,
    List<CategoryRecord> categories, {
    String? monthKey,
  }) {
    final catNames = {for (final c in categories) c.id: c.name};
    final totals = <String, int>{};

    for (final t in transactions) {
      if (t.isDeleted || t.status == TransactionStatus.voided) continue;
      if (t.type != TransactionType.expense) continue;
      if (monthKey != null && !t.dateIso.startsWith(monthKey)) continue;

      final splits = t.splits.where((s) => !s.isDeleted).toList();
      if (splits.isNotEmpty) {
        for (final s in splits) {
          totals[s.categoryId] = (totals[s.categoryId] ?? 0) + s.amountPaise;
        }
      } else if (t.categoryId != null) {
        totals[t.categoryId!] = (totals[t.categoryId!] ?? 0) + t.amountPaise;
      }
    }

    final rows = totals.entries
        .map(
          (e) => CategorySpendRow(
            categoryId: e.key,
            categoryName: catNames[e.key] ?? e.key,
            amountPaise: e.value,
          ),
        )
        .toList()
      ..sort((a, b) => b.amountPaise.compareTo(a.amountPaise));
    return rows;
  }

  static List<NetWorthPoint> netWorthTrend(
    List<AccountRecord> accounts,
    List<TransactionRecord> transactions,
  ) {
    final months = <String>{};
    for (final t in transactions) {
      if (!t.isDeleted && t.status != TransactionStatus.voided) {
        months.add(t.dateIso.substring(0, 7));
      }
    }
    if (months.isEmpty) return const [];
    final sortedMonths = months.toList()..sort();

    final points = <NetWorthPoint>[];
    for (final mk in sortedMonths) {
      final balances = <String, int>{
        for (final a in accounts)
          if (!a.isDeleted) a.id: a.openingBalancePaise,
      };
      for (final t in transactions) {
        if (t.isDeleted || t.status == TransactionStatus.voided) continue;
        if (t.dateIso.substring(0, 7).compareTo(mk) > 0) continue;

        switch (t.type) {
          case TransactionType.expense:
            if (balances.containsKey(t.accountId)) {
              balances[t.accountId] = balances[t.accountId]! - t.amountPaise;
            }
          case TransactionType.income:
            if (balances.containsKey(t.accountId)) {
              balances[t.accountId] = balances[t.accountId]! + t.amountPaise;
            }
          case TransactionType.transfer:
            if (balances.containsKey(t.accountId)) {
              balances[t.accountId] = balances[t.accountId]! - t.amountPaise;
            }
            if (t.toAccountId != null && balances.containsKey(t.toAccountId)) {
              balances[t.toAccountId!] = balances[t.toAccountId!]! + t.amountPaise;
            }
        }
      }

      var assets = 0;
      var liabilities = 0;
      for (final a in accounts) {
        if (a.isDeleted) continue;
        final b = balances[a.id] ?? 0;
        if (a.type.isLiability) {
          if (b <= 0) {
            liabilities += -b;
          } else {
            assets += b;
          }
        } else {
          if (b >= 0) {
            assets += b;
          } else {
            liabilities += -b;
          }
        }
      }
      points.add(
        NetWorthPoint(
          monthKey: mk,
          assetsPaise: assets,
          liabilitiesPaise: liabilities,
          netWorthPaise: assets - liabilities,
        ),
      );
    }
    return points;
  }

  static List<BudgetVsActualRow> budgetVsActual(MonthBudgetSummary summary) {
    return summary.lines
        .where((l) => l.assignedPaise > 0 || l.spentPaise > 0)
        .map(
          (l) => BudgetVsActualRow(
            categoryName: l.category.name,
            assignedPaise: l.assignedPaise,
            spentPaise: l.spentPaise,
            variancePaise: l.assignedPaise - l.spentPaise,
          ),
        )
        .toList(growable: false);
  }
}
