import 'dart:math' as math;

import '../../../core/money/money.dart';
import 'rental_models.dart';

/// Pure Dart rental domain engine:
/// - Deterministic monthly rent charge generation (unique key `leaseId::yyyy-mm`)
/// - FIFO allocation of payments to oldest unpaid charges first, keeping excess as advance
/// - Charge status derivation (`upcoming`, `due`, `partial`, `paid`, `overdue`)
/// - Security deposit liability calculation
/// - Prefilled WhatsApp reminder builder
class RentalEngine {
  const RentalEngine._();

  static String computeDueDateIso(String monthKey, int dueDay) {
    final parts = monthKey.split('-');
    final year = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final daysInMonth = DateTime.utc(year, month + 1, 0).day;
    final clampedDay = math.max(1, math.min(dueDay, daysInMonth));
    return '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${clampedDay.toString().padLeft(2, '0')}';
  }

  /// Generates a deterministic monthly charge for [lease] if active during [monthKey]
  /// and not already present in [existingChargeIds]. Never alters existing past charges.
  static RentChargeRecord? buildMonthlyChargeIfMissing({
    required LeaseRecord lease,
    required String monthKey,
    required Set<String> existingChargeIds,
    required String todayIso,
    required String hlc,
  }) {
    if (lease.isDeleted || lease.status != LeaseStatus.active) return null;
    final chargeId = RentChargeRecord.deterministicId(lease.id, monthKey);
    if (existingChargeIds.contains(chargeId)) return null;

    // Lease must have started on or before the end of monthKey, and not ended before start of monthKey.
    final startMonth = lease.startDateIso.substring(0, 7);
    if (monthKey.compareTo(startMonth) < 0) return null;
    if (lease.endDateIso != null && lease.endDateIso!.isNotEmpty) {
      final endMonth = lease.endDateIso!.substring(0, 7);
      if (monthKey.compareTo(endMonth) > 0) return null;
    }

    final dueDateIso = computeDueDateIso(monthKey, lease.dueDay);
    final status = deriveChargeStatus(
      amountPaise: lease.rentPaise,
      allocatedPaise: 0,
      dueDateIso: dueDateIso,
      todayIso: todayIso,
    );

    return RentChargeRecord(
      id: chargeId,
      leaseId: lease.id,
      monthKey: monthKey,
      dueDateIso: dueDateIso,
      amountPaise: lease.rentPaise,
      status: status,
      updatedAtHlc: hlc,
    );
  }

  static RentChargeStatus deriveChargeStatus({
    required int amountPaise,
    required int allocatedPaise,
    required String dueDateIso,
    required String todayIso,
  }) {
    if (allocatedPaise >= amountPaise && amountPaise > 0) {
      return RentChargeStatus.paid;
    }
    if (allocatedPaise > 0) {
      return RentChargeStatus.partial;
    }
    final cmp = todayIso.compareTo(dueDateIso);
    if (cmp < 0) return RentChargeStatus.upcoming;
    if (cmp == 0) return RentChargeStatus.due;
    return RentChargeStatus.overdue;
  }

  /// Allocates all valid non-void payments for a single lease FIFO across charges
  /// sorted by `monthKey ASC`. Returns deterministic allocation lines, updated charge
  /// statuses, and remaining unallocated advance balance.
  static ({
    List<RentAllocationRecord> allocations,
    Map<String, int> paidByChargeId,
    Map<String, RentChargeStatus> statusByChargeId,
    int advancePaise,
  }) allocateFifo({
    required List<RentChargeRecord> charges,
    required List<RentPaymentRecord> payments,
    required String todayIso,
    required String hlc,
  }) {
    final activeCharges = charges.where((c) => !c.isDeleted).toList()
      ..sort((a, b) => a.monthKey.compareTo(b.monthKey));
    final validPayments = payments.where((p) => !p.isDeleted && !p.isVoid).toList()
      ..sort((a, b) {
        final d = a.dateIso.compareTo(b.dateIso);
        return d != 0 ? d : a.id.compareTo(b.id);
      });

    final paidByCharge = <String, int>{for (final c in activeCharges) c.id: 0};
    final allocations = <RentAllocationRecord>[];
    var totalPaymentPaise = 0;
    var totalAllocatedPaise = 0;

    for (final payment in validPayments) {
      totalPaymentPaise += payment.amountPaise;
      var remainingPayment = payment.amountPaise;

      for (final charge in activeCharges) {
        if (remainingPayment <= 0) break;
        final alreadyPaid = paidByCharge[charge.id] ?? 0;
        final needed = charge.amountPaise - alreadyPaid;
        if (needed <= 0) continue;

        final take = math.min(remainingPayment, needed);
        paidByCharge[charge.id] = alreadyPaid + take;
        remainingPayment -= take;
        totalAllocatedPaise += take;

        allocations.add(
          RentAllocationRecord(
            id: '${payment.id}::${charge.id}',
            paymentId: payment.id,
            chargeId: charge.id,
            allocatedPaise: take,
            updatedAtHlc: hlc,
          ),
        );
      }
    }

    final statusByCharge = <String, RentChargeStatus>{};
    for (final charge in activeCharges) {
      statusByCharge[charge.id] = deriveChargeStatus(
        amountPaise: charge.amountPaise,
        allocatedPaise: paidByCharge[charge.id] ?? 0,
        dueDateIso: charge.dueDateIso,
        todayIso: todayIso,
      );
    }

    return (
      allocations: allocations,
      paidByChargeId: paidByCharge,
      statusByChargeId: statusByCharge,
      advancePaise: math.max(0, totalPaymentPaise - totalAllocatedPaise),
    );
  }

  /// Computes refundable security deposit liability: collected - deduction - refund.
  static int computeDepositHeldPaise(Iterable<DepositEntryRecord> entries) {
    var held = 0;
    for (final e in entries) {
      if (e.isDeleted) continue;
      switch (e.entryType) {
        case DepositEntryType.collected:
          held += e.amountPaise;
        case DepositEntryType.deduction:
        case DepositEntryType.refund:
          held -= e.amountPaise;
      }
    }
    return held;
  }

  /// Builds a prefilled `https://wa.me/...` reminder URI for [tenant].
  static Uri buildWhatsAppReminderUri({
    required TenantRecord tenant,
    required String unitLabel,
    required String monthKey,
    required int pendingPaise,
    String defaultCountryCode = '91',
  }) {
    var digits = tenant.phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) {
      digits = '$defaultCountryCode$digits';
    }
    final amountText = IndianMoneyFormatter.formatPaise(pendingPaise);
    final message =
        'Hello ${tenant.name}, gentle reminder: rent for $unitLabel ($monthKey) pending is $amountText. Thank you.';
    return Uri.https('wa.me', '/$digits', {'text': message});
  }
}
