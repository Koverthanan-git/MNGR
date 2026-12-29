import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/auth/role.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/hlc.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/sync/sync_models.dart';
import '../domain/balance_engine.dart';
import '../domain/models.dart';
import '../domain/statement_parser.dart';
import '../domain/transaction_validator.dart';

typedef LinkedTxnChangedCallback = Future<void> Function(TransactionRecord txn);

class FinanceRepository {
  FinanceRepository({
    required AppDatabase db,
    required HlcClock clock,
    SyncEngine? syncEngine,
    LinkedTxnChangedCallback? onLinkedTxnChanged,
    Uuid? uuid,
  }) : _db = db,
       _clock = clock,
       _syncEngine = syncEngine ?? SyncEngine(db: db, clock: clock),
       _onLinkedTxnChanged = onLinkedTxnChanged,
       _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final HlcClock _clock;
  final SyncEngine _syncEngine;
  LinkedTxnChangedCallback? _onLinkedTxnChanged;
  final Uuid _uuid;

  void setLinkedTxnChangedCallback(LinkedTxnChangedCallback? cb) {
    _onLinkedTxnChanged = cb;
  }

  SyncEngine get syncEngine => _syncEngine;

  String nextId() => _uuid.v4();
  String nextHlc() => _clock.tick().encode();

  Future<List<FamilyMember>> getFamilyMembers({bool includeDeleted = false}) async {
    final rows = await _db.select(_db.familyMembers).get();
    return rows
        .where((r) => includeDeleted || !r.isDeleted)
        .map(
          (r) => FamilyMember(
            id: r.id,
            name: r.name,
            role: FamilyRole.fromStorage(r.role),
            isActive: r.isActive,
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<FamilyMember> getActiveMember() async {
    final setting = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals('active_member_id')))
        .getSingleOrNull();
    final members = await getFamilyMembers();
    if (setting != null) {
      for (final m in members) {
        if (m.id == setting.value) return m;
      }
    }
    if (members.isNotEmpty) return members.first;
    throw StateError('No active family member configured in database.');
  }

  Future<void> setActiveMember(String memberId) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(key: 'active_member_id', value: memberId),
        );
  }

  Future<FamilyMember> saveFamilyMember({
    required FamilyMember actor,
    String? id,
    required String name,
    required FamilyRole role,
    bool isActive = true,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageMembers);
    final memberId = id ?? nextId();
    final hlc = nextHlc();
    await _db.into(_db.familyMembers).insertOnConflictUpdate(
          FamilyMembersCompanion.insert(
            id: memberId,
            name: name.trim(),
            role: role.storageValue,
            isActive: Value(isActive),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
        );
    await _syncEngine.recordRowChange(
      tableName: SyncTables.familyMembers,
      rowId: memberId,
      senderMemberId: actor.id,
      hlcOverride: hlc,
      fields: {
        'name': name.trim(),
        'role': role.storageValue,
        'isActive': isActive,
        'isDeleted': false,
        'updatedAtHlc': hlc,
      },
    );
    return FamilyMember(
      id: memberId,
      name: name.trim(),
      role: role,
      isActive: isActive,
      updatedAtHlc: hlc,
    );
  }

  Future<String?> getSetting(String key) async {
    final row = await (_db.select(_db.appSettings)..where((t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> setSetting(String key, String value) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(key: key, value: value),
        );
  }

  Future<({String? accountId, String? categoryId})> getRememberedDefaults(
    TransactionType type,
  ) async {
    final acc = await getSetting('last_account_${type.storageValue}');
    final cat = await getSetting('last_category_${type.storageValue}');
    return (accountId: acc, categoryId: cat);
  }

  Future<List<AccountRecord>> getAccounts({
    bool includeDeleted = false,
    bool includeArchived = false,
  }) async {
    final rows = await _db.select(_db.accounts).get();
    return rows
        .where((r) => (includeDeleted || !r.isDeleted) && (includeArchived || !r.isArchived))
        .map(_mapAccount)
        .toList(growable: false);
  }

  Future<AccountRecord> saveAccount({
    required FamilyMember actor,
    String? id,
    required String name,
    required AccountType type,
    required int openingBalancePaise,
    bool isOffBudget = false,
    bool isArchived = false,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageAccount);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const LedgerValidationException('Account name cannot be empty.');
    }

    final existing = id == null
        ? null
        : await (_db.select(_db.accounts)..where((t) => t.id.equals(id))).getSingleOrNull();
    final accountId = id ?? nextId();
    final hlc = nextHlc();

    final createdBy = existing?.createdByMemberId ?? actor.id;
    await _db.into(_db.accounts).insertOnConflictUpdate(
          AccountsCompanion.insert(
            id: accountId,
            name: trimmed,
            type: type.storageValue,
            openingBalancePaise: openingBalancePaise,
            isOffBudget: Value(isOffBudget),
            isArchived: Value(isArchived),
            isDeleted: const Value(false),
            createdByMemberId: createdBy,
            updatedByMemberId: actor.id,
            updatedAtHlc: hlc,
          ),
        );
    await _syncEngine.recordRowChange(
      tableName: SyncTables.accounts,
      rowId: accountId,
      senderMemberId: actor.id,
      hlcOverride: hlc,
      fields: {
        'name': trimmed,
        'type': type.storageValue,
        'openingBalancePaise': openingBalancePaise,
        'isOffBudget': isOffBudget,
        'isArchived': isArchived,
        'isDeleted': false,
        'createdByMemberId': createdBy,
        'updatedByMemberId': actor.id,
        'updatedAtHlc': hlc,
      },
    );
    return AccountRecord(
      id: accountId,
      name: trimmed,
      type: type,
      openingBalancePaise: openingBalancePaise,
      isOffBudget: isOffBudget,
      isArchived: isArchived,
      createdByMemberId: existing?.createdByMemberId ?? actor.id,
      updatedByMemberId: actor.id,
      updatedAtHlc: hlc,
    );
  }

  Future<List<CategoryRecord>> getCategories({bool includeSystem = true}) async {
    final rows = await (_db.select(_db.categories)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder), (t) => OrderingTerm.asc(t.name)]))
        .get();
    return rows
        .where((r) => !r.isDeleted && (includeSystem || !r.isSystem))
        .map(
          (r) => CategoryRecord(
            id: r.id,
            name: r.name,
            kind: CategoryKind.fromStorage(r.kind),
            isSystem: r.isSystem,
            carryNegativeDefault: r.carryNegativeDefault,
            sortOrder: r.sortOrder,
            isDeleted: r.isDeleted,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<List<TransactionRecord>> getTransactions({bool includeDeleted = false}) async {
    final txnRows = await (_db.select(_db.transactions)
          ..orderBy([
            (t) => OrderingTerm.desc(t.dateIso),
            (t) => OrderingTerm.desc(t.updatedAtHlc),
          ]))
        .get();
    final splitRows = await _db.select(_db.transactionSplits).get();
    final splitsByTxn = <String, List<SplitLine>>{};
    for (final s in splitRows) {
      splitsByTxn.putIfAbsent(s.transactionId, () => []).add(
            SplitLine(
              id: s.id,
              transactionId: s.transactionId,
              categoryId: s.categoryId,
              amountPaise: s.amountPaise,
              note: s.note,
              isDeleted: s.isDeleted,
              updatedAtHlc: s.updatedAtHlc,
            ),
          );
    }

    return txnRows
        .where((r) => includeDeleted || !r.isDeleted)
        .map(
          (r) => TransactionRecord(
            id: r.id,
            type: TransactionType.fromStorage(r.type),
            accountId: r.accountId,
            toAccountId: r.toAccountId,
            categoryId: r.categoryId,
            amountPaise: r.amountPaise,
            dateIso: r.dateIso,
            payee: r.payee,
            paymentMethod: PaymentMethod.fromStorage(r.paymentMethod),
            note: r.note,
            status: TransactionStatus.fromStorage(r.status),
            toStatus: r.toStatus == null ? null : TransactionStatus.fromStorage(r.toStatus!),
            isReconcileAdjustment: r.isReconcileAdjustment,
            linkedModule: r.linkedModule,
            linkedEntityId: r.linkedEntityId,
            splits: splitsByTxn[r.id] ?? const [],
            isDeleted: r.isDeleted,
            createdByMemberId: r.createdByMemberId,
            updatedByMemberId: r.updatedByMemberId,
            updatedAtHlc: r.updatedAtHlc,
          ),
        )
        .toList(growable: false);
  }

  Future<TransactionRecord> saveTransaction({
    required FamilyMember actor,
    String? id,
    required TransactionType type,
    required String accountId,
    String? toAccountId,
    String? categoryId,
    required int amountPaise,
    required String dateIso,
    String payee = '',
    PaymentMethod paymentMethod = PaymentMethod.cash,
    String note = '',
    TransactionStatus status = TransactionStatus.none,
    TransactionStatus? toStatus,
    bool isReconcileAdjustment = false,
    String? linkedModule,
    String? linkedEntityId,
    List<({String categoryId, int amountPaise, String note})> splits = const [],
  }) async {
    final existing = id == null
        ? null
        : await (_db.select(_db.transactions)..where((t) => t.id.equals(id))).getSingleOrNull();

    if (existing == null) {
      RoleGuard.requireAllowed(actor: actor, action: DomainAction.createTransaction);
    } else {
      RoleGuard.requireAllowed(
        actor: actor,
        action: DomainAction.editTransaction,
        entryCreatorMemberId: existing.createdByMemberId,
      );
    }

    final txnId = id ?? nextId();
    final hlc = nextHlc();
    final splitModels = splits
        .map(
          (s) => SplitLine(
            id: nextId(),
            transactionId: txnId,
            categoryId: s.categoryId,
            amountPaise: s.amountPaise,
            note: s.note,
            updatedAtHlc: hlc,
          ),
        )
        .toList(growable: false);

    final candidate = TransactionRecord(
      id: txnId,
      type: type,
      accountId: accountId,
      toAccountId: toAccountId,
      categoryId: splitModels.isEmpty ? categoryId : null,
      amountPaise: amountPaise,
      dateIso: dateIso,
      payee: payee.trim(),
      paymentMethod: paymentMethod,
      note: note.trim(),
      status: status,
      toStatus: type == TransactionType.transfer ? (toStatus ?? status) : null,
      isReconcileAdjustment: isReconcileAdjustment,
      linkedModule: linkedModule,
      linkedEntityId: linkedEntityId,
      splits: splitModels,
      createdByMemberId: existing?.createdByMemberId ?? actor.id,
      updatedByMemberId: actor.id,
      updatedAtHlc: hlc,
    );

    final accountsById = {for (final a in await getAccounts(includeArchived: true)) a.id: a};
    final categoriesById = {for (final c in await getCategories()) c.id: c};
    TransactionValidator.validate(
      candidate,
      accountsById: accountsById,
      categoriesById: categoriesById,
    );

    await _db.transaction(() async {
      await _db.into(_db.transactions).insertOnConflictUpdate(
            TransactionsCompanion.insert(
              id: candidate.id,
              type: candidate.type.storageValue,
              accountId: candidate.accountId,
              toAccountId: Value(candidate.toAccountId),
              categoryId: Value(candidate.categoryId),
              amountPaise: candidate.amountPaise,
              dateIso: candidate.dateIso,
              payee: Value(candidate.payee),
              paymentMethod: Value(candidate.paymentMethod.storageValue),
              note: Value(candidate.note),
              status: Value(candidate.status.storageValue),
              toStatus: Value(candidate.toStatus?.storageValue),
              isReconcileAdjustment: Value(candidate.isReconcileAdjustment),
              linkedModule: Value(candidate.linkedModule),
              linkedEntityId: Value(candidate.linkedEntityId),
              isDeleted: const Value(false),
              createdByMemberId: candidate.createdByMemberId,
              updatedByMemberId: candidate.updatedByMemberId,
              updatedAtHlc: candidate.updatedAtHlc,
            ),
          );

      // Soft-delete previous splits on edit so sync history preserves deletions,
      // then insert the new split lines.
      final oldSplits = await (_db.select(_db.transactionSplits)
            ..where((t) => t.transactionId.equals(txnId) & t.isDeleted.equals(false)))
          .get();
      await (_db.update(_db.transactionSplits)..where((t) => t.transactionId.equals(txnId)))
          .write(
        TransactionSplitsCompanion(
          isDeleted: const Value(true),
          updatedAtHlc: Value(hlc),
        ),
      );
      for (final old in oldSplits) {
        await _syncEngine.recordRowChange(
          tableName: SyncTables.transactionSplits,
          rowId: old.id,
          senderMemberId: actor.id,
          hlcOverride: hlc,
          changeGroupId: txnId,
          fields: {
            'transactionId': old.transactionId,
            'categoryId': old.categoryId,
            'amountPaise': old.amountPaise,
            'note': old.note,
            'isDeleted': true,
            'updatedAtHlc': hlc,
          },
        );
      }
      for (final split in splitModels) {
        await _db.into(_db.transactionSplits).insert(
              TransactionSplitsCompanion.insert(
                id: split.id,
                transactionId: split.transactionId,
                categoryId: split.categoryId,
                amountPaise: split.amountPaise,
                note: Value(split.note),
                isDeleted: const Value(false),
                updatedAtHlc: split.updatedAtHlc,
              ),
            );
        await _syncEngine.recordRowChange(
          tableName: SyncTables.transactionSplits,
          rowId: split.id,
          senderMemberId: actor.id,
          hlcOverride: hlc,
          changeGroupId: txnId,
          fields: {
            'transactionId': split.transactionId,
            'categoryId': split.categoryId,
            'amountPaise': split.amountPaise,
            'note': split.note,
            'isDeleted': false,
            'updatedAtHlc': split.updatedAtHlc,
          },
        );
      }

      await _syncEngine.recordRowChange(
        tableName: SyncTables.transactions,
        rowId: candidate.id,
        senderMemberId: actor.id,
        hlcOverride: hlc,
        changeGroupId: txnId,
        fields: {
          'type': candidate.type.storageValue,
          'accountId': candidate.accountId,
          'toAccountId': candidate.toAccountId,
          'categoryId': candidate.categoryId,
          'amountPaise': candidate.amountPaise,
          'dateIso': candidate.dateIso,
          'payee': candidate.payee,
          'paymentMethod': candidate.paymentMethod.storageValue,
          'note': candidate.note,
          'status': candidate.status.storageValue,
          'toStatus': candidate.toStatus?.storageValue,
          'isReconcileAdjustment': candidate.isReconcileAdjustment,
          'linkedModule': candidate.linkedModule,
          'linkedEntityId': candidate.linkedEntityId,
          'isDeleted': false,
          'createdByMemberId': candidate.createdByMemberId,
          'updatedByMemberId': candidate.updatedByMemberId,
          'updatedAtHlc': candidate.updatedAtHlc,
        },
      );

      if (!isReconcileAdjustment) {
        await setSetting('last_account_${type.storageValue}', accountId);
        if (candidate.categoryId != null) {
          await setSetting('last_category_${type.storageValue}', candidate.categoryId!);
        }
      }
    });

    if (candidate.linkedModule == 'rental' && _onLinkedTxnChanged != null) {
      await _onLinkedTxnChanged!(candidate);
    }

    return candidate;
  }

  Future<TransactionRecord> duplicateTransaction({
    required FamilyMember actor,
    required TransactionRecord source,
    required String newDateIso,
  }) {
    final activeSplits = source.splits.where((s) => !s.isDeleted).toList();
    return saveTransaction(
      actor: actor,
      type: source.type,
      accountId: source.accountId,
      toAccountId: source.toAccountId,
      categoryId: activeSplits.isEmpty ? source.categoryId : null,
      amountPaise: source.amountPaise,
      dateIso: newDateIso,
      payee: source.payee,
      paymentMethod: source.paymentMethod,
      note: source.note,
      status: TransactionStatus.none,
      splits: activeSplits
          .map((s) => (categoryId: s.categoryId, amountPaise: s.amountPaise, note: s.note))
          .toList(growable: false),
    );
  }

  Future<void> softDeleteTransaction({
    required FamilyMember actor,
    required String transactionId,
  }) async {
    final existing = await (_db.select(_db.transactions)
          ..where((t) => t.id.equals(transactionId)))
        .getSingleOrNull();
    if (existing == null) return;

    RoleGuard.requireAllowed(
      actor: actor,
      action: DomainAction.deleteTransaction,
      entryCreatorMemberId: existing.createdByMemberId,
    );
    final hlc = nextHlc();
    await (_db.update(_db.transactions)..where((t) => t.id.equals(transactionId))).write(
      TransactionsCompanion(
        isDeleted: const Value(true),
        updatedByMemberId: Value(actor.id),
        updatedAtHlc: Value(hlc),
      ),
    );
    await _syncEngine.recordRowChange(
      tableName: SyncTables.transactions,
      rowId: transactionId,
      senderMemberId: actor.id,
      hlcOverride: hlc,
      changeGroupId: transactionId,
      fields: {
        'isDeleted': true,
        'updatedByMemberId': actor.id,
        'updatedAtHlc': hlc,
      },
    );
  }

  Future<void> restoreTransaction({
    required FamilyMember actor,
    required String transactionId,
  }) async {
    final existing = await (_db.select(_db.transactions)
          ..where((t) => t.id.equals(transactionId)))
        .getSingleOrNull();
    if (existing == null) return;

    RoleGuard.requireAllowed(
      actor: actor,
      action: DomainAction.restoreTransaction,
      entryCreatorMemberId: existing.createdByMemberId,
    );
    final hlc = nextHlc();
    await (_db.update(_db.transactions)..where((t) => t.id.equals(transactionId))).write(
      TransactionsCompanion(
        isDeleted: const Value(false),
        updatedByMemberId: Value(actor.id),
        updatedAtHlc: Value(hlc),
      ),
    );
    await _syncEngine.recordRowChange(
      tableName: SyncTables.transactions,
      rowId: transactionId,
      senderMemberId: actor.id,
      hlcOverride: hlc,
      changeGroupId: transactionId,
      fields: {
        'isDeleted': false,
        'updatedByMemberId': actor.id,
        'updatedAtHlc': hlc,
      },
    );
  }

  Future<void> setTransactionStatus({
    required FamilyMember actor,
    required String transactionId,
    required TransactionStatus status,
    bool destinationSide = false,
  }) async {
    final existing = await (_db.select(_db.transactions)
          ..where((t) => t.id.equals(transactionId)))
        .getSingleOrNull();
    if (existing == null) return;

    RoleGuard.requireAllowed(
      actor: actor,
      action: DomainAction.editTransaction,
      entryCreatorMemberId: existing.createdByMemberId,
    );
    final hlc = nextHlc();
    final isTransfer = existing.type == TransactionType.transfer.storageValue;
    if (isTransfer && status == TransactionStatus.voided) {
      // Voiding a transfer voids both sides atomically.
      await (_db.update(_db.transactions)..where((t) => t.id.equals(transactionId))).write(
        TransactionsCompanion(
          status: Value(TransactionStatus.voided.storageValue),
          toStatus: Value(TransactionStatus.voided.storageValue),
          updatedByMemberId: Value(actor.id),
          updatedAtHlc: Value(hlc),
        ),
      );
      await _syncEngine.recordRowChange(
        tableName: SyncTables.transactions,
        rowId: transactionId,
        senderMemberId: actor.id,
        hlcOverride: hlc,
        changeGroupId: transactionId,
        fields: {
          'status': TransactionStatus.voided.storageValue,
          'toStatus': TransactionStatus.voided.storageValue,
          'updatedByMemberId': actor.id,
          'updatedAtHlc': hlc,
        },
      );
      return;
    }

    await (_db.update(_db.transactions)..where((t) => t.id.equals(transactionId))).write(
      TransactionsCompanion(
        status: destinationSide ? const Value.absent() : Value(status.storageValue),
        toStatus: destinationSide ? Value(status.storageValue) : const Value.absent(),
        updatedByMemberId: Value(actor.id),
        updatedAtHlc: Value(hlc),
      ),
    );
    await _syncEngine.recordRowChange(
      tableName: SyncTables.transactions,
      rowId: transactionId,
      senderMemberId: actor.id,
      hlcOverride: hlc,
      changeGroupId: transactionId,
      fields: {
        if (destinationSide) 'toStatus': status.storageValue else 'status': status.storageValue,
        'updatedByMemberId': actor.id,
        'updatedAtHlc': hlc,
      },
    );
    if (existing.linkedModule == 'rental' && _onLinkedTxnChanged != null) {
      final updated = (await getTransactions(includeDeleted: true))
          .where((t) => t.id == transactionId)
          .firstOrNull;
      if (updated != null) await _onLinkedTxnChanged!(updated);
    }
  }

  /// Compares cleared+reconciled balance against [statementBalancePaise].
  /// Posts a visible adjustment entry if requested and marks cleared entries as reconciled.
  Future<TransactionRecord?> reconcileAccount({
    required FamilyMember actor,
    required String accountId,
    required int statementBalancePaise,
    required String dateIso,
    required bool createAdjustmentIfNeeded,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.reconcileAccount);

    final accounts = await getAccounts(includeArchived: true);
    final account = accounts.firstWhere((a) => a.id == accountId);
    final txns = await getTransactions();

    final clearedBalance = BalanceEngine.computeAccountBalancePaise(
      account,
      txns,
      clearedOnly: true,
    );
    final diff = statementBalancePaise - clearedBalance;
    if (diff != 0 && !createAdjustmentIfNeeded) {
      throw LedgerValidationException(
        'Statement differs from cleared balance by $diff paise.',
      );
    }

    TransactionRecord? adjustment;
    final hlc = nextHlc();

    await _db.transaction(() async {
      if (diff != 0 && createAdjustmentIfNeeded) {
        adjustment = TransactionValidator.buildReconciliationAdjustment(
          newTxnId: nextId(),
          account: account,
          statementBalancePaise: statementBalancePaise,
          clearedBalancePaise: clearedBalance,
          dateIso: dateIso,
          actorMemberId: actor.id,
          hlc: hlc,
        );
        if (adjustment != null) {
              await _db.into(_db.transactions).insert(
                    TransactionsCompanion.insert(
                      id: adjustment!.id,
                      type: adjustment!.type.storageValue,
                      accountId: adjustment!.accountId,
                      categoryId: Value(adjustment!.categoryId),
                      amountPaise: adjustment!.amountPaise,
                      dateIso: adjustment!.dateIso,
                      payee: Value(adjustment!.payee),
                      paymentMethod: Value(adjustment!.paymentMethod.storageValue),
                      note: Value(adjustment!.note),
                      status: Value(TransactionStatus.reconciled.storageValue),
                      isReconcileAdjustment: const Value(true),
                      isDeleted: const Value(false),
                      createdByMemberId: actor.id,
                      updatedByMemberId: actor.id,
                      updatedAtHlc: hlc,
                    ),
                  );
              await _syncEngine.recordRowChange(
                tableName: SyncTables.transactions,
                rowId: adjustment!.id,
                senderMemberId: actor.id,
                hlcOverride: hlc,
                changeGroupId: adjustment!.id,
                fields: {
                  'type': adjustment!.type.storageValue,
                  'accountId': adjustment!.accountId,
                  'toAccountId': null,
                  'categoryId': adjustment!.categoryId,
                  'amountPaise': adjustment!.amountPaise,
                  'dateIso': adjustment!.dateIso,
                  'payee': adjustment!.payee,
                  'paymentMethod': adjustment!.paymentMethod.storageValue,
                  'note': adjustment!.note,
                  'status': TransactionStatus.reconciled.storageValue,
                  'toStatus': null,
                  'isReconcileAdjustment': true,
                  'linkedModule': null,
                  'linkedEntityId': null,
                  'isDeleted': false,
                  'createdByMemberId': actor.id,
                  'updatedByMemberId': actor.id,
                  'updatedAtHlc': hlc,
                },
              );
        }
      }

      // Promote all cleared items touching this account to reconciled.
      final srcCleared = await (_db.select(_db.transactions)
            ..where(
              (t) =>
                  t.accountId.equals(accountId) &
                  t.status.equals(TransactionStatus.cleared.storageValue) &
                  t.isDeleted.equals(false),
            ))
          .get();
      await (_db.update(_db.transactions)
            ..where(
              (t) =>
                  t.accountId.equals(accountId) &
                  t.status.equals(TransactionStatus.cleared.storageValue) &
                  t.isDeleted.equals(false),
            ))
          .write(
        TransactionsCompanion(
          status: Value(TransactionStatus.reconciled.storageValue),
          updatedByMemberId: Value(actor.id),
          updatedAtHlc: Value(hlc),
        ),
      );
      for (final row in srcCleared) {
        await _syncEngine.recordRowChange(
          tableName: SyncTables.transactions,
          rowId: row.id,
          senderMemberId: actor.id,
          hlcOverride: hlc,
          changeGroupId: row.id,
          fields: {
            'status': TransactionStatus.reconciled.storageValue,
            'updatedByMemberId': actor.id,
            'updatedAtHlc': hlc,
          },
        );
      }

      final dstCleared = await (_db.select(_db.transactions)
            ..where(
              (t) =>
                  t.toAccountId.equals(accountId) &
                  t.toStatus.equals(TransactionStatus.cleared.storageValue) &
                  t.isDeleted.equals(false),
            ))
          .get();
      await (_db.update(_db.transactions)
            ..where(
              (t) =>
                  t.toAccountId.equals(accountId) &
                  t.toStatus.equals(TransactionStatus.cleared.storageValue) &
                  t.isDeleted.equals(false),
            ))
          .write(
        TransactionsCompanion(
          toStatus: Value(TransactionStatus.reconciled.storageValue),
          updatedByMemberId: Value(actor.id),
          updatedAtHlc: Value(hlc),
        ),
      );
      for (final row in dstCleared) {
        await _syncEngine.recordRowChange(
          tableName: SyncTables.transactions,
          rowId: row.id,
          senderMemberId: actor.id,
          hlcOverride: hlc,
          changeGroupId: row.id,
          fields: {
            'toStatus': TransactionStatus.reconciled.storageValue,
            'updatedByMemberId': actor.id,
            'updatedAtHlc': hlc,
          },
        );
      }
    });

    return adjustment;
  }

  Future<List<QuickPresetRecord>> getPresets() async {
    final rows = await (_db.select(_db.quickPresets)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder), (t) => OrderingTerm.asc(t.label)]))
        .get();
    return rows.where((r) => !r.isDeleted).map((r) {
      final decoded = (jsonDecode(r.linesJson) as List<dynamic>)
          .map((e) => PresetSplitLine.fromJson(e as Map<String, dynamic>))
          .toList(growable: false);
      return QuickPresetRecord(
        id: r.id,
        label: r.label,
        accountId: r.accountId,
        paymentMethod: PaymentMethod.fromStorage(r.paymentMethod),
        lines: decoded,
        sortOrder: r.sortOrder,
        isDeleted: r.isDeleted,
        updatedAtHlc: r.updatedAtHlc,
      );
    }).toList(growable: false);
  }

  Future<QuickPresetRecord> savePreset({
    required FamilyMember actor,
    String? id,
    required String label,
    String? accountId,
    PaymentMethod paymentMethod = PaymentMethod.cash,
    required List<PresetSplitLine> lines,
    int sortOrder = 10,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.managePresets);
    if (label.trim().isEmpty || lines.isEmpty) {
      throw const LedgerValidationException('Preset needs a label and at least one line.');
    }
    final presetId = id ?? nextId();
    final hlc = nextHlc();
    final linesJson = jsonEncode(lines.map((l) => l.toJson()).toList());
    await _db.into(_db.quickPresets).insertOnConflictUpdate(
          QuickPresetsCompanion.insert(
            id: presetId,
            label: label.trim(),
            accountId: Value(accountId),
            paymentMethod: Value(paymentMethod.storageValue),
            linesJson: linesJson,
            sortOrder: Value(sortOrder),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
        );
    await _syncEngine.recordRowChange(
      tableName: SyncTables.quickPresets,
      rowId: presetId,
      senderMemberId: actor.id,
      hlcOverride: hlc,
      fields: {
        'label': label.trim(),
        'accountId': accountId,
        'paymentMethod': paymentMethod.storageValue,
        'linesJson': linesJson,
        'sortOrder': sortOrder,
        'isDeleted': false,
        'updatedAtHlc': hlc,
      },
    );
    return QuickPresetRecord(
      id: presetId,
      label: label.trim(),
      accountId: accountId,
      paymentMethod: paymentMethod,
      lines: lines,
      sortOrder: sortOrder,
      updatedAtHlc: hlc,
    );
  }

  Future<void> deletePreset({
    required FamilyMember actor,
    required String presetId,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.managePresets);
    final hlc = nextHlc();
    await (_db.update(_db.quickPresets)..where((t) => t.id.equals(presetId))).write(
      QuickPresetsCompanion(
        isDeleted: const Value(true),
        updatedAtHlc: Value(hlc),
      ),
    );
    await _syncEngine.recordRowChange(
      tableName: SyncTables.quickPresets,
      rowId: presetId,
      senderMemberId: actor.id,
      hlcOverride: hlc,
      fields: {
        'isDeleted': true,
        'updatedAtHlc': hlc,
      },
    );
  }

  /// Executes a one-tap preset. Multi-line presets (such as "Tea + Snack")
  /// are saved as a split transaction so each category reports separately.
  Future<TransactionRecord> executeQuickPreset({
    required FamilyMember actor,
    required QuickPresetRecord preset,
    required String fallbackAccountId,
    required String dateIso,
  }) {
    final targetAccount = preset.accountId ?? fallbackAccountId;
    if (preset.lines.length == 1) {
      final line = preset.lines.first;
      return saveTransaction(
        actor: actor,
        type: TransactionType.expense,
        accountId: targetAccount,
        categoryId: line.categoryId,
        amountPaise: line.amountPaise,
        dateIso: dateIso,
        payee: preset.label,
        paymentMethod: preset.paymentMethod,
        note: line.note,
      );
    }
    return saveTransaction(
      actor: actor,
      type: TransactionType.expense,
      accountId: targetAccount,
      amountPaise: preset.totalPaise,
      dateIso: dateIso,
      payee: preset.label,
      paymentMethod: preset.paymentMethod,
      note: preset.label,
      splits: preset.lines
          .map((l) => (categoryId: l.categoryId, amountPaise: l.amountPaise, note: l.note))
          .toList(growable: false),
    );
  }

  /// Imports reviewed historical statement rows atomically.
  /// When [preserveCurrentBalances] is true, each affected account's opening balance
  /// is shifted by the inverse of the imported net delta so current derived balances
  /// remain completely unchanged while past transactions appear in the ledger.
  Future<({int importedCount, Map<String, int> openingAdjustmentsPaise})> importTransactions({
    required FamilyMember actor,
    required List<StatementDraftRow> rows,
    required bool preserveCurrentBalances,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.createTransaction);

    final selected = rows.where((r) => r.include).toList(growable: false);
    if (selected.isEmpty) {
      return (importedCount: 0, openingAdjustmentsPaise: const <String, int>{});
    }

    final accounts = await getAccounts(includeArchived: true);
    final accountsById = {for (final a in accounts) a.id: a};
    final categoriesById = {for (final c in await getCategories()) c.id: c};
    final hlc = nextHlc();

    // Validate all selected rows BEFORE writing anything.
    final builtTxns = <TransactionRecord>[];
    final netImpactByAccount = <String, int>{};

    for (final row in selected) {
      final txnId = nextId();
      final candidate = TransactionRecord(
        id: txnId,
        type: row.type,
        accountId: row.accountId,
        toAccountId: row.type == TransactionType.transfer ? row.toAccountId : null,
        categoryId: row.type == TransactionType.transfer ? null : row.categoryId,
        amountPaise: row.amountPaise,
        dateIso: row.dateIso.trim(),
        payee: row.payee.trim(),
        paymentMethod: row.paymentMethod,
        note: row.note.trim(),
        status: row.status,
        toStatus: row.type == TransactionType.transfer ? row.status : null,
        linkedModule: 'import',
        createdByMemberId: actor.id,
        updatedByMemberId: actor.id,
        updatedAtHlc: hlc,
      );

      TransactionValidator.validate(
        candidate,
        accountsById: accountsById,
        categoriesById: categoriesById,
      );
      builtTxns.add(candidate);

      if (candidate.status != TransactionStatus.voided) {
        switch (candidate.type) {
          case TransactionType.expense:
            netImpactByAccount[candidate.accountId] =
                (netImpactByAccount[candidate.accountId] ?? 0) - candidate.amountPaise;
          case TransactionType.income:
            netImpactByAccount[candidate.accountId] =
                (netImpactByAccount[candidate.accountId] ?? 0) + candidate.amountPaise;
          case TransactionType.transfer:
            netImpactByAccount[candidate.accountId] =
                (netImpactByAccount[candidate.accountId] ?? 0) - candidate.amountPaise;
            if (candidate.toAccountId != null) {
              netImpactByAccount[candidate.toAccountId!] =
                  (netImpactByAccount[candidate.toAccountId!] ?? 0) + candidate.amountPaise;
            }
        }
      }
    }

    final openingAdjustments = <String, int>{};
    await _db.transaction(() async {
      for (final txn in builtTxns) {
        await _db.into(_db.transactions).insert(
              TransactionsCompanion.insert(
                id: txn.id,
                type: txn.type.storageValue,
                accountId: txn.accountId,
                toAccountId: Value(txn.toAccountId),
                categoryId: Value(txn.categoryId),
                amountPaise: txn.amountPaise,
                dateIso: txn.dateIso,
                payee: Value(txn.payee),
                paymentMethod: Value(txn.paymentMethod.storageValue),
                note: Value(txn.note),
                status: Value(txn.status.storageValue),
                toStatus: Value(txn.toStatus?.storageValue),
                linkedModule: Value(txn.linkedModule),
                isDeleted: const Value(false),
                createdByMemberId: txn.createdByMemberId,
                updatedByMemberId: txn.updatedByMemberId,
                updatedAtHlc: txn.updatedAtHlc,
              ),
            );
        await _syncEngine.recordRowChange(
          tableName: SyncTables.transactions,
          rowId: txn.id,
          senderMemberId: actor.id,
          hlcOverride: hlc,
          changeGroupId: txn.id,
          fields: {
            'type': txn.type.storageValue,
            'accountId': txn.accountId,
            'toAccountId': txn.toAccountId,
            'categoryId': txn.categoryId,
            'amountPaise': txn.amountPaise,
            'dateIso': txn.dateIso,
            'payee': txn.payee,
            'paymentMethod': txn.paymentMethod.storageValue,
            'note': txn.note,
            'status': txn.status.storageValue,
            'toStatus': txn.toStatus?.storageValue,
            'isReconcileAdjustment': false,
            'linkedModule': txn.linkedModule,
            'linkedEntityId': null,
            'isDeleted': false,
            'createdByMemberId': txn.createdByMemberId,
            'updatedByMemberId': txn.updatedByMemberId,
            'updatedAtHlc': txn.updatedAtHlc,
          },
        );
      }

      if (preserveCurrentBalances) {
        for (final entry in netImpactByAccount.entries) {
          final acc = accountsById[entry.key];
          if (acc == null || entry.value == 0) continue;
          final adj = -entry.value;
          openingAdjustments[acc.id] = adj;
          final newOpening = acc.openingBalancePaise + adj;
          await (_db.update(_db.accounts)..where((t) => t.id.equals(acc.id))).write(
            AccountsCompanion(
              openingBalancePaise: Value(newOpening),
              updatedByMemberId: Value(actor.id),
              updatedAtHlc: Value(hlc),
            ),
          );
          await _syncEngine.recordRowChange(
            tableName: SyncTables.accounts,
            rowId: acc.id,
            senderMemberId: actor.id,
            hlcOverride: hlc,
            fields: {
              'openingBalancePaise': newOpening,
              'updatedByMemberId': actor.id,
              'updatedAtHlc': hlc,
            },
          );
        }
      }
    });

    return (importedCount: builtTxns.length, openingAdjustmentsPaise: openingAdjustments);
  }

  Future<NetWorthSummary> computeNetWorth() async {
    final accounts = await getAccounts(includeArchived: true);
    final txns = await getTransactions();
    return BalanceEngine.computeNetWorth(accounts, txns);
  }

  AccountRecord _mapAccount(AccountRow r) => AccountRecord(
        id: r.id,
        name: r.name,
        type: AccountType.fromStorage(r.type),
        openingBalancePaise: r.openingBalancePaise,
        isOffBudget: r.isOffBudget,
        isArchived: r.isArchived,
        isDeleted: r.isDeleted,
        createdByMemberId: r.createdByMemberId,
        updatedByMemberId: r.updatedByMemberId,
        updatedAtHlc: r.updatedAtHlc,
      );
}
