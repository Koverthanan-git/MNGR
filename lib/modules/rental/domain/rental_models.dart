enum LeaseStatus {
  active('active', 'Active'),
  ended('ended', 'Ended');

  const LeaseStatus(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static LeaseStatus fromStorage(String value) => LeaseStatus.values.firstWhere(
        (s) => s.storageValue == value,
        orElse: () => LeaseStatus.active,
      );
}

enum RentChargeStatus {
  upcoming('upcoming', 'Upcoming'),
  due('due', 'Due'),
  partial('partial', 'Partial'),
  paid('paid', 'Paid'),
  overdue('overdue', 'Overdue');

  const RentChargeStatus(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static RentChargeStatus fromStorage(String value) => RentChargeStatus.values.firstWhere(
        (s) => s.storageValue == value,
        orElse: () => RentChargeStatus.due,
      );
}

enum DepositEntryType {
  collected('collected', 'Collected'),
  deduction('deduction', 'Deduction'),
  refund('refund', 'Refund');

  const DepositEntryType(this.storageValue, this.label);
  final String storageValue;
  final String label;

  static DepositEntryType fromStorage(String value) => DepositEntryType.values.firstWhere(
        (s) => s.storageValue == value,
        orElse: () => DepositEntryType.collected,
      );
}

class PropertyRecord {
  const PropertyRecord({
    required this.id,
    required this.name,
    this.address = '',
    this.notes = '',
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String name;
  final String address;
  final String notes;
  final bool isDeleted;
  final String updatedAtHlc;
}

class UnitRecord {
  const UnitRecord({
    required this.id,
    required this.propertyId,
    required this.label,
    this.notes = '',
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String propertyId;
  final String label;
  final String notes;
  final bool isDeleted;
  final String updatedAtHlc;
}

class TenantRecord {
  const TenantRecord({
    required this.id,
    required this.name,
    this.phone = '',
    this.notes = '',
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String name;
  final String phone;
  final String notes;
  final bool isDeleted;
  final String updatedAtHlc;
}

class LeaseRecord {
  const LeaseRecord({
    required this.id,
    required this.unitId,
    required this.tenantId,
    required this.rentPaise,
    required this.dueDay,
    required this.startDateIso,
    this.endDateIso,
    required this.depositAgreedPaise,
    this.status = LeaseStatus.active,
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String unitId;
  final String tenantId;
  final int rentPaise;
  final int dueDay;
  final String startDateIso;
  final String? endDateIso;
  final int depositAgreedPaise;
  final LeaseStatus status;
  final bool isDeleted;
  final String updatedAtHlc;
}

class RentChargeRecord {
  const RentChargeRecord({
    required this.id, // deterministic: <leaseId>::<yyyy-mm>
    required this.leaseId,
    required this.monthKey,
    required this.dueDateIso,
    required this.amountPaise,
    required this.status,
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String leaseId;
  final String monthKey;
  final String dueDateIso;
  final int amountPaise;
  final RentChargeStatus status;
  final bool isDeleted;
  final String updatedAtHlc;

  static String deterministicId(String leaseId, String monthKey) => '$leaseId::$monthKey';
}

class RentPaymentRecord {
  const RentPaymentRecord({
    required this.id,
    required this.leaseId,
    required this.tenantId,
    required this.amountPaise,
    required this.dateIso,
    required this.accountId,
    this.paymentMethod = 'upi',
    this.note = '',
    this.linkedFinanceTxnId,
    this.isVoid = false,
    this.isDeleted = false,
    required this.createdByMemberId,
    required this.updatedByMemberId,
    required this.updatedAtHlc,
  });

  final String id;
  final String leaseId;
  final String tenantId;
  final int amountPaise;
  final String dateIso;
  final String accountId;
  final String paymentMethod;
  final String note;
  final String? linkedFinanceTxnId;
  final bool isVoid;
  final bool isDeleted;
  final String createdByMemberId;
  final String updatedByMemberId;
  final String updatedAtHlc;
}

class RentAllocationRecord {
  const RentAllocationRecord({
    required this.id,
    required this.paymentId,
    required this.chargeId,
    required this.allocatedPaise,
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String paymentId;
  final String chargeId;
  final int allocatedPaise;
  final bool isDeleted;
  final String updatedAtHlc;
}

class DepositEntryRecord {
  const DepositEntryRecord({
    required this.id,
    required this.leaseId,
    required this.entryType,
    required this.amountPaise,
    required this.dateIso,
    this.accountId,
    this.linkedFinanceTxnId,
    this.note = '',
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String leaseId;
  final DepositEntryType entryType;
  final int amountPaise;
  final String dateIso;
  final String? accountId;
  final String? linkedFinanceTxnId;
  final String note;
  final bool isDeleted;
  final String updatedAtHlc;
}

class LeaseSummaryView {
  const LeaseSummaryView({
    required this.lease,
    required this.property,
    required this.unit,
    required this.tenant,
    required this.charges,
    required this.paidByChargeId,
    required this.totalPendingPaise,
    required this.advancePaise,
    required this.depositHeldPaise,
  });

  final LeaseRecord lease;
  final PropertyRecord? property;
  final UnitRecord? unit;
  final TenantRecord? tenant;
  final List<RentChargeRecord> charges;
  final Map<String, int> paidByChargeId;
  final int totalPendingPaise;
  final int advancePaise;
  final int depositHeldPaise;
}
