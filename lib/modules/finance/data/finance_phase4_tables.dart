import 'package:drift/drift.dart';

@DataClassName('BudgetAllocationRow')
class BudgetAllocations extends Table {
  TextColumn get id => text()(); // <monthKey>::<categoryId>
  TextColumn get monthKey => text()(); // YYYY-MM
  TextColumn get categoryId => text()();
  IntColumn get assignedPaise => integer()();
  BoolColumn get carryNegative => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RecurringScheduleRow')
class RecurringSchedules extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get type => text()(); // expense | income | transfer
  TextColumn get accountId => text()();
  TextColumn get toAccountId => text().nullable()();
  TextColumn get categoryId => text().nullable()();
  IntColumn get amountPaise => integer()();
  TextColumn get frequency => text()(); // once | daily | weekly | monthly | yearly | every_n
  IntColumn get intervalN => integer().withDefault(const Constant(1))();
  IntColumn get anchorDay => integer().withDefault(const Constant(1))();
  TextColumn get startDateIso => text()();
  TextColumn get endDateIso => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RecurringOccurrenceRow')
class RecurringOccurrences extends Table {
  TextColumn get id => text()(); // deterministic: <scheduleId>::<dueDateIso>
  TextColumn get scheduleId => text()();
  TextColumn get dueDateIso => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))(); // pending | paid | skipped
  TextColumn get transactionId => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LoanRow')
class Loans extends Table {
  TextColumn get id => text()();
  TextColumn get direction => text()(); // lent | borrowed
  TextColumn get counterparty => text()();
  IntColumn get principalPaise => integer()();
  IntColumn get interestRateBps => integer().withDefault(const Constant(0))();
  TextColumn get linkedAccountId => text().nullable()();
  TextColumn get startDateIso => text()();
  TextColumn get dueDateIso => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LoanRepaymentRow')
class LoanRepayments extends Table {
  TextColumn get id => text()();
  TextColumn get loanId => text()();
  TextColumn get dateIso => text()();
  IntColumn get principalPaise => integer()();
  IntColumn get interestPaise => integer().withDefault(const Constant(0))();
  TextColumn get accountId => text()();
  TextColumn get principalTxnId => text().nullable()();
  TextColumn get interestTxnId => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SavingsGoalRow')
class SavingsGoals extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get targetPaise => integer()();
  IntColumn get savedPaise => integer().withDefault(const Constant(0))();
  TextColumn get linkedAccountId => text().nullable()();
  TextColumn get targetDateIso => text().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAtHlc => text()();

  @override
  Set<Column> get primaryKey => {id};
}
