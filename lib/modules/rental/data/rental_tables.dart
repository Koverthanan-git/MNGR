import 'package:drift/drift.dart';

@DataClassName('PropertyRow')
class Properties extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('UnitRow')
class Units extends Table {
  TextColumn get id => text()();
  TextColumn get propertyId => text()();
  TextColumn get label => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TenantRow')
class Tenants extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LeaseRow')
class Leases extends Table {
  TextColumn get id => text()();
  TextColumn get unitId => text()();
  TextColumn get tenantId => text()();
  IntColumn get rentPaise => integer()();
  IntColumn get dueDay => integer().withDefault(const Constant(5))();
  TextColumn get startDateIso => text()();
  TextColumn get endDateIso => text().nullable()();
  IntColumn get depositAgreedPaise => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RentChargeRow')
class RentCharges extends Table {
  TextColumn get id => text()(); // deterministic: <leaseId>::<yyyy-mm>
  TextColumn get leaseId => text()();
  TextColumn get monthKey => text()();
  TextColumn get dueDateIso => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get status => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RentPaymentRow')
class RentPayments extends Table {
  TextColumn get id => text()();
  TextColumn get leaseId => text()();
  TextColumn get tenantId => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get dateIso => text()();
  TextColumn get accountId => text()();
  TextColumn get paymentMethod => text().withDefault(const Constant('upi'))();
  TextColumn get note => text().withDefault(const Constant(''))();
  TextColumn get linkedFinanceTxnId => text().nullable()();
  BoolColumn get isVoid => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdByMemberId => text()();
  TextColumn get updatedByMemberId => text()();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RentAllocationRow')
class RentAllocations extends Table {
  TextColumn get id => text()(); // <paymentId>::<chargeId>
  TextColumn get paymentId => text()();
  TextColumn get chargeId => text()();
  IntColumn get allocatedPaise => integer()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('DepositEntryRow')
class DepositEntries extends Table {
  TextColumn get id => text()();
  TextColumn get leaseId => text()();
  TextColumn get entryType => text()(); // collected | deduction | refund
  IntColumn get amountPaise => integer()();
  TextColumn get dateIso => text()();
  TextColumn get accountId => text().nullable()();
  TextColumn get linkedFinanceTxnId => text().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}
