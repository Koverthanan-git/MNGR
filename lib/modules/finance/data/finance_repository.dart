import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/auth/role.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/hlc.dart';
import '../domain/balance_engine.dart';
import '../domain/models.dart';
import '../domain/transaction_validator.dart';

class FinanceRepository {
  FinanceRepository({
    required AppDatabase db,
    required HlcClock clock,
    Uuid? uuid,
  }) : _db = db,
       _clock = clock,
       _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final HlcClock _clock;
  final Uuid _uuid;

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

    await _db.into(_db.accounts).insertOnConflictUpdate(
          AccountsCompanion.insert(
            id: accountId,
            name: trimmed,
            type: type.storageValue,
            openingBalancePaise: openingBalancePaise,
            isOffBudget: Value(isOffBudget),
            isArchived: Value(isArchived),
            isDeleted: const Value(false),
            createdByMemberId: existing?.createdByMemberId ?? actor.id,
            updatedByMemberId: actor.id,
            updatedAtHlc: hlc,
          ),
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
      await (_db.update(_db.transactionSplits)..where((t) => t.transactionId.equals(txnId)))
          .write(
        TransactionSplitsCompanion(
          isDeleted: const Value(true),
          updatedAtHlc: Value(hlc),
        ),
      );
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
      }

      if (!isReconcileAdjustment) {
        await setSetting('last_account_${type.storageValue}', accountId);
        if (candidate.categoryId != null) {
          await setSetting('last_category_${type.storageValue}', candidate.categoryId!);
        }
      }
    });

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
        }
      }

      // Promote all cleared items touching this account to reconciled.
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
    await _db.into(_db.quickPresets).insertOnConflictUpdate(
          QuickPresetsCompanion.insert(
            id: presetId,
            label: label.trim(),
            accountId: Value(accountId),
            paymentMethod: Value(paymentMethod.storageValue),
            linesJson: jsonEncode(lines.map((l) => l.toJson()).toList()),
            sortOrder: Value(sortOrder),
            isDeleted: const Value(false),
            updatedAtHlc: hlc,
          ),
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
    await (_db.update(_db.quickPresets)..where((t) => t.id.equals(presetId))).write(
      QuickPresetsCompanion(
        isDeleted: const Value(true),
        updatedAtHlc: Value(nextHlc()),
      ),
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
