import '../../../core/auth/role.dart';

class FinanceAccountSummary {
  const FinanceAccountSummary({
    required this.id,
    required this.name,
    required this.typeLabel,
  });

  final String id;
  final String name;
  final String typeLabel;
}

/// Public service interface that Rental uses to talk to Finance.
/// Rental never imports Finance internals or writes to Finance tables directly.
abstract interface class RentalFinanceGateway {
  Future<List<FinanceAccountSummary>> listReceivingAccounts();

  Future<String> createRentalIncomeTransaction({
    required FamilyMember actor,
    required String accountId,
    required int amountPaise,
    required String dateIso,
    required String payee,
    required String paymentMethodStorage,
    required String note,
    required String linkedPaymentId,
    bool isDepositRecovery = false,
  });

  Future<void> updateLinkedRentalTransaction({
    required FamilyMember actor,
    required String linkedFinanceTxnId,
    required String accountId,
    required int amountPaise,
    required String dateIso,
    required String payee,
    required String paymentMethodStorage,
    required String note,
    required bool isVoid,
  });

  Future<void> voidLinkedRentalTransaction({
    required FamilyMember actor,
    required String linkedFinanceTxnId,
  });
}
