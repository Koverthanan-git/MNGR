import 'models.dart';

class LedgerValidationException implements Exception {
  const LedgerValidationException(this.message);
  final String message;

  @override
  String toString() => 'LedgerValidationException: $message';
}

class TransactionValidator {
  const TransactionValidator._();

  static void validate(
    TransactionRecord txn, {
    required Map<String, AccountRecord> accountsById,
    required Map<String, CategoryRecord> categoriesById,
  }) {
    if (txn.amountPaise <= 0) {
      throw const LedgerValidationException('Transaction amount must be greater than zero.');
    }
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(txn.dateIso)) {
      throw LedgerValidationException('Invalid ISO date "${txn.dateIso}". Expected YYYY-MM-DD.');
    }
    final fromAccount = accountsById[txn.accountId];
    if (fromAccount == null || fromAccount.isDeleted) {
      throw const LedgerValidationException('Source account does not exist.');
    }

    final activeSplits = txn.splits.where((s) => !s.isDeleted).toList();

    switch (txn.type) {
      case TransactionType.transfer:
        if (txn.toAccountId == null || txn.toAccountId!.isEmpty) {
          throw const LedgerValidationException('Transfer requires a destination account.');
        }
        if (txn.toAccountId == txn.accountId) {
          throw const LedgerValidationException('Transfer source and destination accounts must differ.');
        }
        final toAccount = accountsById[txn.toAccountId!];
        if (toAccount == null || toAccount.isDeleted) {
          throw const LedgerValidationException('Destination account does not exist.');
        }
        if (txn.categoryId != null || activeSplits.isNotEmpty) {
          throw const LedgerValidationException(
            'Transfers cannot have categories or splits. Record fees as a separate expense.',
          );
        }
      case TransactionType.expense:
      case TransactionType.income:
        if (txn.toAccountId != null) {
          throw const LedgerValidationException('Only transfers may specify a destination account.');
        }
        if (activeSplits.isNotEmpty) {
          if (txn.categoryId != null) {
            throw const LedgerValidationException(
              'Split transaction must assign categories on split lines, not top-level category.',
            );
          }
          var sum = 0;
          for (final split in activeSplits) {
            if (split.amountPaise <= 0) {
              throw const LedgerValidationException('Each split line must be greater than zero.');
            }
            final cat = categoriesById[split.categoryId];
            if (cat == null || cat.isDeleted) {
              throw LedgerValidationException('Invalid split category "${split.categoryId}".');
            }
            sum += split.amountPaise;
          }
          if (sum != txn.amountPaise) {
            throw LedgerValidationException(
              'Split total ($sum paise) does not match transaction total (${txn.amountPaise} paise).',
            );
          }
        } else {
          if (txn.categoryId == null || txn.categoryId!.isEmpty) {
            throw const LedgerValidationException('Expense or income requires a category or splits.');
          }
          final cat = categoriesById[txn.categoryId!];
          if (cat == null || cat.isDeleted) {
            throw LedgerValidationException('Invalid category "${txn.categoryId}".');
          }
        }
    }
  }

  /// Validates that a reconciliation adjustment matches `statement - cleared`.
  static TransactionRecord? buildReconciliationAdjustment({
    required String newTxnId,
    required AccountRecord account,
    required int statementBalancePaise,
    required int clearedBalancePaise,
    required String dateIso,
    required String actorMemberId,
    required String hlc,
    String expenseCategoryId = 'cat_reconcile_expense',
    String incomeCategoryId = 'cat_reconcile_income',
  }) {
    final diff = statementBalancePaise - clearedBalancePaise;
    if (diff == 0) return null;

    return TransactionRecord(
      id: newTxnId,
      type: diff > 0 ? TransactionType.income : TransactionType.expense,
      accountId: account.id,
      categoryId: diff > 0 ? incomeCategoryId : expenseCategoryId,
      amountPaise: diff.abs(),
      dateIso: dateIso,
      payee: 'Reconciliation Adjustment',
      paymentMethod: PaymentMethod.other,
      note: 'Statement balance adjustment for ${account.name}',
      status: TransactionStatus.reconciled,
      isReconcileAdjustment: true,
      createdByMemberId: actorMemberId,
      updatedByMemberId: actorMemberId,
      updatedAtHlc: hlc,
    );
  }
}
