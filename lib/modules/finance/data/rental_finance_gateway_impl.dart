import '../../../core/auth/role.dart';
import '../../rental/contracts/rental_finance_gateway.dart';
import '../domain/models.dart';
import 'finance_repository.dart';

/// Finance-owned implementation of [RentalFinanceGateway].
class RentalFinanceGatewayImpl implements RentalFinanceGateway {
  RentalFinanceGatewayImpl(this._financeRepo);

  final FinanceRepository _financeRepo;

  @override
  Future<List<FinanceAccountSummary>> listReceivingAccounts() async {
    final accounts = await _financeRepo.getAccounts();
    return accounts
        .where((a) => !a.type.isLiability)
        .map(
          (a) => FinanceAccountSummary(
            id: a.id,
            name: a.name,
            typeLabel: a.type.label,
          ),
        )
        .toList(growable: false);
  }

  @override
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
  }) async {
    final txn = await _financeRepo.saveTransaction(
      actor: actor,
      type: TransactionType.income,
      accountId: accountId,
      categoryId: isDepositRecovery ? 'cat_deposit_recovery' : 'cat_rental_income',
      amountPaise: amountPaise,
      dateIso: dateIso,
      payee: payee,
      paymentMethod: PaymentMethod.fromStorage(paymentMethodStorage),
      note: note,
      status: TransactionStatus.cleared,
      linkedModule: 'rental',
      linkedEntityId: linkedPaymentId,
    );
    return txn.id;
  }

  @override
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
  }) async {
    final txns = await _financeRepo.getTransactions(includeDeleted: true);
    final existing = txns.where((t) => t.id == linkedFinanceTxnId).firstOrNull;
    if (existing == null) return;

    await _financeRepo.saveTransaction(
      actor: actor,
      id: existing.id,
      type: TransactionType.income,
      accountId: accountId,
      categoryId: existing.categoryId ?? 'cat_rental_income',
      amountPaise: amountPaise,
      dateIso: dateIso,
      payee: payee,
      paymentMethod: PaymentMethod.fromStorage(paymentMethodStorage),
      note: note,
      status: isVoid ? TransactionStatus.voided : TransactionStatus.cleared,
      linkedModule: 'rental',
      linkedEntityId: existing.linkedEntityId,
    );
  }

  @override
  Future<void> voidLinkedRentalTransaction({
    required FamilyMember actor,
    required String linkedFinanceTxnId,
  }) async {
    await _financeRepo.setTransactionStatus(
      actor: actor,
      transactionId: linkedFinanceTxnId,
      status: TransactionStatus.voided,
    );
  }
}
