import 'package:drift/drift.dart';

@DataClassName('AccountRow')
class Accounts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()(); // bank | cash | upi_wallet | credit_card | loan
  IntColumn get openingBalancePaise => integer()();
  BoolColumn get isOffBudget => boolean().withDefault(const Constant(false))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdByMemberId => text()();
  TextColumn get updatedByMemberId => text()();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CategoryRow')
class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get kind => text()(); // expense | income
  BoolColumn get isSystem => boolean().withDefault(const Constant(false))();
  BoolColumn get carryNegativeDefault => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TransactionRow')
class Transactions extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()(); // expense | income | transfer
  TextColumn get accountId => text()();
  TextColumn get toAccountId => text().nullable()();
  TextColumn get categoryId => text().nullable()();
  IntColumn get amountPaise => integer()();
  TextColumn get dateIso => text()();
  TextColumn get payee => text().withDefault(const Constant(''))();
  TextColumn get paymentMethod => text().withDefault(const Constant('cash'))();
  TextColumn get note => text().withDefault(const Constant(''))();
  TextColumn get status => text().withDefault(const Constant('none'))();
  TextColumn get toStatus => text().nullable()();
  BoolColumn get isReconcileAdjustment => boolean().withDefault(const Constant(false))();
  TextColumn get linkedModule => text().nullable()();
  TextColumn get linkedEntityId => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdByMemberId => text()();
  TextColumn get updatedByMemberId => text()();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TransactionSplitRow')
class TransactionSplits extends Table {
  TextColumn get id => text()();
  TextColumn get transactionId => text()();
  TextColumn get categoryId => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('QuickPresetRow')
class QuickPresets extends Table {
  TextColumn get id => text()();
  TextColumn get label => text()();
  TextColumn get accountId => text().nullable()();
  TextColumn get paymentMethod => text().withDefault(const Constant('cash'))();
  TextColumn get linesJson => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}
