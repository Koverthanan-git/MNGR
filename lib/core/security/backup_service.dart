import 'package:drift/drift.dart';

import '../auth/role.dart';
import '../database/app_database.dart';
import 'backup_crypto.dart';

/// Exports and restores complete encrypted `.hbbackup` database snapshots.
class BackupService {
  BackupService({
    required AppDatabase db,
    BackupCrypto? crypto,
  }) : _db = db,
       _crypto = crypto ?? BackupCrypto();

  final AppDatabase _db;
  final BackupCrypto _crypto;

  Future<String> createEncryptedBackup({
    required FamilyMember actor,
    required String passphrase,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageBackups);

    final members = await _db.select(_db.familyMembers).get();
    final settings = await _db.select(_db.appSettings).get();
    final accounts = await _db.select(_db.accounts).get();
    final categories = await _db.select(_db.categories).get();
    final transactions = await _db.select(_db.transactions).get();
    final splits = await _db.select(_db.transactionSplits).get();
    final presets = await _db.select(_db.quickPresets).get();

    final payload = <String, dynamic>{
      'schemaVersion': _db.schemaVersion,
      'exportedAtIso': DateTime.now().toUtc().toIso8601String(),
      'familyMembers': members
          .map(
            (m) => {
              'id': m.id,
              'name': m.name,
              'role': m.role,
              'isActive': m.isActive,
              'isDeleted': m.isDeleted,
              'updatedAtHlc': m.updatedAtHlc,
            },
          )
          .toList(),
      'appSettings': settings.map((s) => {'key': s.key, 'value': s.value}).toList(),
      'accounts': accounts
          .map(
            (a) => {
              'id': a.id,
              'name': a.name,
              'type': a.type,
              'openingBalancePaise': a.openingBalancePaise,
              'isOffBudget': a.isOffBudget,
              'isArchived': a.isArchived,
              'isDeleted': a.isDeleted,
              'createdByMemberId': a.createdByMemberId,
              'updatedByMemberId': a.updatedByMemberId,
              'updatedAtHlc': a.updatedAtHlc,
            },
          )
          .toList(),
      'categories': categories
          .map(
            (c) => {
              'id': c.id,
              'name': c.name,
              'kind': c.kind,
              'isSystem': c.isSystem,
              'carryNegativeDefault': c.carryNegativeDefault,
              'sortOrder': c.sortOrder,
              'isDeleted': c.isDeleted,
              'updatedAtHlc': c.updatedAtHlc,
            },
          )
          .toList(),
      'transactions': transactions
          .map(
            (t) => {
              'id': t.id,
              'type': t.type,
              'accountId': t.accountId,
              'toAccountId': t.toAccountId,
              'categoryId': t.categoryId,
              'amountPaise': t.amountPaise,
              'dateIso': t.dateIso,
              'payee': t.payee,
              'paymentMethod': t.paymentMethod,
              'note': t.note,
              'status': t.status,
              'toStatus': t.toStatus,
              'isReconcileAdjustment': t.isReconcileAdjustment,
              'linkedModule': t.linkedModule,
              'linkedEntityId': t.linkedEntityId,
              'isDeleted': t.isDeleted,
              'createdByMemberId': t.createdByMemberId,
              'updatedByMemberId': t.updatedByMemberId,
              'updatedAtHlc': t.updatedAtHlc,
            },
          )
          .toList(),
      'transactionSplits': splits
          .map(
            (s) => {
              'id': s.id,
              'transactionId': s.transactionId,
              'categoryId': s.categoryId,
              'amountPaise': s.amountPaise,
              'note': s.note,
              'isDeleted': s.isDeleted,
              'updatedAtHlc': s.updatedAtHlc,
            },
          )
          .toList(),
      'quickPresets': presets
          .map(
            (p) => {
              'id': p.id,
              'label': p.label,
              'accountId': p.accountId,
              'paymentMethod': p.paymentMethod,
              'linesJson': p.linesJson,
              'sortOrder': p.sortOrder,
              'isDeleted': p.isDeleted,
              'updatedAtHlc': p.updatedAtHlc,
            },
          )
          .toList(),
    };

    return _crypto.encryptJson(payload, passphrase);
  }

  /// Verifies backup decryption and authentication integrity without altering the database.
  Future<({
    int accounts,
    int transactions,
    int splits,
    int members,
    int presets,
    String exportedAtIso,
  })> verifyBackup({
    required String encryptedEnvelope,
    required String passphrase,
  }) async {
    final payload = await _crypto.decryptJson(encryptedEnvelope, passphrase);
    return (
      accounts: (payload['accounts'] as List<dynamic>? ?? const []).length,
      transactions: (payload['transactions'] as List<dynamic>? ?? const []).length,
      splits: (payload['transactionSplits'] as List<dynamic>? ?? const []).length,
      members: (payload['familyMembers'] as List<dynamic>? ?? const []).length,
      presets: (payload['quickPresets'] as List<dynamic>? ?? const []).length,
      exportedAtIso: (payload['exportedAtIso'] as String?) ?? '',
    );
  }

  Future<void> restoreEncryptedBackup({
    required FamilyMember actor,
    required String encryptedEnvelope,
    required String passphrase,
  }) async {
    RoleGuard.requireAllowed(actor: actor, action: DomainAction.manageBackups);
    final payload = await _crypto.decryptJson(encryptedEnvelope, passphrase);

    await _db.transaction(() async {
      await _db.delete(_db.transactionSplits).go();
      await _db.delete(_db.transactions).go();
      await _db.delete(_db.quickPresets).go();
      await _db.delete(_db.categories).go();
      await _db.delete(_db.accounts).go();
      await _db.delete(_db.appSettings).go();
      await _db.delete(_db.familyMembers).go();

      for (final m in (payload['familyMembers'] as List<dynamic>? ?? [])) {
        final map = m as Map<String, dynamic>;
        await _db.into(_db.familyMembers).insert(
              FamilyMembersCompanion.insert(
                id: map['id'] as String,
                name: map['name'] as String,
                role: map['role'] as String,
                isActive: Value(map['isActive'] as bool? ?? true),
                isDeleted: Value(map['isDeleted'] as bool? ?? false),
                updatedAtHlc: map['updatedAtHlc'] as String,
              ),
            );
      }

      for (final s in (payload['appSettings'] as List<dynamic>? ?? [])) {
        final map = s as Map<String, dynamic>;
        await _db.into(_db.appSettings).insert(
              AppSettingsCompanion.insert(
                key: map['key'] as String,
                value: map['value'] as String,
              ),
            );
      }

      for (final a in (payload['accounts'] as List<dynamic>? ?? [])) {
        final map = a as Map<String, dynamic>;
        await _db.into(_db.accounts).insert(
              AccountsCompanion.insert(
                id: map['id'] as String,
                name: map['name'] as String,
                type: map['type'] as String,
                openingBalancePaise: map['openingBalancePaise'] as int,
                isOffBudget: Value(map['isOffBudget'] as bool? ?? false),
                isArchived: Value(map['isArchived'] as bool? ?? false),
                isDeleted: Value(map['isDeleted'] as bool? ?? false),
                createdByMemberId: map['createdByMemberId'] as String,
                updatedByMemberId: map['updatedByMemberId'] as String,
                updatedAtHlc: map['updatedAtHlc'] as String,
              ),
            );
      }

      for (final c in (payload['categories'] as List<dynamic>? ?? [])) {
        final map = c as Map<String, dynamic>;
        await _db.into(_db.categories).insert(
              CategoriesCompanion.insert(
                id: map['id'] as String,
                name: map['name'] as String,
                kind: map['kind'] as String,
                isSystem: Value(map['isSystem'] as bool? ?? false),
                carryNegativeDefault: Value(map['carryNegativeDefault'] as bool? ?? false),
                sortOrder: Value(map['sortOrder'] as int? ?? 0),
                isDeleted: Value(map['isDeleted'] as bool? ?? false),
                updatedAtHlc: map['updatedAtHlc'] as String,
              ),
            );
      }

      for (final t in (payload['transactions'] as List<dynamic>? ?? [])) {
        final map = t as Map<String, dynamic>;
        await _db.into(_db.transactions).insert(
              TransactionsCompanion.insert(
                id: map['id'] as String,
                type: map['type'] as String,
                accountId: map['accountId'] as String,
                toAccountId: Value(map['toAccountId'] as String?),
                categoryId: Value(map['categoryId'] as String?),
                amountPaise: map['amountPaise'] as int,
                dateIso: map['dateIso'] as String,
                payee: Value(map['payee'] as String? ?? ''),
                paymentMethod: Value(map['paymentMethod'] as String? ?? 'cash'),
                note: Value(map['note'] as String? ?? ''),
                status: Value(map['status'] as String? ?? 'none'),
                toStatus: Value(map['toStatus'] as String?),
                isReconcileAdjustment: Value(map['isReconcileAdjustment'] as bool? ?? false),
                linkedModule: Value(map['linkedModule'] as String?),
                linkedEntityId: Value(map['linkedEntityId'] as String?),
                isDeleted: Value(map['isDeleted'] as bool? ?? false),
                createdByMemberId: map['createdByMemberId'] as String,
                updatedByMemberId: map['updatedByMemberId'] as String,
                updatedAtHlc: map['updatedAtHlc'] as String,
              ),
            );
      }

      for (final s in (payload['transactionSplits'] as List<dynamic>? ?? [])) {
        final map = s as Map<String, dynamic>;
        await _db.into(_db.transactionSplits).insert(
              TransactionSplitsCompanion.insert(
                id: map['id'] as String,
                transactionId: map['transactionId'] as String,
                categoryId: map['categoryId'] as String,
                amountPaise: map['amountPaise'] as int,
                note: Value(map['note'] as String? ?? ''),
                isDeleted: Value(map['isDeleted'] as bool? ?? false),
                updatedAtHlc: map['updatedAtHlc'] as String,
              ),
            );
      }

      for (final p in (payload['quickPresets'] as List<dynamic>? ?? [])) {
        final map = p as Map<String, dynamic>;
        await _db.into(_db.quickPresets).insert(
              QuickPresetsCompanion.insert(
                id: map['id'] as String,
                label: map['label'] as String,
                accountId: Value(map['accountId'] as String?),
                paymentMethod: Value(map['paymentMethod'] as String? ?? 'cash'),
                linesJson: map['linesJson'] as String,
                sortOrder: Value(map['sortOrder'] as int? ?? 0),
                isDeleted: Value(map['isDeleted'] as bool? ?? false),
                updatedAtHlc: map['updatedAtHlc'] as String,
              ),
            );
      }
    });
  }
}
