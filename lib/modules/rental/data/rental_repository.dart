import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/auth/role.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/hlc.dart';
import '../contracts/rental_finance_gateway.dart';
import '../domain/rental_engine.dart';
import '../domain/rental_models.dart';

class RentalRepository {
  RentalRepository({
    required AppDatabase db,
    required HlcClock clock,
    required RentalFinanceGateway financeGateway,
    Uuid? uuid,
  }) : _db = db,
       _clock = clock,
       _financeGateway = financeGateway,
       _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final HlcClock _clock;
  final RentalFinanceGateway _financeGateway;
  final Uuid _uuid;

  String nextId() => _uuid.v4();
  String nextHlc() => _clock.tick().encode();

  Future<List<PropertyRecord>> getProperties() async {
    final rows = await _db.select(_db.properties).get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => PropertyRecord(
            id: r.id,
            name: r.name,
            address: r.address,
            notes: r.notes,
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<PropertyRecord> saveProperty({
    required FamilyMember actor,
    String? id,
    required String name,
    String address = '',
    String notes = '',
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageRentalConfig);
    final propId = id ?? nextId();
    final hlc = nextHlc();
    await _db.into(_db.properties).insertOnConflictUpdate(
          PropertiesCompanion.insert(
            id: propId,
            name: name.trim(),
            address: Value(address.trim()),
            notes: Value(notes.trim()),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
        );
    return PropertyRecord(
      id: propId,
      name: name.trim(),
      address: address.trim(),
      notes: notes.trim(),
      updatedAtHlc: hlc,
    );
  }

  Future<List<UnitRecord>> getUnits() async {
    final rows = await _db.select(_db.units).get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => UnitRecord(
            id: r.id,
            propertyId: r.propertyId,
            label: r.label,
            notes: r.notes,
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<UnitRecord> saveUnit({
    required FamilyMember actor,
    String? id,
    required String propertyId,
    required String label,
    String notes = '',
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageRentalConfig);
    final unitId = id ?? nextId();
    final hlc = nextHlc();
    await _db.into(_db.units).insertOnConflictUpdate(
          UnitsCompanion.insert(
            id: unitId,
            propertyId: propertyId,
            label: label.trim(),
            notes: Value(notes.trim()),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
        );
    return UnitRecord(
      id: unitId,
      propertyId: propertyId,
      label: label.trim(),
      notes: notes.trim(),
      updatedAtHlc: hlc,
    );
  }

  Future<List<TenantRecord>> getTenants() async {
    final rows = await _db.select(_db.tenants).get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => TenantRecord(
            id: r.id,
            name: r.name,
            phone: r.phone,
            notes: r.notes,
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<TenantRecord> saveTenant({
    required FamilyMember actor,
    String? id,
    required String name,
    String phone = '',
    String notes = '',
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageRentalConfig);
    final tenantId = id ?? nextId();
    final hlc = nextHlc();
    await _db.into(_db.tenants).insertOnConflictUpdate(
          TenantsCompanion.insert(
            id: tenantId,
            name: name.trim(),
            phone: Value(phone.trim()),
            notes: Value(notes.trim()),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
        );
    return TenantRecord(
      id: tenantId,
      name: name.trim(),
      phone: phone.trim(),
      notes: notes.trim(),
      updatedAtHlc: hlc,
    );
  }

  Future<List<LeaseRecord>> getLeases() async {
    final rows = await _db.select(_db.leases).get();
    return rows
        .where((r) => !r.isDeleted)
        .map(
          (r) => LeaseRecord(
            id: r.id,
            unitId: r.unitId,
            tenantId: r.tenantId,
            rentPaise: r.rentPaise,
            dueDay: r.dueDay,
            startDateIso: r.startDateIso,
            endDateIso: r.endDateIso,
            depositAgreedPaise: r.depositAgreedPaise,
            status: LeaseStatus.fromStorage(r.status),
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<LeaseRecord> saveLease({
    required FamilyMember actor,
    String? id,
    required String unitId,
    required String tenantId,
    required int rentPaise,
    int dueDay = 5,
    required String startDateIso,
    String? endDateIso,
    int depositAgreedPaise = 0,
    LeaseStatus status = LeaseStatus.active,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageRentalConfig);
    final leaseId = id ?? nextId();
    final hlc = nextHlc();
    await _db.into(_db.leases).insertOnConflictUpdate(
          LeasesCompanion.insert(
            id: leaseId,
            unitId: unitId,
            tenantId: tenantId,
            rentPaise: rentPaise,
            dueDay: Value(dueDay),
            startDateIso: startDateIso,
            endDateIso: Value(endDateIso),
            depositAgreedPaise: Value(depositAgreedPaise),
            status: Value(status.storageValue),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
        );
    return LeaseRecord(
      id: leaseId,
      unitId: unitId,
      tenantId: tenantId,
      rentPaise: rentPaise,
      dueDay: dueDay,
      startDateIso: startDateIso,
      endDateIso: endDateIso,
      depositAgreedPaise: depositAgreedPaise,
      status: status,
      updatedAtHlc: hlc,
    );
  }

  Future<List<RentChargeRecord>> getCharges({String? leaseId}) async {
    final rows = await (_db.select(_db.rentCharges)
          ..orderBy([(t) => OrderingTerm.asc(t.monthKey)]))
        .get();
    return rows
        .where((r) => !r.isDeleted && (leaseId == null || r.leaseId == leaseId))
        .map(
          (r) => RentChargeRecord(
            id: r.id,
            leaseId: r.leaseId,
            monthKey: r.monthKey,
            dueDateIso: r.dueDateIso,
            amountPaise: r.amountPaise,
            status: RentChargeStatus.fromStorage(r.status),
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<List<RentPaymentRecord>> getPayments({String? leaseId}) async {
    final rows = await (_db.select(_db.rentPayments)
          ..orderBy([(t) => OrderingTerm.desc(t.dateIso)]))
        .get();
    return rows
        .where((r) => !r.isDeleted && (leaseId == null || r.leaseId == leaseId))
        .map(
          (r) => RentPaymentRecord(
            id: r.id,
            leaseId: r.leaseId,
            tenantId: r.tenantId,
            amountPaise: r.amountPaise,
            dateIso: r.dateIso,
            accountId: r.accountId,
            paymentMethod: r.paymentMethod,
            note: r.note,
            linkedFinanceTxnId: r.linkedFinanceTxnId,
            isVoid: r.isVoid,
            isDeleted: r.isDeleted,
            createdByMemberId: r.createdByMemberId,
            updatedByMemberId: r.updatedByMemberId,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<List<DepositEntryRecord>> getDepositEntries({String? leaseId}) async {
    final rows = await (_db.select(_db.depositEntries)
          ..orderBy([(t) => OrderingTerm.asc(t.dateIso)]))
        .get();
    return rows
        .where((r) => !r.isDeleted && (leaseId == null || r.leaseId == leaseId))
        .map(
          (r) => DepositEntryRecord(
            id: r.id,
            leaseId: r.leaseId,
            entryType: DepositEntryType.fromStorage(r.entryType),
            amountPaise: r.amountPaise,
            dateIso: r.dateIso,
            accountId: r.accountId,
            linkedFinanceTxnId: r.linkedFinanceTxnId,
            note: r.note,
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  /// Generates missing monthly charges for all active leases for [monthKey] (`YYYY-MM`),
  /// then re-runs FIFO allocation so any existing advance credit applies immediately.
  Future<int> generateChargesForMonth({
    required String monthKey,
    required String todayIso,
  }) async {
    final leases = await getLeases();
    final existing = await getCharges();
    final existingIds = existing.map((c) => c.id).toSet();
    final hlc = nextHlc();
    var created = 0;

    for (final lease in leases) {
      final charge = RentalEngine.buildMonthlyChargeIfMissing(
        lease: lease,
        monthKey: monthKey,
        existingChargeIds: existingIds,
        todayIso: todayIso,
        hlc: hlc,
      );
      if (charge == null) continue;
      await _db.into(_db.rentCharges).insertOnConflictUpdate(
            RentChargesCompanion.insert(
              id: charge.id,
              leaseId: charge.leaseId,
              monthKey: charge.monthKey,
              dueDateIso: charge.dueDateIso,
              amountPaise: charge.amountPaise,
              status: charge.status.storageValue,
              isDeleted: const Value(false),
              updatedAtHlc: charge.updatedAtHlc,
            ),
          );
      existingIds.add(charge.id);
      created += 1;
      await _reallocateLease(leaseId: lease.id, todayIso: todayIso);
    }
    return created;
  }

  /// Records a rent payment, creates its 1-to-1 linked Finance transaction via
  /// [RentalFinanceGateway], and allocates FIFO across unpaid charges.
  Future<RentPaymentRecord> recordRentPayment({
    required FamilyMember actor,
    required String leaseId,
    required int amountPaise,
    required String dateIso,
    required String accountId,
    String paymentMethod = 'upi',
    String note = '',
    required String todayIso,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.recordRentPayment);
    if (amountPaise <= 0) {
      throw ArgumentError('Rent payment amount must be greater than zero.');
    }
    final lease = (await getLeases()).firstWhere((l) => l.id == leaseId);
    final tenant = (await getTenants()).firstWhere((t) => t.id == lease.tenantId);

    final paymentId = nextId();
    final hlc = nextHlc();
    final linkedTxnId = await _financeGateway.createRentalIncomeTransaction(
      actor: actor,
      accountId: accountId,
      amountPaise: amountPaise,
      dateIso: dateIso,
      payee: 'Rent: ${tenant.name}',
      paymentMethodStorage: paymentMethod,
      note: note.isNotEmpty ? note : 'Monthly rent',
      linkedPaymentId: paymentId,
    );

    final payment = RentPaymentRecord(
      id: paymentId,
      leaseId: leaseId,
      tenantId: tenant.id,
      amountPaise: amountPaise,
      dateIso: dateIso,
      accountId: accountId,
      paymentMethod: paymentMethod,
      note: note,
      linkedFinanceTxnId: linkedTxnId,
      createdByMemberId: actor.id,
      updatedByMemberId: actor.id,
      updatedAtHlc: hlc,
    );

    await _db.into(_db.rentPayments).insert(
          RentPaymentsCompanion.insert(
            id: payment.id,
            leaseId: payment.leaseId,
            tenantId: payment.tenantId,
            amountPaise: payment.amountPaise,
            dateIso: payment.dateIso,
            accountId: payment.accountId,
            paymentMethod: Value(payment.paymentMethod),
            note: Value(payment.note),
            linkedFinanceTxnId: Value(payment.linkedFinanceTxnId),
            isVoid: const Value(false),
            isDeleted: const Value(false),
            createdByMemberId: payment.createdByMemberId,
            updatedByMemberId: payment.updatedByMemberId,
            updatedAtHlc: payment.updatedAtHlc,
          ),
        );

    await _reallocateLease(leaseId: leaseId, todayIso: todayIso);
    return payment;
  }

  /// Edits an existing rent payment and updates its linked Finance transaction atomically.
  Future<void> updateRentPayment({
    required FamilyMember actor,
    required String paymentId,
    required int amountPaise,
    required String dateIso,
    required String accountId,
    required String paymentMethod,
    required String note,
    required String todayIso,
  }) async {
    final existing = await (_db.select(_db.rentPayments)
          ..where((t) => t.id.equals(paymentId)))
        .getSingleOrNull();
    if (existing == null) return;

    RoleGuard.requireAllowed(
      actor: actor,
      action: DomainAction.editTransaction,
      entryCreatorMemberId: existing.createdByMemberId,
    );
    final tenant = (await getTenants()).firstWhere((t) => t.id == existing.tenantId);
    final hlc = nextHlc();

    await (_db.update(_db.rentPayments)..where((t) => t.id.equals(paymentId))).write(
      RentPaymentsCompanion(
        amountPaise: Value(amountPaise),
        dateIso: Value(dateIso),
        accountId: Value(accountId),
        paymentMethod: Value(paymentMethod),
        note: Value(note),
        updatedByMemberId: Value(actor.id),
        updatedAtHlc: Value(hlc),
      ),
    );

    if (existing.linkedFinanceTxnId != null) {
      await _financeGateway.updateLinkedRentalTransaction(
        actor: actor,
        linkedFinanceTxnId: existing.linkedFinanceTxnId!,
        accountId: accountId,
        amountPaise: amountPaise,
        dateIso: dateIso,
        payee: 'Rent: ${tenant.name}',
        paymentMethodStorage: paymentMethod,
        note: note.isNotEmpty ? note : 'Monthly rent',
        isVoid: existing.isVoid,
      );
    }

    await _reallocateLease(leaseId: existing.leaseId, todayIso: todayIso);
  }

  /// Voids a rent payment and its linked Finance transaction, then recomputes FIFO allocations.
  Future<void> voidRentPayment({
    required FamilyMember actor,
    required String paymentId,
    required String todayIso,
  }) async {
    final existing = await (_db.select(_db.rentPayments)
          ..where((t) => t.id.equals(paymentId)))
        .getSingleOrNull();
    if (existing == null) return;

    RoleGuard.requireAllowed(
      actor: actor,
      action: DomainAction.editTransaction,
      entryCreatorMemberId: existing.createdByMemberId,
    );

    await (_db.update(_db.rentPayments)..where((t) => t.id.equals(paymentId))).write(
      RentPaymentsCompanion(
        isVoid: const Value(true),
        updatedByMemberId: Value(actor.id),
        updatedAtHlc: Value(nextHlc()),
      ),
    );

    if (existing.linkedFinanceTxnId != null) {
      await _financeGateway.voidLinkedRentalTransaction(
        actor: actor,
        linkedFinanceTxnId: existing.linkedFinanceTxnId!,
      );
    }

    await _reallocateLease(leaseId: existing.leaseId, todayIso: todayIso);
  }

  /// Called when a linked Finance transaction is edited or voided from Finance Ledger.
  Future<void> syncFromLinkedFinanceTransaction({
    required String financeTxnId,
    required int amountPaise,
    required String dateIso,
    required String accountId,
    required String paymentMethod,
    required String note,
    required bool isVoid,
    required bool isDeleted,
    required String todayIso,
  }) async {
    final existing = await (_db.select(_db.rentPayments)
          ..where((t) => t.linkedFinanceTxnId.equals(financeTxnId)))
        .getSingleOrNull();
    if (existing == null) return;

    await (_db.update(_db.rentPayments)..where((t) => t.id.equals(existing.id))).write(
      RentPaymentsCompanion(
        amountPaise: Value(amountPaise),
        dateIso: Value(dateIso),
        accountId: Value(accountId),
        paymentMethod: Value(paymentMethod),
        note: Value(note),
        isVoid: Value(isVoid),
        isDeleted: Value(isDeleted),
        updatedAtHlc: Value(nextHlc()),
      ),
    );

    await _reallocateLease(leaseId: existing.leaseId, todayIso: todayIso);
  }

  /// Records a security deposit entry (`collected`, `deduction`, `refund`).
  /// Security deposit is a liability, not income; `deduction` records Finance
  /// `Deposit Recovery` income per confirmed rule.
  Future<DepositEntryRecord> recordDepositEntry({
    required FamilyMember actor,
    required String leaseId,
    required DepositEntryType entryType,
    required int amountPaise,
    required String dateIso,
    String? accountId,
    String note = '',
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageRentalConfig);
    if (amountPaise <= 0) {
      throw ArgumentError('Deposit amount must be greater than zero.');
    }

    final lease = (await getLeases()).firstWhere((l) => l.id == leaseId);
    final tenant = (await getTenants()).firstWhere((t) => t.id == lease.tenantId);

    String? linkedTxnId;
    if (entryType == DepositEntryType.deduction && accountId != null) {
      linkedTxnId = await _financeGateway.createRentalIncomeTransaction(
        actor: actor,
        accountId: accountId,
        amountPaise: amountPaise,
        dateIso: dateIso,
        payee: 'Deposit Recovery: ${tenant.name}',
        paymentMethodStorage: 'other',
        note: note.isNotEmpty ? note : 'Security deposit deduction',
        linkedPaymentId: 'dep_$leaseId',
        isDepositRecovery: true,
      );
    }

    final entry = DepositEntryRecord(
      id: nextId(),
      leaseId: leaseId,
      entryType: entryType,
      amountPaise: amountPaise,
      dateIso: dateIso,
      accountId: accountId,
      linkedFinanceTxnId: linkedTxnId,
      note: note,
      updatedAtHlc: nextHlc(),
    );

    await _db.into(_db.depositEntries).insert(
          DepositEntriesCompanion.insert(
            id: entry.id,
            leaseId: entry.leaseId,
            entryType: entry.entryType.storageValue,
            amountPaise: entry.amountPaise,
            dateIso: entry.dateIso,
            accountId: Value(entry.accountId),
            linkedFinanceTxnId: Value(entry.linkedFinanceTxnId),
            note: Value(entry.note),
            isDeleted: const Value(false),
            updatedAtHlc: entry.updatedAtHlc,
          ),
        );
    return entry;
  }

  Future<void> _reallocateLease({required String leaseId, required String todayIso}) async {
    final charges = await getCharges(leaseId: leaseId);
    final payments = await getPayments(leaseId: leaseId);
    final hlc = nextHlc();

    final res = RentalEngine.allocateFifo(
      charges: charges,
      payments: payments,
      todayIso: todayIso,
      hlc: hlc,
    );

    await _db.transaction(() async {
      final chargeIds = charges.map((c) => c.id).toSet();
      if (chargeIds.isNotEmpty) {
        await (_db.delete(_db.rentAllocations)
              ..where((t) => t.chargeId.isIn(chargeIds)))
            .go();
      }
      for (final alloc in res.allocations) {
        await _db.into(_db.rentAllocations).insertOnConflictUpdate(
              RentAllocationsCompanion.insert(
                id: alloc.id,
                paymentId: alloc.paymentId,
                chargeId: alloc.chargeId,
                allocatedPaise: alloc.allocatedPaise,
                isDeleted: const Value(false),
                updatedAtHlc: alloc.updatedAtHlc,
              ),
            );
      }
      for (final entry in res.statusByChargeId.entries) {
        await (_db.update(_db.rentCharges)..where((t) => t.id.equals(entry.key))).write(
          RentChargesCompanion(
            status: Value(entry.value.storageValue),
            updatedAtHlc: Value(hlc),
          ),
        );
      }
    });
  }

  Future<List<LeaseSummaryView>> getLeaseSummaries({required String todayIso}) async {
    final props = {for (final p in await getProperties()) p.id: p};
    final units = {for (final u in await getUnits()) u.id: u};
    final tenants = {for (final t in await getTenants()) t.id: t};
    final leases = await getLeases();
    final allCharges = await getCharges();
    final allPayments = await getPayments();
    final allDeposits = await getDepositEntries();

    final summaries = <LeaseSummaryView>[];
    for (final lease in leases) {
      final unit = units[lease.unitId];
      final prop = unit == null ? null : props[unit.propertyId];
      final tenant = tenants[lease.tenantId];
      final charges = allCharges.where((c) => c.leaseId == lease.id).toList();
      final payments = allPayments.where((p) => p.leaseId == lease.id).toList();
      final deposits = allDeposits.where((d) => d.leaseId == lease.id).toList();

      final alloc = RentalEngine.allocateFifo(
        charges: charges,
        payments: payments,
        todayIso: todayIso,
        hlc: nextHlc(),
      );

      var pending = 0;
      for (final c in charges) {
        final paid = alloc.paidByChargeId[c.id] ?? 0;
        if (c.amountPaise > paid) pending += (c.amountPaise - paid);
      }

      summaries.add(
        LeaseSummaryView(
          lease: lease,
          property: prop,
          unit: unit,
          tenant: tenant,
          charges: charges,
          paidByChargeId: alloc.paidByChargeId,
          totalPendingPaise: pending,
          advancePaise: alloc.advancePaise,
          depositHeldPaise: RentalEngine.computeDepositHeldPaise(deposits),
        ),
      );
    }
    return summaries;
  }
}
