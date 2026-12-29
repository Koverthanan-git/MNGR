import 'models.dart';

/// Pure Dart engine deriving account balances and Net Worth from ledger entries.
/// Balances are never stored as editable truth.
class BalanceEngine {
  const BalanceEngine._();

  /// Computes derived signed balance for [account].
  /// For liability accounts (credit card / loan), a negative balance represents
  /// money owed (e.g. -100000 paise = ₹1,000.00 liability).
  static int computeAccountBalancePaise(
    AccountRecord account,
    Iterable<TransactionRecord> transactions, {
    bool clearedOnly = false,
  }) {
    var balance = account.openingBalancePaise;
    for (final txn in transactions) {
      if (txn.isDeleted) continue;

      switch (txn.type) {
        case TransactionType.expense:
          if (txn.accountId != account.id) continue;
          if (_counts(txn.status, clearedOnly: clearedOnly)) {
            balance -= txn.amountPaise;
          }
        case TransactionType.income:
          if (txn.accountId != account.id) continue;
          if (_counts(txn.status, clearedOnly: clearedOnly)) {
            balance += txn.amountPaise;
          }
        case TransactionType.transfer:
          if (txn.accountId == account.id &&
              _counts(txn.status, clearedOnly: clearedOnly)) {
            balance -= txn.amountPaise;
          }
          if (txn.toAccountId == account.id &&
              _counts(txn.toStatus ?? txn.status, clearedOnly: clearedOnly)) {
            balance += txn.amountPaise;
          }
      }
    }
    return balance;
  }

  static bool _counts(TransactionStatus status, {required bool clearedOnly}) {
    if (status == TransactionStatus.voided) return false;
    if (!clearedOnly) return true;
    return status == TransactionStatus.cleared || status == TransactionStatus.reconciled;
  }

  /// Derives Net Worth = Total Assets - Total Liabilities across all non-deleted accounts.
  static NetWorthSummary computeNetWorth(
    Iterable<AccountRecord> accounts,
    Iterable<TransactionRecord> transactions,
  ) {
    final txnList = transactions.toList(growable: false);
    final balances = <String, int>{};
    var assets = 0;
    var liabilities = 0;

    for (final account in accounts) {
      if (account.isDeleted) continue;
      final bal = computeAccountBalancePaise(account, txnList);
      balances[account.id] = bal;

      if (account.type.isLiability) {
        // Liability owed is positive when signed balance is negative.
        // If a card is overpaid (signed > 0), it reduces liabilities (or adds to assets).
        if (bal <= 0) {
          liabilities += -bal;
        } else {
          assets += bal;
        }
      } else {
        if (bal >= 0) {
          assets += bal;
        } else {
          // Overdrawn bank account is a short-term liability.
          liabilities += -bal;
        }
      }
    }

    return NetWorthSummary(
      totalAssetsPaise: assets,
      totalLiabilitiesPaise: liabilities,
      netWorthPaise: assets - liabilities,
      accountBalancesPaise: balances,
    );
  }

  /// Computes category-wise expense/income totals (expanding split transactions cleanly).
  static Map<String, int> computeCategoryTotalsPaise(
    Iterable<TransactionRecord> transactions, {
    TransactionType? filterType,
  }) {
    final totals = <String, int>{};
    for (final txn in transactions) {
      if (txn.isDeleted || txn.status == TransactionStatus.voided) continue;
      if (txn.type == TransactionType.transfer) continue;
      if (filterType != null && txn.type != filterType) continue;

      final activeSplits = txn.splits.where((s) => !s.isDeleted).toList();
      if (activeSplits.isNotEmpty) {
        for (final split in activeSplits) {
          totals[split.categoryId] = (totals[split.categoryId] ?? 0) + split.amountPaise;
        }
      } else if (txn.categoryId != null) {
        totals[txn.categoryId!] = (totals[txn.categoryId!] ?? 0) + txn.amountPaise;
      }
    }
    return totals;
  }
}
