import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../auth/role.dart';
import '../database/app_database.dart';
import 'hlc.dart';
import 'sync_crypto_channel.dart';
import 'sync_models.dart';

/// Pure Dart local-first sync engine:
/// - Field-level HLC oplog (`originDeviceId`, `originSeq`, `hlc`, `changeGroupId`)
/// - Commutative, associative, idempotent LWW merge per field
/// - Watermark vector (`originDeviceId -> highestOriginSeq`) for delta sync
/// - Receiving-device role enforcement & 5-min clock skew rejection
/// - Post-merge group validation routing rule breaks into `sync_conflicts`
class SyncEngine {
  SyncEngine({
    required AppDatabase db,
    required HlcClock clock,
    Uuid? uuid,
  }) : _db = db,
       _clock = clock,
       _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final HlcClock _clock;
  final Uuid _uuid;

  String get localDeviceId => _clock.deviceId;
  HlcClock get clock => _clock;

  Future<DeviceIdentityRow> ensureIdentity({
    required String defaultDeviceName,
    required String memberId,
  }) async {
    final existing = await (_db.select(_db.deviceIdentities)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    if (existing != null) return existing;

    final kp = await SyncCryptoChannel.generateIdentityKeyPair();
    final priv = await SyncCryptoChannel.exportPrivateKeySeedB64(kp);
    final pub = await SyncCryptoChannel.exportPublicKeyB64(kp);
    final row = DeviceIdentityRow(
      id: 'local',
      deviceId: localDeviceId,
      deviceName: defaultDeviceName,
      memberId: memberId,
      ed25519PrivateKeyB64: priv,
      ed25519PublicKeyB64: pub,
    );
    await _db.into(_db.deviceIdentities).insertOnConflictUpdate(row);
    return row;
  }

  Future<PairingPayload> createPairingPayload({
    required String deviceName,
    required FamilyMember activeMember,
    required String ip,
    required int port,
  }) async {
    final id = await ensureIdentity(
      defaultDeviceName: deviceName,
      memberId: activeMember.id,
    );
    final rng = Random.secure();
    final secretBytes = List<int>.generate(32, (_) => rng.nextInt(256));
    final sharedSecretB64 = base64Encode(secretBytes);

    return PairingPayload(
      deviceId: id.deviceId,
      deviceName: id.deviceName,
      memberId: activeMember.id,
      memberName: activeMember.name,
      memberRole: activeMember.role.storageValue,
      publicKeyB64: id.ed25519PublicKeyB64,
      sharedSecretB64: sharedSecretB64,
      ip: ip,
      port: port,
    );
  }

  Future<void> savePairedDevice(PairingPayload payload, {bool registerMember = true}) async {
    if (payload.deviceId == localDeviceId) return;
    await _db.into(_db.pairedDevices).insertOnConflictUpdate(
          PairedDevicesCompanion.insert(
            deviceId: payload.deviceId,
            deviceName: payload.deviceName,
            memberId: payload.memberId,
            publicKeyB64: payload.publicKeyB64,
            sharedSecretB64: payload.sharedSecretB64,
            lastIp: Value(payload.ip.isEmpty ? null : payload.ip),
            lastPort: Value(payload.port),
          ),
        );
    if (registerMember) {
      final existingMember = await (_db.select(_db.familyMembers)
            ..where((t) => t.id.equals(payload.memberId)))
          .getSingleOrNull();
      if (existingMember == null) {
        await _db.into(_db.familyMembers).insert(
              FamilyMembersCompanion.insert(
                id: payload.memberId,
                name: payload.memberName,
                role: payload.memberRole,
                updatedAtHlc: _clock.tick().encode(),
              ),
            );
      }
    }
  }

  Future<List<PairedDeviceRecord>> listPairedDevices() async {
    final rows = await _db.select(_db.pairedDevices).get();
    return rows
        .map(
          (r) => PairedDeviceRecord(
            deviceId: r.deviceId,
            deviceName: r.deviceName,
            memberId: r.memberId,
            publicKeyB64: r.publicKeyB64,
            sharedSecretB64: r.sharedSecretB64,
            lastIp: r.lastIp,
            lastPort: r.lastPort,
            lastSyncedAtIso: r.lastSyncedAtIso,
            lastKnownPeerVectorJson: r.lastKnownPeerVectorJson,
          ),
        )
        .toList(growable: false);
  }

  Future<PairedDeviceRecord?> getPairedDevice(String deviceId) async {
    final r = await (_db.select(_db.pairedDevices)
          ..where((t) => t.deviceId.equals(deviceId)))
        .getSingleOrNull();
    if (r == null) return null;
    return PairedDeviceRecord(
      deviceId: r.deviceId,
      deviceName: r.deviceName,
      memberId: r.memberId,
      publicKeyB64: r.publicKeyB64,
      sharedSecretB64: r.sharedSecretB64,
      lastIp: r.lastIp,
      lastPort: r.lastPort,
      lastSyncedAtIso: r.lastSyncedAtIso,
      lastKnownPeerVectorJson: r.lastKnownPeerVectorJson,
    );
  }

  Future<void> removePairedDevice(String deviceId) async {
    await (_db.delete(_db.pairedDevices)..where((t) => t.deviceId.equals(deviceId))).go();
  }

  Future<void> markPeerSynced({
    required String deviceId,
    required Map<String, int> peerHaveVector,
    String? ip,
    int? port,
  }) async {
    final nowIso = DateTime.now().toUtc().toIso8601String();
    await (_db.update(_db.pairedDevices)..where((t) => t.deviceId.equals(deviceId))).write(
      PairedDevicesCompanion(
        lastSyncedAtIso: Value(nowIso),
        lastKnownPeerVectorJson: Value(jsonEncode(peerHaveVector)),
        lastIp: ip == null ? const Value.absent() : Value(ip),
        lastPort: port == null ? const Value.absent() : Value(port),
      ),
    );
  }

  Future<void> recordRowChange({
    required String tableName,
    required String rowId,
    required Map<String, Object?> fields,
    required String senderMemberId,
    String? hlcOverride,
    String? changeGroupId,
  }) async {
    if (!SyncTables.all.contains(tableName)) {
      throw ArgumentError('Unsupported sync table: $tableName');
    }
    if (fields.isEmpty) return;

    final hlc = hlcOverride ?? _clock.tick().encode();
    final groupId = changeGroupId ?? _uuid.v4();

    await _db.transaction(() async {
      final wm = await (_db.select(_db.syncWatermarks)
            ..where((t) => t.originDeviceId.equals(localDeviceId)))
          .getSingleOrNull();
      var seq = wm?.highestOriginSeq ?? 0;

      for (final entry in fields.entries) {
        seq += 1;
        final valJson = jsonEncode(entry.value);
        await _db.into(_db.syncOplog).insert(
              SyncOplogCompanion.insert(
                id: '$localDeviceId::$seq',
                originDeviceId: localDeviceId,
                originSeq: seq,
                hlc: hlc,
                senderMemberId: senderMemberId,
                changeGroupId: groupId,
                tableNameCol: tableName,
                rowId: rowId,
                fieldName: entry.key,
                valueJson: valJson,
              ),
            );
        await _db.into(_db.syncFieldClocks).insertOnConflictUpdate(
              SyncFieldClocksCompanion.insert(
                tableNameCol: tableName,
                rowId: rowId,
                fieldName: entry.key,
                hlc: hlc,
                valueJson: valJson,
              ),
            );
      }

      await _db.into(_db.syncWatermarks).insertOnConflictUpdate(
            SyncWatermarksCompanion.insert(
              originDeviceId: localDeviceId,
              highestOriginSeq: seq,
            ),
          );
    });
  }

  /// Ensures pre-existing rows created before Phase 2 sync was enabled are
  /// represented in `sync_oplog` once so newly paired devices receive them.
  Future<void> bootstrapExistingLocalRows({required String fallbackMemberId}) async {
    final existingOps = await _db.select(_db.syncOplog).get();
    if (existingOps.isNotEmpty) return;

    for (final m in await _db.select(_db.familyMembers).get()) {
      await recordRowChange(
        tableName: SyncTables.familyMembers,
        rowId: m.id,
        senderMemberId: fallbackMemberId,
        hlcOverride: m.updatedAtHlc,
        fields: {
          'name': m.name,
          'role': m.role,
          'isActive': m.isActive,
          'isDeleted': m.isDeleted,
          'updatedAtHlc': m.updatedAtHlc,
        },
      );
    }
    for (final c in await _db.select(_db.categories).get()) {
      await recordRowChange(
        tableName: SyncTables.categories,
        rowId: c.id,
        senderMemberId: fallbackMemberId,
        hlcOverride: c.updatedAtHlc,
        fields: {
          'name': c.name,
          'kind': c.kind,
          'isSystem': c.isSystem,
          'carryNegativeDefault': c.carryNegativeDefault,
          'sortOrder': c.sortOrder,
          'isDeleted': c.isDeleted,
          'updatedAtHlc': c.updatedAtHlc,
        },
      );
    }
    for (final a in await _db.select(_db.accounts).get()) {
      await recordRowChange(
        tableName: SyncTables.accounts,
        rowId: a.id,
        senderMemberId: a.updatedByMemberId,
        hlcOverride: a.updatedAtHlc,
        fields: {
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
      );
    }
    for (final p in await _db.select(_db.quickPresets).get()) {
      await recordRowChange(
        tableName: SyncTables.quickPresets,
        rowId: p.id,
        senderMemberId: fallbackMemberId,
        hlcOverride: p.updatedAtHlc,
        fields: {
          'label': p.label,
          'accountId': p.accountId,
          'paymentMethod': p.paymentMethod,
          'linesJson': p.linesJson,
          'sortOrder': p.sortOrder,
          'isDeleted': p.isDeleted,
          'updatedAtHlc': p.updatedAtHlc,
        },
      );
    }
    for (final t in await _db.select(_db.transactions).get()) {
      final groupId = 'bootstrap_${t.id}';
      await recordRowChange(
        tableName: SyncTables.transactions,
        rowId: t.id,
        senderMemberId: t.updatedByMemberId,
        hlcOverride: t.updatedAtHlc,
        changeGroupId: groupId,
        fields: {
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
      );
    }
    for (final s in await _db.select(_db.transactionSplits).get()) {
      await recordRowChange(
        tableName: SyncTables.transactionSplits,
        rowId: s.id,
        senderMemberId: fallbackMemberId,
        hlcOverride: s.updatedAtHlc,
        changeGroupId: 'bootstrap_${s.transactionId}',
        fields: {
          'transactionId': s.transactionId,
          'categoryId': s.categoryId,
          'amountPaise': s.amountPaise,
          'note': s.note,
          'isDeleted': s.isDeleted,
          'updatedAtHlc': s.updatedAtHlc,
        },
      );
    }
  }

  Future<Map<String, int>> getHaveVector() async {
    final rows = await _db.select(_db.syncWatermarks).get();
    return {for (final r in rows) r.originDeviceId: r.highestOriginSeq};
  }

  Future<List<SyncOp>> getMissingOps(Map<String, int> peerHave) async {
    final rows = await (_db.select(_db.syncOplog)
          ..orderBy([
            (t) => OrderingTerm.asc(t.originDeviceId),
            (t) => OrderingTerm.asc(t.originSeq),
          ]))
        .get();
    return rows
        .where((r) => r.originSeq > (peerHave[r.originDeviceId] ?? 0))
        .map(
          (r) => SyncOp(
            originDeviceId: r.originDeviceId,
            originSeq: r.originSeq,
            hlc: r.hlc,
            senderMemberId: r.senderMemberId,
            changeGroupId: r.changeGroupId,
            tableName: r.tableNameCol,
            rowId: r.rowId,
            fieldName: r.fieldName,
            valueJson: r.valueJson,
          ),
        )
        .toList(growable: false);
  }

  Future<int> getPendingChangesCount() async {
    final peers = await listPairedDevices();
    if (peers.isEmpty) {
      return (await _db.select(_db.syncOplog).get()).length;
    }
    final localHave = await getHaveVector();
    var maxPending = 0;
    for (final peer in peers) {
      final decoded = (jsonDecode(peer.lastKnownPeerVectorJson) as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, (v as num).toInt()));
      var peerPending = 0;
      for (final entry in localHave.entries) {
        final diff = entry.value - (decoded[entry.key] ?? 0);
        if (diff > 0) peerPending += diff;
      }
      if (peerPending > maxPending) maxPending = peerPending;
    }
    return maxPending;
  }

  Future<String?> getLatestSyncIso() async {
    final peers = await listPairedDevices();
    String? latest;
    for (final p in peers) {
      final t = p.lastSyncedAtIso;
      if (t != null && (latest == null || t.compareTo(latest) > 0)) {
        latest = t;
      }
    }
    return latest;
  }

  /// Applies incoming ops deterministically with:
  /// 1. Clock-skew validation (>5 min throws [ClockSkewException])
  /// 2. Idempotent deduplication by `(originDeviceId, originSeq)`
  /// 3. Sender role verification against `family_members`
  /// 4. Per-field HLC last-write-wins merge
  /// 5. Atomic group materialization & post-merge integrity checks
  Future<SyncApplyResult> applyIncomingOps(List<SyncOp> incomingOps) async {
    if (incomingOps.isEmpty) {
      return const SyncApplyResult(
        appliedOps: 0,
        skippedDuplicates: 0,
        rejectedOps: 0,
        conflictsAdded: 0,
      );
    }

    // 1. Validate clock skew for the whole batch before mutating anything.
    for (final op in incomingOps) {
      final ts = HlcTimestamp.parse(op.hlc);
      if ((ts.wallMs - _clock.tick().wallMs).abs() > _clock.maxSkewMs) {
        throw ClockSkewException(
          'Sync rejected: device clock differs by more than ${_clock.maxSkewMs ~/ 60000} minutes. Please fix device time.',
        );
      }
    }

    var applied = 0;
    var skipped = 0;
    var rejected = 0;
    var conflicts = 0;

    final dirtyRows = <String, Set<String>>{};
    final affectedTxnIds = <String>{};

    await _db.transaction(() async {
      // Load existing members for role enforcement.
      final memberRows = await _db.select(_db.familyMembers).get();
      final membersById = {
        for (final m in memberRows)
          m.id: FamilyMember(
            id: m.id,
            name: m.name,
            role: FamilyRole.fromStorage(m.role),
            isActive: m.isActive,
            isDeleted: m.isDeleted,
            updatedAtHlc: m.updatedAtHlc,
          ),
      };

      // Pre-scan incoming creator info so new transaction ops in the same batch
      // know their `createdByMemberId` for Member ownership checks.
      final existingTxns = {
        for (final t in await _db.select(_db.transactions).get()) t.id: t,
      };
      final incomingTxnCreators = <String, String>{};
      for (final op in incomingOps) {
        if (op.tableName == SyncTables.transactions && op.fieldName == 'createdByMemberId') {
          final decoded = jsonDecode(op.valueJson);
          if (decoded is String) incomingTxnCreators[op.rowId] = decoded;
        }
      }

      // Process `family_members` first when sent by an Owner so new roles apply cleanly.
      final sortedOps = [...incomingOps]..sort((a, b) {
          final aFam = a.tableName == SyncTables.familyMembers ? 0 : 1;
          final bFam = b.tableName == SyncTables.familyMembers ? 0 : 1;
          if (aFam != bFam) return aFam.compareTo(bFam);
          final hlcCmp = HlcTimestamp.parse(a.hlc).compareTo(HlcTimestamp.parse(b.hlc));
          if (hlcCmp != 0) return hlcCmp;
          final devCmp = a.originDeviceId.compareTo(b.originDeviceId);
          if (devCmp != 0) return devCmp;
          return a.originSeq.compareTo(b.originSeq);
        });

      for (final op in sortedOps) {
        // 2. Deduplicate by (originDeviceId, originSeq)
        final already = await (_db.select(_db.syncOplog)
              ..where((t) => t.id.equals(op.id)))
            .getSingleOrNull();
        if (already != null) {
          skipped += 1;
          continue;
        }

        // Advance watermark regardless of rejection so we don't re-fetch bad ops forever.
        await _advanceWatermark(op.originDeviceId, op.originSeq);

        // 3. Enforce sender role permissions on receiving device
        final sender = membersById[op.senderMemberId];
        final isAllowed = _isOpAllowedByRole(
          sender: sender,
          op: op,
          existingTxn: existingTxns[op.rowId],
          incomingTxnCreator: incomingTxnCreators[op.rowId],
        );
        if (!isAllowed) {
          rejected += 1;
          conflicts += 1;
          await _addConflict(
            changeGroupId: op.changeGroupId,
            ruleCode: 'role_denied',
            description:
                'Rejected ${op.tableName}.${op.fieldName} from member "${op.senderMemberId}" (role ${sender?.role.storageValue ?? 'unknown'}).',
            payloadJson: jsonEncode(op.toJson()),
          );
          // Record oplog tombstone ID to prevent reprocessing the exact same seq.
          await _db.into(_db.syncOplog).insert(
                SyncOplogCompanion.insert(
                  id: op.id,
                  originDeviceId: op.originDeviceId,
                  originSeq: op.originSeq,
                  hlc: op.hlc,
                  senderMemberId: op.senderMemberId,
                  changeGroupId: op.changeGroupId,
                  tableNameCol: op.tableName,
                  rowId: op.rowId,
                  fieldName: op.fieldName,
                  valueJson: op.valueJson,
                ),
              );
          continue;
        }

        // Record accepted op in oplog
        await _db.into(_db.syncOplog).insert(
              SyncOplogCompanion.insert(
                id: op.id,
                originDeviceId: op.originDeviceId,
                originSeq: op.originSeq,
                hlc: op.hlc,
                senderMemberId: op.senderMemberId,
                changeGroupId: op.changeGroupId,
                tableNameCol: op.tableName,
                rowId: op.rowId,
                fieldName: op.fieldName,
                valueJson: op.valueJson,
              ),
            );
        _clock.receive(HlcTimestamp.parse(op.hlc));

        // 4. Per-field HLC LWW merge
        final existingField = await (_db.select(_db.syncFieldClocks)
              ..where(
                (t) =>
                    t.tableNameCol.equals(op.tableName) &
                    t.rowId.equals(op.rowId) &
                    t.fieldName.equals(op.fieldName),
              ))
            .getSingleOrNull();

        final incomingTs = HlcTimestamp.parse(op.hlc);
        final shouldWin = existingField == null ||
            incomingTs.compareTo(HlcTimestamp.parse(existingField.hlc)) > 0;

        if (shouldWin) {
          await _db.into(_db.syncFieldClocks).insertOnConflictUpdate(
                SyncFieldClocksCompanion.insert(
                  tableNameCol: op.tableName,
                  rowId: op.rowId,
                  fieldName: op.fieldName,
                  hlc: op.hlc,
                  valueJson: op.valueJson,
                ),
              );
          dirtyRows.putIfAbsent(op.tableName, () => <String>{}).add(op.rowId);
          applied += 1;

          // Update cached members map if an Owner just added/updated a member
          if (op.tableName == SyncTables.familyMembers) {
            final rowFields = await _loadFieldValues(SyncTables.familyMembers, op.rowId);
            if (rowFields.containsKey('name') && rowFields.containsKey('role')) {
              membersById[op.rowId] = FamilyMember(
                id: op.rowId,
                name: rowFields['name'] as String,
                role: FamilyRole.fromStorage(rowFields['role'] as String),
                isActive: (rowFields['isActive'] as bool?) ?? true,
                isDeleted: (rowFields['isDeleted'] as bool?) ?? false,
                updatedAtHlc: (rowFields['updatedAtHlc'] as String?) ?? op.hlc,
              );
            }
          }
        }
      }

      // 5. Materialize dirty rows into real SQLite tables (parents before children).
      for (final table in [
        SyncTables.familyMembers,
        SyncTables.categories,
        SyncTables.accounts,
        SyncTables.quickPresets,
        SyncTables.transactions,
        SyncTables.transactionSplits,
      ]) {
        final ids = dirtyRows[table];
        if (ids == null) continue;
        for (final rowId in ids) {
          final fields = await _loadFieldValues(table, rowId);
          await _materializeRow(table, rowId, fields);
          if (table == SyncTables.transactions) {
            affectedTxnIds.add(rowId);
          } else if (table == SyncTables.transactionSplits) {
            final txnId = fields['transactionId'] as String?;
            if (txnId != null) affectedTxnIds.add(txnId);
          }
        }
      }

      // 6. Post-merge rule validation -> Needs Review queue (`sync_conflicts`)
      conflicts += await _validateMergedTransactions(affectedTxnIds);
    });

    return SyncApplyResult(
      appliedOps: applied,
      skippedDuplicates: skipped,
      rejectedOps: rejected,
      conflictsAdded: conflicts,
    );
  }

  bool _isOpAllowedByRole({
    required FamilyMember? sender,
    required SyncOp op,
    required TransactionRow? existingTxn,
    required String? incomingTxnCreator,
  }) {
    if (sender == null || !sender.isActive || sender.isDeleted) return false;
    if (sender.role == FamilyRole.owner) return true;
    if (sender.role == FamilyRole.viewer) return false;

    // Member permissions: may create/edit/delete own transactions & their splits only.
    switch (op.tableName) {
      case SyncTables.transactions:
        final ownerMemberId = existingTxn?.createdByMemberId ?? incomingTxnCreator;
        if (existingTxn == null) {
          return ownerMemberId == null || ownerMemberId == sender.id;
        }
        return existingTxn.createdByMemberId == sender.id;
      case SyncTables.transactionSplits:
        // Validated against parent transaction during post-merge checks.
        return true;
      case SyncTables.familyMembers:
      case SyncTables.accounts:
      case SyncTables.categories:
      case SyncTables.quickPresets:
        return false;
      default:
        return false;
    }
  }

  Future<void> _advanceWatermark(String originDeviceId, int originSeq) async {
    final existing = await (_db.select(_db.syncWatermarks)
          ..where((t) => t.originDeviceId.equals(originDeviceId)))
        .getSingleOrNull();
    if (existing == null || originSeq > existing.highestOriginSeq) {
      await _db.into(_db.syncWatermarks).insertOnConflictUpdate(
            SyncWatermarksCompanion.insert(
              originDeviceId: originDeviceId,
              highestOriginSeq: originSeq,
            ),
          );
    }
  }

  Future<Map<String, dynamic>> _loadFieldValues(String tableName, String rowId) async {
    final rows = await (_db.select(_db.syncFieldClocks)
          ..where((t) => t.tableNameCol.equals(tableName) & t.rowId.equals(rowId)))
        .get();
    return {for (final r in rows) r.fieldName: jsonDecode(r.valueJson)};
  }

  Future<void> _materializeRow(
    String table,
    String rowId,
    Map<String, dynamic> f,
  ) async {
    final hlc = (f['updatedAtHlc'] as String?) ?? _clock.current.encode();
    switch (table) {
      case SyncTables.familyMembers:
        if (!f.containsKey('name') || !f.containsKey('role')) return;
        await _db.into(_db.familyMembers).insertOnConflictUpdate(
              FamilyMembersCompanion.insert(
                id: rowId,
                name: f['name'] as String,
                role: f['role'] as String,
                isActive: Value((f['isActive'] as bool?) ?? true),
                isDeleted: Value((f['isDeleted'] as bool?) ?? false),
                updatedAtHlc: hlc,
              ),
            );
      case SyncTables.categories:
        if (!f.containsKey('name') || !f.containsKey('kind')) return;
        await _db.into(_db.categories).insertOnConflictUpdate(
              CategoriesCompanion.insert(
                id: rowId,
                name: f['name'] as String,
                kind: f['kind'] as String,
                isSystem: Value((f['isSystem'] as bool?) ?? false),
                carryNegativeDefault: Value((f['carryNegativeDefault'] as bool?) ?? false),
                sortOrder: Value((f['sortOrder'] as num?)?.toInt() ?? 0),
                isDeleted: Value((f['isDeleted'] as bool?) ?? false),
                updatedAtHlc: hlc,
              ),
            );
      case SyncTables.accounts:
        if (!f.containsKey('name') || !f.containsKey('type')) return;
        await _db.into(_db.accounts).insertOnConflictUpdate(
              AccountsCompanion.insert(
                id: rowId,
                name: f['name'] as String,
                type: f['type'] as String,
                openingBalancePaise: (f['openingBalancePaise'] as num?)?.toInt() ?? 0,
                isOffBudget: Value((f['isOffBudget'] as bool?) ?? false),
                isArchived: Value((f['isArchived'] as bool?) ?? false),
                isDeleted: Value((f['isDeleted'] as bool?) ?? false),
                createdByMemberId: (f['createdByMemberId'] as String?) ?? 'member_owner',
                updatedByMemberId: (f['updatedByMemberId'] as String?) ?? 'member_owner',
                updatedAtHlc: hlc,
              ),
            );
      case SyncTables.quickPresets:
        if (!f.containsKey('label') || !f.containsKey('linesJson')) return;
        await _db.into(_db.quickPresets).insertOnConflictUpdate(
              QuickPresetsCompanion.insert(
                id: rowId,
                label: f['label'] as String,
                accountId: Value(f['accountId'] as String?),
                paymentMethod: Value((f['paymentMethod'] as String?) ?? 'cash'),
                linesJson: f['linesJson'] as String,
                sortOrder: Value((f['sortOrder'] as num?)?.toInt() ?? 0),
                isDeleted: Value((f['isDeleted'] as bool?) ?? false),
                updatedAtHlc: hlc,
              ),
            );
      case SyncTables.transactions:
        if (!f.containsKey('type') ||
            !f.containsKey('accountId') ||
            !f.containsKey('amountPaise') ||
            !f.containsKey('dateIso')) {
          return;
        }
        await _db.into(_db.transactions).insertOnConflictUpdate(
              TransactionsCompanion.insert(
                id: rowId,
                type: f['type'] as String,
                accountId: f['accountId'] as String,
                toAccountId: Value(f['toAccountId'] as String?),
                categoryId: Value(f['categoryId'] as String?),
                amountPaise: (f['amountPaise'] as num).toInt(),
                dateIso: f['dateIso'] as String,
                payee: Value((f['payee'] as String?) ?? ''),
                paymentMethod: Value((f['paymentMethod'] as String?) ?? 'cash'),
                note: Value((f['note'] as String?) ?? ''),
                status: Value((f['status'] as String?) ?? 'none'),
                toStatus: Value(f['toStatus'] as String?),
                isReconcileAdjustment: Value((f['isReconcileAdjustment'] as bool?) ?? false),
                linkedModule: Value(f['linkedModule'] as String?),
                linkedEntityId: Value(f['linkedEntityId'] as String?),
                isDeleted: Value((f['isDeleted'] as bool?) ?? false),
                createdByMemberId: (f['createdByMemberId'] as String?) ?? 'member_owner',
                updatedByMemberId: (f['updatedByMemberId'] as String?) ?? 'member_owner',
                updatedAtHlc: hlc,
              ),
            );
      case SyncTables.transactionSplits:
        if (!f.containsKey('transactionId') ||
            !f.containsKey('categoryId') ||
            !f.containsKey('amountPaise')) {
          return;
        }
        await _db.into(_db.transactionSplits).insertOnConflictUpdate(
              TransactionSplitsCompanion.insert(
                id: rowId,
                transactionId: f['transactionId'] as String,
                categoryId: f['categoryId'] as String,
                amountPaise: (f['amountPaise'] as num).toInt(),
                note: Value((f['note'] as String?) ?? ''),
                isDeleted: Value((f['isDeleted'] as bool?) ?? false),
                updatedAtHlc: hlc,
              ),
            );
    }
  }

  Future<int> _validateMergedTransactions(Set<String> txnIds) async {
    if (txnIds.isEmpty) return 0;
    final accountsById = {
      for (final a in await _db.select(_db.accounts).get()) a.id: a,
    };
    var count = 0;

    for (final txnId in txnIds) {
      final txn = await (_db.select(_db.transactions)..where((t) => t.id.equals(txnId)))
          .getSingleOrNull();
      if (txn == null || txn.isDeleted) continue;

      if (!accountsById.containsKey(txn.accountId)) {
        count += 1;
        await _addConflict(
          changeGroupId: txn.id,
          ruleCode: 'missing_reference',
          description: 'Transaction "${txn.payee}" references missing account ${txn.accountId}.',
          payloadJson: jsonEncode({'transactionId': txn.id, 'accountId': txn.accountId}),
        );
      }

      if (txn.type == 'transfer') {
        if (txn.toAccountId == null ||
            txn.toAccountId == txn.accountId ||
            !accountsById.containsKey(txn.toAccountId)) {
          count += 1;
          await _addConflict(
            changeGroupId: txn.id,
            ruleCode: 'invalid_transfer',
            description: 'Transfer ${txn.id} has invalid or missing destination account.',
            payloadJson: jsonEncode({
              'transactionId': txn.id,
              'accountId': txn.accountId,
              'toAccountId': txn.toAccountId,
            }),
          );
        }
      } else {
        final splits = await (_db.select(_db.transactionSplits)
              ..where((s) => s.transactionId.equals(txn.id) & s.isDeleted.equals(false)))
            .get();
        if (splits.isNotEmpty) {
          final sum = splits.fold<int>(0, (acc, s) => acc + s.amountPaise);
          if (sum != txn.amountPaise) {
            count += 1;
            await _addConflict(
              changeGroupId: txn.id,
              ruleCode: 'split_sum_mismatch',
              description:
                  'Split total ($sum paise) does not match transaction total (${txn.amountPaise} paise) for "${txn.payee}".',
              payloadJson: jsonEncode({
                'transactionId': txn.id,
                'splitSumPaise': sum,
                'txnAmountPaise': txn.amountPaise,
              }),
            );
          }
        }
      }
    }
    return count;
  }

  Future<void> _addConflict({
    required String changeGroupId,
    required String ruleCode,
    required String description,
    required String payloadJson,
  }) async {
    await _db.into(_db.syncConflicts).insert(
          SyncConflictsCompanion.insert(
            id: _uuid.v4(),
            changeGroupId: changeGroupId,
            ruleCode: ruleCode,
            description: description,
            payloadJson: payloadJson,
            createdAtIso: DateTime.now().toUtc().toIso8601String(),
          ),
        );
  }

  Future<List<SyncConflictRecord>> listConflicts({bool includeResolved = false}) async {
    final rows = await (_db.select(_db.syncConflicts)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAtIso)]))
        .get();
    return rows
        .where((r) => includeResolved || !r.resolved)
        .map(
          (r) => SyncConflictRecord(
            id: r.id,
            changeGroupId: r.changeGroupId,
            ruleCode: r.ruleCode,
            description: r.description,
            payloadJson: r.payloadJson,
            createdAtIso: r.createdAtIso,
            resolved: r.resolved,
          ),
        )
        .toList(growable: false);
  }

  Future<void> resolveConflict(String conflictId) async {
    await (_db.update(_db.syncConflicts)..where((t) => t.id.equals(conflictId))).write(
      const SyncConflictsCompanion(resolved: Value(true)),
    );
  }
}
