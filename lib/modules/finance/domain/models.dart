enum AccountType {
  bank('bank', 'Bank Account', false),
  cash('cash', 'Cash', false),
  upiWallet('upi_wallet', 'UPI Wallet', false),
  creditCard('credit_card', 'Credit Card', true),
  loan('loan', 'Loan', true);

  const AccountType(this.storageValue, this.label, this.isLiability);
  final String storageValue;
  final String label;
  final bool isLiability;

  static AccountType fromStorage(String value) {
    return AccountType.values.firstWhere(
      (t) => t.storageValue == value,
      orElse: () => AccountType.bank,
    );
  }
}

enum TransactionType {
  expense('expense', 'Expense'),
  income('income', 'Income'),
  transfer('transfer', 'Transfer');

  const TransactionType(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static TransactionType fromStorage(String value) {
    return TransactionType.values.firstWhere(
      (t) => t.storageValue == value,
      orElse: () => TransactionType.expense,
    );
  }
}

enum PaymentMethod {
  upi('upi', 'UPI'),
  cash('cash', 'Cash'),
  card('card', 'Card'),
  bankTransfer('bank_transfer', 'Bank Transfer'),
  cheque('cheque', 'Cheque'),
  other('other', 'Other');

  const PaymentMethod(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static PaymentMethod fromStorage(String value) {
    return PaymentMethod.values.firstWhere(
      (m) => m.storageValue == value,
      orElse: () => PaymentMethod.other,
    );
  }
}

enum TransactionStatus {
  none('none', 'Pending'),
  cleared('cleared', 'Cleared'),
  reconciled('reconciled', 'Reconciled'),
  voided('void', 'Void');

  const TransactionStatus(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static TransactionStatus fromStorage(String value) {
    return TransactionStatus.values.firstWhere(
      (s) => s.storageValue == value,
      orElse: () => TransactionStatus.none,
    );
  }
}

enum CategoryKind {
  expense('expense'),
  income('income');

  const CategoryKind(this.storageValue);
  final String storageValue;

  static CategoryKind fromStorage(String value) {
    return CategoryKind.values.firstWhere(
      (k) => k.storageValue == value,
      orElse: () => CategoryKind.expense,
    );
  }
}

class AccountRecord {
  const AccountRecord({
    required this.id,
    required this.name,
    required this.type,
    required this.openingBalancePaise,
    this.isOffBudget = false,
    this.isArchived = false,
    this.isDeleted = false,
    required this.createdByMemberId,
    required this.updatedByMemberId,
    required this.updatedAtHlc,
  });

  final String id;
  final String name;
  final AccountType type;

  /// Signed opening balance in paise.
  /// For liability accounts (creditCard / loan), an amount owed is negative (e.g. -100000 = ₹1,000 owed).
  final int openingBalancePaise;
  final bool isOffBudget;
  final bool isArchived;
  final bool isDeleted;
  final String createdByMemberId;
  final String updatedByMemberId;
  final String updatedAtHlc;
}

class CategoryRecord {
  const CategoryRecord({
    required this.id,
    required this.name,
    required this.kind,
    this.isSystem = false,
    this.carryNegativeDefault = false,
    this.sortOrder = 0,
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String name;
  final CategoryKind kind;
  final bool isSystem;
  final bool carryNegativeDefault;
  final int sortOrder;
  final bool isDeleted;
  final String updatedAtHlc;
}

class SplitLine {
  const SplitLine({
    required this.id,
    required this.transactionId,
    required this.categoryId,
    required this.amountPaise,
    this.note = '',
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String transactionId;
  final String categoryId;
  final int amountPaise;
  final String note;
  final bool isDeleted;
  final String updatedAtHlc;
}

class TransactionRecord {
  const TransactionRecord({
    required this.id,
    required this.type,
    required this.accountId,
    this.toAccountId,
    this.categoryId,
    required this.amountPaise,
    required this.dateIso,
    this.payee = '',
    this.paymentMethod = PaymentMethod.cash,
    this.note = '',
    this.status = TransactionStatus.none,
    this.toStatus,
    this.isReconcileAdjustment = false,
    this.linkedModule,
    this.linkedEntityId,
    this.splits = const [],
    this.isDeleted = false,
    required this.createdByMemberId,
    required this.updatedByMemberId,
    required this.updatedAtHlc,
  });

  final String id;
  final TransactionType type;
  final String accountId;
  final String? toAccountId;
  final String? categoryId;
  final int amountPaise;
  final String dateIso;
  final String payee;
  final PaymentMethod paymentMethod;
  final String note;
  final TransactionStatus status;

  /// Destination account status for transfers (allows independent reconciliation per account).
  final TransactionStatus? toStatus;
  final bool isReconcileAdjustment;
  final String? linkedModule;
  final String? linkedEntityId;
  final List<SplitLine> splits;
  final bool isDeleted;
  final String createdByMemberId;
  final String updatedByMemberId;
  final String updatedAtHlc;

  bool get isSplit => splits.where((s) => !s.isDeleted).isNotEmpty;
}

class PresetSplitLine {
  const PresetSplitLine({
    required this.categoryId,
    required this.amountPaise,
    this.note = '',
  });

  final String categoryId;
  final int amountPaise;
  final String note;

  Map<String, dynamic> toJson() => {
        'categoryId': categoryId,
        'amountPaise': amountPaise,
        'note': note,
      };

  static PresetSplitLine fromJson(Map<String, dynamic> json) => PresetSplitLine(
        categoryId: json['categoryId'] as String,
        amountPaise: json['amountPaise'] as int,
        note: (json['note'] as String?) ?? '',
      );
}

class QuickPresetRecord {
  const QuickPresetRecord({
    required this.id,
    required this.label,
    this.accountId,
    this.paymentMethod = PaymentMethod.cash,
    required this.lines,
    this.sortOrder = 0,
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String label;
  final String? accountId;
  final PaymentMethod paymentMethod;
  final List<PresetSplitLine> lines;
  final int sortOrder;
  final bool isDeleted;
  final String updatedAtHlc;

  int get totalPaise => lines.fold(0, (sum, l) => sum + l.amountPaise);
}

class NetWorthSummary {
  const NetWorthSummary({
    required this.totalAssetsPaise,
    required this.totalLiabilitiesPaise,
    required this.netWorthPaise,
    required this.accountBalancesPaise,
  });

  final int totalAssetsPaise;
  final int totalLiabilitiesPaise;
  final int netWorthPaise;
  final Map<String, int> accountBalancesPaise;
}
