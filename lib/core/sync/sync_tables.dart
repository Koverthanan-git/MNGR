import 'package:drift/drift.dart';

@DataClassName('DeviceIdentityRow')
class DeviceIdentities extends Table {
  TextColumn get id => text()(); // always 'local'
  TextColumn get deviceId => text()();
  TextColumn get deviceName => text()();
  TextColumn get memberId => text()();
  TextColumn get ed25519PrivateKeyB64 => text()();
  TextColumn get ed25519PublicKeyB64 => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PairedDeviceRow')
class PairedDevices extends Table {
  TextColumn get deviceId => text()();
  TextColumn get deviceName => text()();
  TextColumn get memberId => text()();
  TextColumn get publicKeyB64 => text()();
  TextColumn get sharedSecretB64 => text()();
  TextColumn get lastIp => text().nullable()();
  IntColumn get lastPort => integer().nullable()();
  TextColumn get lastSyncedAtIso => text().nullable()();
  TextColumn get lastKnownPeerVectorJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {deviceId};
}

@DataClassName('SyncOplogRow')
class SyncOplog extends Table {
  TextColumn get id => text()(); // <originDeviceId>::<originSeq>
  TextColumn get originDeviceId => text()();
  IntColumn get originSeq => integer()();
  TextColumn get hlc => text()();
  TextColumn get senderMemberId => text()();
  TextColumn get changeGroupId => text()();
  TextColumn get tableNameCol => text()();
  TextColumn get rowId => text()();
  TextColumn get fieldName => text()();
  TextColumn get valueJson => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SyncFieldClockRow')
class SyncFieldClocks extends Table {
  TextColumn get tableNameCol => text()();
  TextColumn get rowId => text()();
  TextColumn get fieldName => text()();
  TextColumn get hlc => text()();
  TextColumn get valueJson => text()();

  @override
  Set<Column> get primaryKey => {tableNameCol, rowId, fieldName};
}

@DataClassName('SyncWatermarkRow')
class SyncWatermarks extends Table {
  TextColumn get originDeviceId => text()();
  IntColumn get highestOriginSeq => integer()();

  @override
  Set<Column> get primaryKey => {originDeviceId};
}

@DataClassName('SyncConflictRow')
class SyncConflicts extends Table {
  TextColumn get id => text()();
  TextColumn get changeGroupId => text()();
  TextColumn get ruleCode => text()();
  TextColumn get description => text()();
  TextColumn get payloadJson => text()();
  TextColumn get createdAtIso => text()();
  BoolColumn get resolved => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
