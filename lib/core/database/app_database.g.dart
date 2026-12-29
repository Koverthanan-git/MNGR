// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FamilyMembersTable extends FamilyMembers
    with TableInfo<$FamilyMembersTable, FamilyMemberRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FamilyMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    role,
    isActive,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'family_members';
  @override
  VerificationContext validateIntegrity(
    Insertable<FamilyMemberRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FamilyMemberRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FamilyMemberRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $FamilyMembersTable createAlias(String alias) {
    return $FamilyMembersTable(attachedDatabase, alias);
  }
}

class FamilyMemberRow extends DataClass implements Insertable<FamilyMemberRow> {
  final String id;
  final String name;
  final String role;
  final bool isActive;
  final bool isDeleted;
  final String updatedAtHlc;
  const FamilyMemberRow({
    required this.id,
    required this.name,
    required this.role,
    required this.isActive,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['role'] = Variable<String>(role);
    map['is_active'] = Variable<bool>(isActive);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  FamilyMembersCompanion toCompanion(bool nullToAbsent) {
    return FamilyMembersCompanion(
      id: Value(id),
      name: Value(name),
      role: Value(role),
      isActive: Value(isActive),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory FamilyMemberRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FamilyMemberRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      role: serializer.fromJson<String>(json['role']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'role': serializer.toJson<String>(role),
      'isActive': serializer.toJson<bool>(isActive),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  FamilyMemberRow copyWith({
    String? id,
    String? name,
    String? role,
    bool? isActive,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => FamilyMemberRow(
    id: id ?? this.id,
    name: name ?? this.name,
    role: role ?? this.role,
    isActive: isActive ?? this.isActive,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  FamilyMemberRow copyWithCompanion(FamilyMembersCompanion data) {
    return FamilyMemberRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      role: data.role.present ? data.role.value : this.role,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FamilyMemberRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, role, isActive, isDeleted, updatedAtHlc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FamilyMemberRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.role == this.role &&
          other.isActive == this.isActive &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class FamilyMembersCompanion extends UpdateCompanion<FamilyMemberRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> role;
  final Value<bool> isActive;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const FamilyMembersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FamilyMembersCompanion.insert({
    required String id,
    required String name,
    required String role,
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       role = Value(role),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<FamilyMemberRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? role,
    Expression<bool>? isActive,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (role != null) 'role': role,
      if (isActive != null) 'is_active': isActive,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FamilyMembersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? role,
    Value<bool>? isActive,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return FamilyMembersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FamilyMembersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String value;
  const AppSettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSettingRow copyWith({String? key, String? value}) =>
      AppSettingRow(key: key ?? this.key, value: value ?? this.value);
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts
    with TableInfo<$AccountsTable, AccountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openingBalancePaiseMeta =
      const VerificationMeta('openingBalancePaise');
  @override
  late final GeneratedColumn<int> openingBalancePaise = GeneratedColumn<int>(
    'opening_balance_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isOffBudgetMeta = const VerificationMeta(
    'isOffBudget',
  );
  @override
  late final GeneratedColumn<bool> isOffBudget = GeneratedColumn<bool>(
    'is_off_budget',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_off_budget" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdByMemberIdMeta = const VerificationMeta(
    'createdByMemberId',
  );
  @override
  late final GeneratedColumn<String> createdByMemberId =
      GeneratedColumn<String>(
        'created_by_member_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _updatedByMemberIdMeta = const VerificationMeta(
    'updatedByMemberId',
  );
  @override
  late final GeneratedColumn<String> updatedByMemberId =
      GeneratedColumn<String>(
        'updated_by_member_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    openingBalancePaise,
    isOffBudget,
    isArchived,
    isDeleted,
    createdByMemberId,
    updatedByMemberId,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('opening_balance_paise')) {
      context.handle(
        _openingBalancePaiseMeta,
        openingBalancePaise.isAcceptableOrUnknown(
          data['opening_balance_paise']!,
          _openingBalancePaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_openingBalancePaiseMeta);
    }
    if (data.containsKey('is_off_budget')) {
      context.handle(
        _isOffBudgetMeta,
        isOffBudget.isAcceptableOrUnknown(
          data['is_off_budget']!,
          _isOffBudgetMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_by_member_id')) {
      context.handle(
        _createdByMemberIdMeta,
        createdByMemberId.isAcceptableOrUnknown(
          data['created_by_member_id']!,
          _createdByMemberIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByMemberIdMeta);
    }
    if (data.containsKey('updated_by_member_id')) {
      context.handle(
        _updatedByMemberIdMeta,
        updatedByMemberId.isAcceptableOrUnknown(
          data['updated_by_member_id']!,
          _updatedByMemberIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedByMemberIdMeta);
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      openingBalancePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}opening_balance_paise'],
      )!,
      isOffBudget: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_off_budget'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdByMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_member_id'],
      )!,
      updatedByMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by_member_id'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class AccountRow extends DataClass implements Insertable<AccountRow> {
  final String id;
  final String name;
  final String type;
  final int openingBalancePaise;
  final bool isOffBudget;
  final bool isArchived;
  final bool isDeleted;
  final String createdByMemberId;
  final String updatedByMemberId;
  final String updatedAtHlc;
  const AccountRow({
    required this.id,
    required this.name,
    required this.type,
    required this.openingBalancePaise,
    required this.isOffBudget,
    required this.isArchived,
    required this.isDeleted,
    required this.createdByMemberId,
    required this.updatedByMemberId,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['opening_balance_paise'] = Variable<int>(openingBalancePaise);
    map['is_off_budget'] = Variable<bool>(isOffBudget);
    map['is_archived'] = Variable<bool>(isArchived);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_by_member_id'] = Variable<String>(createdByMemberId);
    map['updated_by_member_id'] = Variable<String>(updatedByMemberId);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      openingBalancePaise: Value(openingBalancePaise),
      isOffBudget: Value(isOffBudget),
      isArchived: Value(isArchived),
      isDeleted: Value(isDeleted),
      createdByMemberId: Value(createdByMemberId),
      updatedByMemberId: Value(updatedByMemberId),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory AccountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      openingBalancePaise: serializer.fromJson<int>(
        json['openingBalancePaise'],
      ),
      isOffBudget: serializer.fromJson<bool>(json['isOffBudget']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdByMemberId: serializer.fromJson<String>(json['createdByMemberId']),
      updatedByMemberId: serializer.fromJson<String>(json['updatedByMemberId']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'openingBalancePaise': serializer.toJson<int>(openingBalancePaise),
      'isOffBudget': serializer.toJson<bool>(isOffBudget),
      'isArchived': serializer.toJson<bool>(isArchived),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdByMemberId': serializer.toJson<String>(createdByMemberId),
      'updatedByMemberId': serializer.toJson<String>(updatedByMemberId),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  AccountRow copyWith({
    String? id,
    String? name,
    String? type,
    int? openingBalancePaise,
    bool? isOffBudget,
    bool? isArchived,
    bool? isDeleted,
    String? createdByMemberId,
    String? updatedByMemberId,
    String? updatedAtHlc,
  }) => AccountRow(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    openingBalancePaise: openingBalancePaise ?? this.openingBalancePaise,
    isOffBudget: isOffBudget ?? this.isOffBudget,
    isArchived: isArchived ?? this.isArchived,
    isDeleted: isDeleted ?? this.isDeleted,
    createdByMemberId: createdByMemberId ?? this.createdByMemberId,
    updatedByMemberId: updatedByMemberId ?? this.updatedByMemberId,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  AccountRow copyWithCompanion(AccountsCompanion data) {
    return AccountRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      openingBalancePaise: data.openingBalancePaise.present
          ? data.openingBalancePaise.value
          : this.openingBalancePaise,
      isOffBudget: data.isOffBudget.present
          ? data.isOffBudget.value
          : this.isOffBudget,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdByMemberId: data.createdByMemberId.present
          ? data.createdByMemberId.value
          : this.createdByMemberId,
      updatedByMemberId: data.updatedByMemberId.present
          ? data.updatedByMemberId.value
          : this.updatedByMemberId,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('openingBalancePaise: $openingBalancePaise, ')
          ..write('isOffBudget: $isOffBudget, ')
          ..write('isArchived: $isArchived, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('updatedByMemberId: $updatedByMemberId, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    type,
    openingBalancePaise,
    isOffBudget,
    isArchived,
    isDeleted,
    createdByMemberId,
    updatedByMemberId,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.openingBalancePaise == this.openingBalancePaise &&
          other.isOffBudget == this.isOffBudget &&
          other.isArchived == this.isArchived &&
          other.isDeleted == this.isDeleted &&
          other.createdByMemberId == this.createdByMemberId &&
          other.updatedByMemberId == this.updatedByMemberId &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class AccountsCompanion extends UpdateCompanion<AccountRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<int> openingBalancePaise;
  final Value<bool> isOffBudget;
  final Value<bool> isArchived;
  final Value<bool> isDeleted;
  final Value<String> createdByMemberId;
  final Value<String> updatedByMemberId;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.openingBalancePaise = const Value.absent(),
    this.isOffBudget = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdByMemberId = const Value.absent(),
    this.updatedByMemberId = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String id,
    required String name,
    required String type,
    required int openingBalancePaise,
    this.isOffBudget = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String createdByMemberId,
    required String updatedByMemberId,
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       openingBalancePaise = Value(openingBalancePaise),
       createdByMemberId = Value(createdByMemberId),
       updatedByMemberId = Value(updatedByMemberId),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<AccountRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<int>? openingBalancePaise,
    Expression<bool>? isOffBudget,
    Expression<bool>? isArchived,
    Expression<bool>? isDeleted,
    Expression<String>? createdByMemberId,
    Expression<String>? updatedByMemberId,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (openingBalancePaise != null)
        'opening_balance_paise': openingBalancePaise,
      if (isOffBudget != null) 'is_off_budget': isOffBudget,
      if (isArchived != null) 'is_archived': isArchived,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdByMemberId != null) 'created_by_member_id': createdByMemberId,
      if (updatedByMemberId != null) 'updated_by_member_id': updatedByMemberId,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<int>? openingBalancePaise,
    Value<bool>? isOffBudget,
    Value<bool>? isArchived,
    Value<bool>? isDeleted,
    Value<String>? createdByMemberId,
    Value<String>? updatedByMemberId,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      openingBalancePaise: openingBalancePaise ?? this.openingBalancePaise,
      isOffBudget: isOffBudget ?? this.isOffBudget,
      isArchived: isArchived ?? this.isArchived,
      isDeleted: isDeleted ?? this.isDeleted,
      createdByMemberId: createdByMemberId ?? this.createdByMemberId,
      updatedByMemberId: updatedByMemberId ?? this.updatedByMemberId,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (openingBalancePaise.present) {
      map['opening_balance_paise'] = Variable<int>(openingBalancePaise.value);
    }
    if (isOffBudget.present) {
      map['is_off_budget'] = Variable<bool>(isOffBudget.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdByMemberId.present) {
      map['created_by_member_id'] = Variable<String>(createdByMemberId.value);
    }
    if (updatedByMemberId.present) {
      map['updated_by_member_id'] = Variable<String>(updatedByMemberId.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('openingBalancePaise: $openingBalancePaise, ')
          ..write('isOffBudget: $isOffBudget, ')
          ..write('isArchived: $isArchived, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('updatedByMemberId: $updatedByMemberId, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSystemMeta = const VerificationMeta(
    'isSystem',
  );
  @override
  late final GeneratedColumn<bool> isSystem = GeneratedColumn<bool>(
    'is_system',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _carryNegativeDefaultMeta =
      const VerificationMeta('carryNegativeDefault');
  @override
  late final GeneratedColumn<bool> carryNegativeDefault = GeneratedColumn<bool>(
    'carry_negative_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("carry_negative_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    kind,
    isSystem,
    carryNegativeDefault,
    sortOrder,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('is_system')) {
      context.handle(
        _isSystemMeta,
        isSystem.isAcceptableOrUnknown(data['is_system']!, _isSystemMeta),
      );
    }
    if (data.containsKey('carry_negative_default')) {
      context.handle(
        _carryNegativeDefaultMeta,
        carryNegativeDefault.isAcceptableOrUnknown(
          data['carry_negative_default']!,
          _carryNegativeDefaultMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      isSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system'],
      )!,
      carryNegativeDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}carry_negative_default'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryRow extends DataClass implements Insertable<CategoryRow> {
  final String id;
  final String name;
  final String kind;
  final bool isSystem;
  final bool carryNegativeDefault;
  final int sortOrder;
  final bool isDeleted;
  final String updatedAtHlc;
  const CategoryRow({
    required this.id,
    required this.name,
    required this.kind,
    required this.isSystem,
    required this.carryNegativeDefault,
    required this.sortOrder,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['is_system'] = Variable<bool>(isSystem);
    map['carry_negative_default'] = Variable<bool>(carryNegativeDefault);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      kind: Value(kind),
      isSystem: Value(isSystem),
      carryNegativeDefault: Value(carryNegativeDefault),
      sortOrder: Value(sortOrder),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory CategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      isSystem: serializer.fromJson<bool>(json['isSystem']),
      carryNegativeDefault: serializer.fromJson<bool>(
        json['carryNegativeDefault'],
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'isSystem': serializer.toJson<bool>(isSystem),
      'carryNegativeDefault': serializer.toJson<bool>(carryNegativeDefault),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  CategoryRow copyWith({
    String? id,
    String? name,
    String? kind,
    bool? isSystem,
    bool? carryNegativeDefault,
    int? sortOrder,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => CategoryRow(
    id: id ?? this.id,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    isSystem: isSystem ?? this.isSystem,
    carryNegativeDefault: carryNegativeDefault ?? this.carryNegativeDefault,
    sortOrder: sortOrder ?? this.sortOrder,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  CategoryRow copyWithCompanion(CategoriesCompanion data) {
    return CategoryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      isSystem: data.isSystem.present ? data.isSystem.value : this.isSystem,
      carryNegativeDefault: data.carryNegativeDefault.present
          ? data.carryNegativeDefault.value
          : this.carryNegativeDefault,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('isSystem: $isSystem, ')
          ..write('carryNegativeDefault: $carryNegativeDefault, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    kind,
    isSystem,
    carryNegativeDefault,
    sortOrder,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.isSystem == this.isSystem &&
          other.carryNegativeDefault == this.carryNegativeDefault &&
          other.sortOrder == this.sortOrder &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class CategoriesCompanion extends UpdateCompanion<CategoryRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> kind;
  final Value<bool> isSystem;
  final Value<bool> carryNegativeDefault;
  final Value<int> sortOrder;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.carryNegativeDefault = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String name,
    required String kind,
    this.isSystem = const Value.absent(),
    this.carryNegativeDefault = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       kind = Value(kind),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<CategoryRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<bool>? isSystem,
    Expression<bool>? carryNegativeDefault,
    Expression<int>? sortOrder,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (isSystem != null) 'is_system': isSystem,
      if (carryNegativeDefault != null)
        'carry_negative_default': carryNegativeDefault,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? kind,
    Value<bool>? isSystem,
    Value<bool>? carryNegativeDefault,
    Value<int>? sortOrder,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      isSystem: isSystem ?? this.isSystem,
      carryNegativeDefault: carryNegativeDefault ?? this.carryNegativeDefault,
      sortOrder: sortOrder ?? this.sortOrder,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (isSystem.present) {
      map['is_system'] = Variable<bool>(isSystem.value);
    }
    if (carryNegativeDefault.present) {
      map['carry_negative_default'] = Variable<bool>(
        carryNegativeDefault.value,
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('isSystem: $isSystem, ')
          ..write('carryNegativeDefault: $carryNegativeDefault, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, TransactionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toAccountIdMeta = const VerificationMeta(
    'toAccountId',
  );
  @override
  late final GeneratedColumn<String> toAccountId = GeneratedColumn<String>(
    'to_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payeeMeta = const VerificationMeta('payee');
  @override
  late final GeneratedColumn<String> payee = GeneratedColumn<String>(
    'payee',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cash'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _toStatusMeta = const VerificationMeta(
    'toStatus',
  );
  @override
  late final GeneratedColumn<String> toStatus = GeneratedColumn<String>(
    'to_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReconcileAdjustmentMeta =
      const VerificationMeta('isReconcileAdjustment');
  @override
  late final GeneratedColumn<bool> isReconcileAdjustment =
      GeneratedColumn<bool>(
        'is_reconcile_adjustment',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_reconcile_adjustment" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _linkedModuleMeta = const VerificationMeta(
    'linkedModule',
  );
  @override
  late final GeneratedColumn<String> linkedModule = GeneratedColumn<String>(
    'linked_module',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedEntityIdMeta = const VerificationMeta(
    'linkedEntityId',
  );
  @override
  late final GeneratedColumn<String> linkedEntityId = GeneratedColumn<String>(
    'linked_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdByMemberIdMeta = const VerificationMeta(
    'createdByMemberId',
  );
  @override
  late final GeneratedColumn<String> createdByMemberId =
      GeneratedColumn<String>(
        'created_by_member_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _updatedByMemberIdMeta = const VerificationMeta(
    'updatedByMemberId',
  );
  @override
  late final GeneratedColumn<String> updatedByMemberId =
      GeneratedColumn<String>(
        'updated_by_member_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    accountId,
    toAccountId,
    categoryId,
    amountPaise,
    dateIso,
    payee,
    paymentMethod,
    note,
    status,
    toStatus,
    isReconcileAdjustment,
    linkedModule,
    linkedEntityId,
    isDeleted,
    createdByMemberId,
    updatedByMemberId,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('to_account_id')) {
      context.handle(
        _toAccountIdMeta,
        toAccountId.isAcceptableOrUnknown(
          data['to_account_id']!,
          _toAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('payee')) {
      context.handle(
        _payeeMeta,
        payee.isAcceptableOrUnknown(data['payee']!, _payeeMeta),
      );
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('to_status')) {
      context.handle(
        _toStatusMeta,
        toStatus.isAcceptableOrUnknown(data['to_status']!, _toStatusMeta),
      );
    }
    if (data.containsKey('is_reconcile_adjustment')) {
      context.handle(
        _isReconcileAdjustmentMeta,
        isReconcileAdjustment.isAcceptableOrUnknown(
          data['is_reconcile_adjustment']!,
          _isReconcileAdjustmentMeta,
        ),
      );
    }
    if (data.containsKey('linked_module')) {
      context.handle(
        _linkedModuleMeta,
        linkedModule.isAcceptableOrUnknown(
          data['linked_module']!,
          _linkedModuleMeta,
        ),
      );
    }
    if (data.containsKey('linked_entity_id')) {
      context.handle(
        _linkedEntityIdMeta,
        linkedEntityId.isAcceptableOrUnknown(
          data['linked_entity_id']!,
          _linkedEntityIdMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_by_member_id')) {
      context.handle(
        _createdByMemberIdMeta,
        createdByMemberId.isAcceptableOrUnknown(
          data['created_by_member_id']!,
          _createdByMemberIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByMemberIdMeta);
    }
    if (data.containsKey('updated_by_member_id')) {
      context.handle(
        _updatedByMemberIdMeta,
        updatedByMemberId.isAcceptableOrUnknown(
          data['updated_by_member_id']!,
          _updatedByMemberIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedByMemberIdMeta);
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      toAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_account_id'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      payee: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payee'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      toStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_status'],
      ),
      isReconcileAdjustment: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reconcile_adjustment'],
      )!,
      linkedModule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_module'],
      ),
      linkedEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_entity_id'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdByMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_member_id'],
      )!,
      updatedByMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by_member_id'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class TransactionRow extends DataClass implements Insertable<TransactionRow> {
  final String id;
  final String type;
  final String accountId;
  final String? toAccountId;
  final String? categoryId;
  final int amountPaise;
  final String dateIso;
  final String payee;
  final String paymentMethod;
  final String note;
  final String status;
  final String? toStatus;
  final bool isReconcileAdjustment;
  final String? linkedModule;
  final String? linkedEntityId;
  final bool isDeleted;
  final String createdByMemberId;
  final String updatedByMemberId;
  final String updatedAtHlc;
  const TransactionRow({
    required this.id,
    required this.type,
    required this.accountId,
    this.toAccountId,
    this.categoryId,
    required this.amountPaise,
    required this.dateIso,
    required this.payee,
    required this.paymentMethod,
    required this.note,
    required this.status,
    this.toStatus,
    required this.isReconcileAdjustment,
    this.linkedModule,
    this.linkedEntityId,
    required this.isDeleted,
    required this.createdByMemberId,
    required this.updatedByMemberId,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['account_id'] = Variable<String>(accountId);
    if (!nullToAbsent || toAccountId != null) {
      map['to_account_id'] = Variable<String>(toAccountId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    map['amount_paise'] = Variable<int>(amountPaise);
    map['date_iso'] = Variable<String>(dateIso);
    map['payee'] = Variable<String>(payee);
    map['payment_method'] = Variable<String>(paymentMethod);
    map['note'] = Variable<String>(note);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || toStatus != null) {
      map['to_status'] = Variable<String>(toStatus);
    }
    map['is_reconcile_adjustment'] = Variable<bool>(isReconcileAdjustment);
    if (!nullToAbsent || linkedModule != null) {
      map['linked_module'] = Variable<String>(linkedModule);
    }
    if (!nullToAbsent || linkedEntityId != null) {
      map['linked_entity_id'] = Variable<String>(linkedEntityId);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_by_member_id'] = Variable<String>(createdByMemberId);
    map['updated_by_member_id'] = Variable<String>(updatedByMemberId);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      type: Value(type),
      accountId: Value(accountId),
      toAccountId: toAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(toAccountId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      amountPaise: Value(amountPaise),
      dateIso: Value(dateIso),
      payee: Value(payee),
      paymentMethod: Value(paymentMethod),
      note: Value(note),
      status: Value(status),
      toStatus: toStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(toStatus),
      isReconcileAdjustment: Value(isReconcileAdjustment),
      linkedModule: linkedModule == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedModule),
      linkedEntityId: linkedEntityId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedEntityId),
      isDeleted: Value(isDeleted),
      createdByMemberId: Value(createdByMemberId),
      updatedByMemberId: Value(updatedByMemberId),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory TransactionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionRow(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      accountId: serializer.fromJson<String>(json['accountId']),
      toAccountId: serializer.fromJson<String?>(json['toAccountId']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      payee: serializer.fromJson<String>(json['payee']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      note: serializer.fromJson<String>(json['note']),
      status: serializer.fromJson<String>(json['status']),
      toStatus: serializer.fromJson<String?>(json['toStatus']),
      isReconcileAdjustment: serializer.fromJson<bool>(
        json['isReconcileAdjustment'],
      ),
      linkedModule: serializer.fromJson<String?>(json['linkedModule']),
      linkedEntityId: serializer.fromJson<String?>(json['linkedEntityId']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdByMemberId: serializer.fromJson<String>(json['createdByMemberId']),
      updatedByMemberId: serializer.fromJson<String>(json['updatedByMemberId']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'accountId': serializer.toJson<String>(accountId),
      'toAccountId': serializer.toJson<String?>(toAccountId),
      'categoryId': serializer.toJson<String?>(categoryId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'dateIso': serializer.toJson<String>(dateIso),
      'payee': serializer.toJson<String>(payee),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'note': serializer.toJson<String>(note),
      'status': serializer.toJson<String>(status),
      'toStatus': serializer.toJson<String?>(toStatus),
      'isReconcileAdjustment': serializer.toJson<bool>(isReconcileAdjustment),
      'linkedModule': serializer.toJson<String?>(linkedModule),
      'linkedEntityId': serializer.toJson<String?>(linkedEntityId),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdByMemberId': serializer.toJson<String>(createdByMemberId),
      'updatedByMemberId': serializer.toJson<String>(updatedByMemberId),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  TransactionRow copyWith({
    String? id,
    String? type,
    String? accountId,
    Value<String?> toAccountId = const Value.absent(),
    Value<String?> categoryId = const Value.absent(),
    int? amountPaise,
    String? dateIso,
    String? payee,
    String? paymentMethod,
    String? note,
    String? status,
    Value<String?> toStatus = const Value.absent(),
    bool? isReconcileAdjustment,
    Value<String?> linkedModule = const Value.absent(),
    Value<String?> linkedEntityId = const Value.absent(),
    bool? isDeleted,
    String? createdByMemberId,
    String? updatedByMemberId,
    String? updatedAtHlc,
  }) => TransactionRow(
    id: id ?? this.id,
    type: type ?? this.type,
    accountId: accountId ?? this.accountId,
    toAccountId: toAccountId.present ? toAccountId.value : this.toAccountId,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    amountPaise: amountPaise ?? this.amountPaise,
    dateIso: dateIso ?? this.dateIso,
    payee: payee ?? this.payee,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    note: note ?? this.note,
    status: status ?? this.status,
    toStatus: toStatus.present ? toStatus.value : this.toStatus,
    isReconcileAdjustment: isReconcileAdjustment ?? this.isReconcileAdjustment,
    linkedModule: linkedModule.present ? linkedModule.value : this.linkedModule,
    linkedEntityId: linkedEntityId.present
        ? linkedEntityId.value
        : this.linkedEntityId,
    isDeleted: isDeleted ?? this.isDeleted,
    createdByMemberId: createdByMemberId ?? this.createdByMemberId,
    updatedByMemberId: updatedByMemberId ?? this.updatedByMemberId,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  TransactionRow copyWithCompanion(TransactionsCompanion data) {
    return TransactionRow(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      toAccountId: data.toAccountId.present
          ? data.toAccountId.value
          : this.toAccountId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      payee: data.payee.present ? data.payee.value : this.payee,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      note: data.note.present ? data.note.value : this.note,
      status: data.status.present ? data.status.value : this.status,
      toStatus: data.toStatus.present ? data.toStatus.value : this.toStatus,
      isReconcileAdjustment: data.isReconcileAdjustment.present
          ? data.isReconcileAdjustment.value
          : this.isReconcileAdjustment,
      linkedModule: data.linkedModule.present
          ? data.linkedModule.value
          : this.linkedModule,
      linkedEntityId: data.linkedEntityId.present
          ? data.linkedEntityId.value
          : this.linkedEntityId,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdByMemberId: data.createdByMemberId.present
          ? data.createdByMemberId.value
          : this.createdByMemberId,
      updatedByMemberId: data.updatedByMemberId.present
          ? data.updatedByMemberId.value
          : this.updatedByMemberId,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionRow(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('accountId: $accountId, ')
          ..write('toAccountId: $toAccountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('dateIso: $dateIso, ')
          ..write('payee: $payee, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('status: $status, ')
          ..write('toStatus: $toStatus, ')
          ..write('isReconcileAdjustment: $isReconcileAdjustment, ')
          ..write('linkedModule: $linkedModule, ')
          ..write('linkedEntityId: $linkedEntityId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('updatedByMemberId: $updatedByMemberId, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    accountId,
    toAccountId,
    categoryId,
    amountPaise,
    dateIso,
    payee,
    paymentMethod,
    note,
    status,
    toStatus,
    isReconcileAdjustment,
    linkedModule,
    linkedEntityId,
    isDeleted,
    createdByMemberId,
    updatedByMemberId,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionRow &&
          other.id == this.id &&
          other.type == this.type &&
          other.accountId == this.accountId &&
          other.toAccountId == this.toAccountId &&
          other.categoryId == this.categoryId &&
          other.amountPaise == this.amountPaise &&
          other.dateIso == this.dateIso &&
          other.payee == this.payee &&
          other.paymentMethod == this.paymentMethod &&
          other.note == this.note &&
          other.status == this.status &&
          other.toStatus == this.toStatus &&
          other.isReconcileAdjustment == this.isReconcileAdjustment &&
          other.linkedModule == this.linkedModule &&
          other.linkedEntityId == this.linkedEntityId &&
          other.isDeleted == this.isDeleted &&
          other.createdByMemberId == this.createdByMemberId &&
          other.updatedByMemberId == this.updatedByMemberId &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class TransactionsCompanion extends UpdateCompanion<TransactionRow> {
  final Value<String> id;
  final Value<String> type;
  final Value<String> accountId;
  final Value<String?> toAccountId;
  final Value<String?> categoryId;
  final Value<int> amountPaise;
  final Value<String> dateIso;
  final Value<String> payee;
  final Value<String> paymentMethod;
  final Value<String> note;
  final Value<String> status;
  final Value<String?> toStatus;
  final Value<bool> isReconcileAdjustment;
  final Value<String?> linkedModule;
  final Value<String?> linkedEntityId;
  final Value<bool> isDeleted;
  final Value<String> createdByMemberId;
  final Value<String> updatedByMemberId;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.accountId = const Value.absent(),
    this.toAccountId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.payee = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.note = const Value.absent(),
    this.status = const Value.absent(),
    this.toStatus = const Value.absent(),
    this.isReconcileAdjustment = const Value.absent(),
    this.linkedModule = const Value.absent(),
    this.linkedEntityId = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdByMemberId = const Value.absent(),
    this.updatedByMemberId = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String id,
    required String type,
    required String accountId,
    this.toAccountId = const Value.absent(),
    this.categoryId = const Value.absent(),
    required int amountPaise,
    required String dateIso,
    this.payee = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.note = const Value.absent(),
    this.status = const Value.absent(),
    this.toStatus = const Value.absent(),
    this.isReconcileAdjustment = const Value.absent(),
    this.linkedModule = const Value.absent(),
    this.linkedEntityId = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String createdByMemberId,
    required String updatedByMemberId,
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       accountId = Value(accountId),
       amountPaise = Value(amountPaise),
       dateIso = Value(dateIso),
       createdByMemberId = Value(createdByMemberId),
       updatedByMemberId = Value(updatedByMemberId),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<TransactionRow> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? accountId,
    Expression<String>? toAccountId,
    Expression<String>? categoryId,
    Expression<int>? amountPaise,
    Expression<String>? dateIso,
    Expression<String>? payee,
    Expression<String>? paymentMethod,
    Expression<String>? note,
    Expression<String>? status,
    Expression<String>? toStatus,
    Expression<bool>? isReconcileAdjustment,
    Expression<String>? linkedModule,
    Expression<String>? linkedEntityId,
    Expression<bool>? isDeleted,
    Expression<String>? createdByMemberId,
    Expression<String>? updatedByMemberId,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (accountId != null) 'account_id': accountId,
      if (toAccountId != null) 'to_account_id': toAccountId,
      if (categoryId != null) 'category_id': categoryId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (dateIso != null) 'date_iso': dateIso,
      if (payee != null) 'payee': payee,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (note != null) 'note': note,
      if (status != null) 'status': status,
      if (toStatus != null) 'to_status': toStatus,
      if (isReconcileAdjustment != null)
        'is_reconcile_adjustment': isReconcileAdjustment,
      if (linkedModule != null) 'linked_module': linkedModule,
      if (linkedEntityId != null) 'linked_entity_id': linkedEntityId,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdByMemberId != null) 'created_by_member_id': createdByMemberId,
      if (updatedByMemberId != null) 'updated_by_member_id': updatedByMemberId,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String>? accountId,
    Value<String?>? toAccountId,
    Value<String?>? categoryId,
    Value<int>? amountPaise,
    Value<String>? dateIso,
    Value<String>? payee,
    Value<String>? paymentMethod,
    Value<String>? note,
    Value<String>? status,
    Value<String?>? toStatus,
    Value<bool>? isReconcileAdjustment,
    Value<String?>? linkedModule,
    Value<String?>? linkedEntityId,
    Value<bool>? isDeleted,
    Value<String>? createdByMemberId,
    Value<String>? updatedByMemberId,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      accountId: accountId ?? this.accountId,
      toAccountId: toAccountId ?? this.toAccountId,
      categoryId: categoryId ?? this.categoryId,
      amountPaise: amountPaise ?? this.amountPaise,
      dateIso: dateIso ?? this.dateIso,
      payee: payee ?? this.payee,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      note: note ?? this.note,
      status: status ?? this.status,
      toStatus: toStatus ?? this.toStatus,
      isReconcileAdjustment:
          isReconcileAdjustment ?? this.isReconcileAdjustment,
      linkedModule: linkedModule ?? this.linkedModule,
      linkedEntityId: linkedEntityId ?? this.linkedEntityId,
      isDeleted: isDeleted ?? this.isDeleted,
      createdByMemberId: createdByMemberId ?? this.createdByMemberId,
      updatedByMemberId: updatedByMemberId ?? this.updatedByMemberId,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (toAccountId.present) {
      map['to_account_id'] = Variable<String>(toAccountId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (payee.present) {
      map['payee'] = Variable<String>(payee.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (toStatus.present) {
      map['to_status'] = Variable<String>(toStatus.value);
    }
    if (isReconcileAdjustment.present) {
      map['is_reconcile_adjustment'] = Variable<bool>(
        isReconcileAdjustment.value,
      );
    }
    if (linkedModule.present) {
      map['linked_module'] = Variable<String>(linkedModule.value);
    }
    if (linkedEntityId.present) {
      map['linked_entity_id'] = Variable<String>(linkedEntityId.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdByMemberId.present) {
      map['created_by_member_id'] = Variable<String>(createdByMemberId.value);
    }
    if (updatedByMemberId.present) {
      map['updated_by_member_id'] = Variable<String>(updatedByMemberId.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('accountId: $accountId, ')
          ..write('toAccountId: $toAccountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('dateIso: $dateIso, ')
          ..write('payee: $payee, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('status: $status, ')
          ..write('toStatus: $toStatus, ')
          ..write('isReconcileAdjustment: $isReconcileAdjustment, ')
          ..write('linkedModule: $linkedModule, ')
          ..write('linkedEntityId: $linkedEntityId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('updatedByMemberId: $updatedByMemberId, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransactionSplitsTable extends TransactionSplits
    with TableInfo<$TransactionSplitsTable, TransactionSplitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionSplitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionIdMeta = const VerificationMeta(
    'transactionId',
  );
  @override
  late final GeneratedColumn<String> transactionId = GeneratedColumn<String>(
    'transaction_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transactionId,
    categoryId,
    amountPaise,
    note,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaction_splits';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionSplitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('transaction_id')) {
      context.handle(
        _transactionIdMeta,
        transactionId.isAcceptableOrUnknown(
          data['transaction_id']!,
          _transactionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionSplitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionSplitRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      transactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $TransactionSplitsTable createAlias(String alias) {
    return $TransactionSplitsTable(attachedDatabase, alias);
  }
}

class TransactionSplitRow extends DataClass
    implements Insertable<TransactionSplitRow> {
  final String id;
  final String transactionId;
  final String categoryId;
  final int amountPaise;
  final String note;
  final bool isDeleted;
  final String updatedAtHlc;
  const TransactionSplitRow({
    required this.id,
    required this.transactionId,
    required this.categoryId,
    required this.amountPaise,
    required this.note,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['transaction_id'] = Variable<String>(transactionId);
    map['category_id'] = Variable<String>(categoryId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['note'] = Variable<String>(note);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  TransactionSplitsCompanion toCompanion(bool nullToAbsent) {
    return TransactionSplitsCompanion(
      id: Value(id),
      transactionId: Value(transactionId),
      categoryId: Value(categoryId),
      amountPaise: Value(amountPaise),
      note: Value(note),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory TransactionSplitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionSplitRow(
      id: serializer.fromJson<String>(json['id']),
      transactionId: serializer.fromJson<String>(json['transactionId']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      note: serializer.fromJson<String>(json['note']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'transactionId': serializer.toJson<String>(transactionId),
      'categoryId': serializer.toJson<String>(categoryId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'note': serializer.toJson<String>(note),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  TransactionSplitRow copyWith({
    String? id,
    String? transactionId,
    String? categoryId,
    int? amountPaise,
    String? note,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => TransactionSplitRow(
    id: id ?? this.id,
    transactionId: transactionId ?? this.transactionId,
    categoryId: categoryId ?? this.categoryId,
    amountPaise: amountPaise ?? this.amountPaise,
    note: note ?? this.note,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  TransactionSplitRow copyWithCompanion(TransactionSplitsCompanion data) {
    return TransactionSplitRow(
      id: data.id.present ? data.id.value : this.id,
      transactionId: data.transactionId.present
          ? data.transactionId.value
          : this.transactionId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      note: data.note.present ? data.note.value : this.note,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionSplitRow(')
          ..write('id: $id, ')
          ..write('transactionId: $transactionId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('note: $note, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    transactionId,
    categoryId,
    amountPaise,
    note,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionSplitRow &&
          other.id == this.id &&
          other.transactionId == this.transactionId &&
          other.categoryId == this.categoryId &&
          other.amountPaise == this.amountPaise &&
          other.note == this.note &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class TransactionSplitsCompanion extends UpdateCompanion<TransactionSplitRow> {
  final Value<String> id;
  final Value<String> transactionId;
  final Value<String> categoryId;
  final Value<int> amountPaise;
  final Value<String> note;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const TransactionSplitsCompanion({
    this.id = const Value.absent(),
    this.transactionId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.note = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionSplitsCompanion.insert({
    required String id,
    required String transactionId,
    required String categoryId,
    required int amountPaise,
    this.note = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       transactionId = Value(transactionId),
       categoryId = Value(categoryId),
       amountPaise = Value(amountPaise),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<TransactionSplitRow> custom({
    Expression<String>? id,
    Expression<String>? transactionId,
    Expression<String>? categoryId,
    Expression<int>? amountPaise,
    Expression<String>? note,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transactionId != null) 'transaction_id': transactionId,
      if (categoryId != null) 'category_id': categoryId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (note != null) 'note': note,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionSplitsCompanion copyWith({
    Value<String>? id,
    Value<String>? transactionId,
    Value<String>? categoryId,
    Value<int>? amountPaise,
    Value<String>? note,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return TransactionSplitsCompanion(
      id: id ?? this.id,
      transactionId: transactionId ?? this.transactionId,
      categoryId: categoryId ?? this.categoryId,
      amountPaise: amountPaise ?? this.amountPaise,
      note: note ?? this.note,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (transactionId.present) {
      map['transaction_id'] = Variable<String>(transactionId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionSplitsCompanion(')
          ..write('id: $id, ')
          ..write('transactionId: $transactionId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('note: $note, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuickPresetsTable extends QuickPresets
    with TableInfo<$QuickPresetsTable, QuickPresetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuickPresetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cash'),
  );
  static const VerificationMeta _linesJsonMeta = const VerificationMeta(
    'linesJson',
  );
  @override
  late final GeneratedColumn<String> linesJson = GeneratedColumn<String>(
    'lines_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    accountId,
    paymentMethod,
    linesJson,
    sortOrder,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quick_presets';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuickPresetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('lines_json')) {
      context.handle(
        _linesJsonMeta,
        linesJson.isAcceptableOrUnknown(data['lines_json']!, _linesJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_linesJsonMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuickPresetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuickPresetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      ),
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      linesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lines_json'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $QuickPresetsTable createAlias(String alias) {
    return $QuickPresetsTable(attachedDatabase, alias);
  }
}

class QuickPresetRow extends DataClass implements Insertable<QuickPresetRow> {
  final String id;
  final String label;
  final String? accountId;
  final String paymentMethod;
  final String linesJson;
  final int sortOrder;
  final bool isDeleted;
  final String updatedAtHlc;
  const QuickPresetRow({
    required this.id,
    required this.label,
    this.accountId,
    required this.paymentMethod,
    required this.linesJson,
    required this.sortOrder,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<String>(accountId);
    }
    map['payment_method'] = Variable<String>(paymentMethod);
    map['lines_json'] = Variable<String>(linesJson);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  QuickPresetsCompanion toCompanion(bool nullToAbsent) {
    return QuickPresetsCompanion(
      id: Value(id),
      label: Value(label),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      paymentMethod: Value(paymentMethod),
      linesJson: Value(linesJson),
      sortOrder: Value(sortOrder),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory QuickPresetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuickPresetRow(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      accountId: serializer.fromJson<String?>(json['accountId']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      linesJson: serializer.fromJson<String>(json['linesJson']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'accountId': serializer.toJson<String?>(accountId),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'linesJson': serializer.toJson<String>(linesJson),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  QuickPresetRow copyWith({
    String? id,
    String? label,
    Value<String?> accountId = const Value.absent(),
    String? paymentMethod,
    String? linesJson,
    int? sortOrder,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => QuickPresetRow(
    id: id ?? this.id,
    label: label ?? this.label,
    accountId: accountId.present ? accountId.value : this.accountId,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    linesJson: linesJson ?? this.linesJson,
    sortOrder: sortOrder ?? this.sortOrder,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  QuickPresetRow copyWithCompanion(QuickPresetsCompanion data) {
    return QuickPresetRow(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      linesJson: data.linesJson.present ? data.linesJson.value : this.linesJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuickPresetRow(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('accountId: $accountId, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('linesJson: $linesJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    label,
    accountId,
    paymentMethod,
    linesJson,
    sortOrder,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuickPresetRow &&
          other.id == this.id &&
          other.label == this.label &&
          other.accountId == this.accountId &&
          other.paymentMethod == this.paymentMethod &&
          other.linesJson == this.linesJson &&
          other.sortOrder == this.sortOrder &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class QuickPresetsCompanion extends UpdateCompanion<QuickPresetRow> {
  final Value<String> id;
  final Value<String> label;
  final Value<String?> accountId;
  final Value<String> paymentMethod;
  final Value<String> linesJson;
  final Value<int> sortOrder;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const QuickPresetsCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.accountId = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.linesJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuickPresetsCompanion.insert({
    required String id,
    required String label,
    this.accountId = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    required String linesJson,
    this.sortOrder = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       label = Value(label),
       linesJson = Value(linesJson),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<QuickPresetRow> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<String>? accountId,
    Expression<String>? paymentMethod,
    Expression<String>? linesJson,
    Expression<int>? sortOrder,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (accountId != null) 'account_id': accountId,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (linesJson != null) 'lines_json': linesJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuickPresetsCompanion copyWith({
    Value<String>? id,
    Value<String>? label,
    Value<String?>? accountId,
    Value<String>? paymentMethod,
    Value<String>? linesJson,
    Value<int>? sortOrder,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return QuickPresetsCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      accountId: accountId ?? this.accountId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      linesJson: linesJson ?? this.linesJson,
      sortOrder: sortOrder ?? this.sortOrder,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (linesJson.present) {
      map['lines_json'] = Variable<String>(linesJson.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuickPresetsCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('accountId: $accountId, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('linesJson: $linesJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeviceIdentitiesTable extends DeviceIdentities
    with TableInfo<$DeviceIdentitiesTable, DeviceIdentityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceIdentitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceNameMeta = const VerificationMeta(
    'deviceName',
  );
  @override
  late final GeneratedColumn<String> deviceName = GeneratedColumn<String>(
    'device_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ed25519PrivateKeyB64Meta =
      const VerificationMeta('ed25519PrivateKeyB64');
  @override
  late final GeneratedColumn<String> ed25519PrivateKeyB64 =
      GeneratedColumn<String>(
        'ed25519_private_key_b64',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _ed25519PublicKeyB64Meta =
      const VerificationMeta('ed25519PublicKeyB64');
  @override
  late final GeneratedColumn<String> ed25519PublicKeyB64 =
      GeneratedColumn<String>(
        'ed25519_public_key_b64',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceId,
    deviceName,
    memberId,
    ed25519PrivateKeyB64,
    ed25519PublicKeyB64,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_identities';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeviceIdentityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('device_name')) {
      context.handle(
        _deviceNameMeta,
        deviceName.isAcceptableOrUnknown(data['device_name']!, _deviceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceNameMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('ed25519_private_key_b64')) {
      context.handle(
        _ed25519PrivateKeyB64Meta,
        ed25519PrivateKeyB64.isAcceptableOrUnknown(
          data['ed25519_private_key_b64']!,
          _ed25519PrivateKeyB64Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ed25519PrivateKeyB64Meta);
    }
    if (data.containsKey('ed25519_public_key_b64')) {
      context.handle(
        _ed25519PublicKeyB64Meta,
        ed25519PublicKeyB64.isAcceptableOrUnknown(
          data['ed25519_public_key_b64']!,
          _ed25519PublicKeyB64Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ed25519PublicKeyB64Meta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeviceIdentityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceIdentityRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      deviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_name'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      ed25519PrivateKeyB64: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ed25519_private_key_b64'],
      )!,
      ed25519PublicKeyB64: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ed25519_public_key_b64'],
      )!,
    );
  }

  @override
  $DeviceIdentitiesTable createAlias(String alias) {
    return $DeviceIdentitiesTable(attachedDatabase, alias);
  }
}

class DeviceIdentityRow extends DataClass
    implements Insertable<DeviceIdentityRow> {
  final String id;
  final String deviceId;
  final String deviceName;
  final String memberId;
  final String ed25519PrivateKeyB64;
  final String ed25519PublicKeyB64;
  const DeviceIdentityRow({
    required this.id,
    required this.deviceId,
    required this.deviceName,
    required this.memberId,
    required this.ed25519PrivateKeyB64,
    required this.ed25519PublicKeyB64,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_id'] = Variable<String>(deviceId);
    map['device_name'] = Variable<String>(deviceName);
    map['member_id'] = Variable<String>(memberId);
    map['ed25519_private_key_b64'] = Variable<String>(ed25519PrivateKeyB64);
    map['ed25519_public_key_b64'] = Variable<String>(ed25519PublicKeyB64);
    return map;
  }

  DeviceIdentitiesCompanion toCompanion(bool nullToAbsent) {
    return DeviceIdentitiesCompanion(
      id: Value(id),
      deviceId: Value(deviceId),
      deviceName: Value(deviceName),
      memberId: Value(memberId),
      ed25519PrivateKeyB64: Value(ed25519PrivateKeyB64),
      ed25519PublicKeyB64: Value(ed25519PublicKeyB64),
    );
  }

  factory DeviceIdentityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceIdentityRow(
      id: serializer.fromJson<String>(json['id']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      deviceName: serializer.fromJson<String>(json['deviceName']),
      memberId: serializer.fromJson<String>(json['memberId']),
      ed25519PrivateKeyB64: serializer.fromJson<String>(
        json['ed25519PrivateKeyB64'],
      ),
      ed25519PublicKeyB64: serializer.fromJson<String>(
        json['ed25519PublicKeyB64'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceId': serializer.toJson<String>(deviceId),
      'deviceName': serializer.toJson<String>(deviceName),
      'memberId': serializer.toJson<String>(memberId),
      'ed25519PrivateKeyB64': serializer.toJson<String>(ed25519PrivateKeyB64),
      'ed25519PublicKeyB64': serializer.toJson<String>(ed25519PublicKeyB64),
    };
  }

  DeviceIdentityRow copyWith({
    String? id,
    String? deviceId,
    String? deviceName,
    String? memberId,
    String? ed25519PrivateKeyB64,
    String? ed25519PublicKeyB64,
  }) => DeviceIdentityRow(
    id: id ?? this.id,
    deviceId: deviceId ?? this.deviceId,
    deviceName: deviceName ?? this.deviceName,
    memberId: memberId ?? this.memberId,
    ed25519PrivateKeyB64: ed25519PrivateKeyB64 ?? this.ed25519PrivateKeyB64,
    ed25519PublicKeyB64: ed25519PublicKeyB64 ?? this.ed25519PublicKeyB64,
  );
  DeviceIdentityRow copyWithCompanion(DeviceIdentitiesCompanion data) {
    return DeviceIdentityRow(
      id: data.id.present ? data.id.value : this.id,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      deviceName: data.deviceName.present
          ? data.deviceName.value
          : this.deviceName,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      ed25519PrivateKeyB64: data.ed25519PrivateKeyB64.present
          ? data.ed25519PrivateKeyB64.value
          : this.ed25519PrivateKeyB64,
      ed25519PublicKeyB64: data.ed25519PublicKeyB64.present
          ? data.ed25519PublicKeyB64.value
          : this.ed25519PublicKeyB64,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceIdentityRow(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('deviceName: $deviceName, ')
          ..write('memberId: $memberId, ')
          ..write('ed25519PrivateKeyB64: $ed25519PrivateKeyB64, ')
          ..write('ed25519PublicKeyB64: $ed25519PublicKeyB64')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deviceId,
    deviceName,
    memberId,
    ed25519PrivateKeyB64,
    ed25519PublicKeyB64,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceIdentityRow &&
          other.id == this.id &&
          other.deviceId == this.deviceId &&
          other.deviceName == this.deviceName &&
          other.memberId == this.memberId &&
          other.ed25519PrivateKeyB64 == this.ed25519PrivateKeyB64 &&
          other.ed25519PublicKeyB64 == this.ed25519PublicKeyB64);
}

class DeviceIdentitiesCompanion extends UpdateCompanion<DeviceIdentityRow> {
  final Value<String> id;
  final Value<String> deviceId;
  final Value<String> deviceName;
  final Value<String> memberId;
  final Value<String> ed25519PrivateKeyB64;
  final Value<String> ed25519PublicKeyB64;
  final Value<int> rowid;
  const DeviceIdentitiesCompanion({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.memberId = const Value.absent(),
    this.ed25519PrivateKeyB64 = const Value.absent(),
    this.ed25519PublicKeyB64 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeviceIdentitiesCompanion.insert({
    required String id,
    required String deviceId,
    required String deviceName,
    required String memberId,
    required String ed25519PrivateKeyB64,
    required String ed25519PublicKeyB64,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deviceId = Value(deviceId),
       deviceName = Value(deviceName),
       memberId = Value(memberId),
       ed25519PrivateKeyB64 = Value(ed25519PrivateKeyB64),
       ed25519PublicKeyB64 = Value(ed25519PublicKeyB64);
  static Insertable<DeviceIdentityRow> custom({
    Expression<String>? id,
    Expression<String>? deviceId,
    Expression<String>? deviceName,
    Expression<String>? memberId,
    Expression<String>? ed25519PrivateKeyB64,
    Expression<String>? ed25519PublicKeyB64,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceId != null) 'device_id': deviceId,
      if (deviceName != null) 'device_name': deviceName,
      if (memberId != null) 'member_id': memberId,
      if (ed25519PrivateKeyB64 != null)
        'ed25519_private_key_b64': ed25519PrivateKeyB64,
      if (ed25519PublicKeyB64 != null)
        'ed25519_public_key_b64': ed25519PublicKeyB64,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeviceIdentitiesCompanion copyWith({
    Value<String>? id,
    Value<String>? deviceId,
    Value<String>? deviceName,
    Value<String>? memberId,
    Value<String>? ed25519PrivateKeyB64,
    Value<String>? ed25519PublicKeyB64,
    Value<int>? rowid,
  }) {
    return DeviceIdentitiesCompanion(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      deviceName: deviceName ?? this.deviceName,
      memberId: memberId ?? this.memberId,
      ed25519PrivateKeyB64: ed25519PrivateKeyB64 ?? this.ed25519PrivateKeyB64,
      ed25519PublicKeyB64: ed25519PublicKeyB64 ?? this.ed25519PublicKeyB64,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (deviceName.present) {
      map['device_name'] = Variable<String>(deviceName.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (ed25519PrivateKeyB64.present) {
      map['ed25519_private_key_b64'] = Variable<String>(
        ed25519PrivateKeyB64.value,
      );
    }
    if (ed25519PublicKeyB64.present) {
      map['ed25519_public_key_b64'] = Variable<String>(
        ed25519PublicKeyB64.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceIdentitiesCompanion(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('deviceName: $deviceName, ')
          ..write('memberId: $memberId, ')
          ..write('ed25519PrivateKeyB64: $ed25519PrivateKeyB64, ')
          ..write('ed25519PublicKeyB64: $ed25519PublicKeyB64, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PairedDevicesTable extends PairedDevices
    with TableInfo<$PairedDevicesTable, PairedDeviceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PairedDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceNameMeta = const VerificationMeta(
    'deviceName',
  );
  @override
  late final GeneratedColumn<String> deviceName = GeneratedColumn<String>(
    'device_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publicKeyB64Meta = const VerificationMeta(
    'publicKeyB64',
  );
  @override
  late final GeneratedColumn<String> publicKeyB64 = GeneratedColumn<String>(
    'public_key_b64',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sharedSecretB64Meta = const VerificationMeta(
    'sharedSecretB64',
  );
  @override
  late final GeneratedColumn<String> sharedSecretB64 = GeneratedColumn<String>(
    'shared_secret_b64',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastIpMeta = const VerificationMeta('lastIp');
  @override
  late final GeneratedColumn<String> lastIp = GeneratedColumn<String>(
    'last_ip',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPortMeta = const VerificationMeta(
    'lastPort',
  );
  @override
  late final GeneratedColumn<int> lastPort = GeneratedColumn<int>(
    'last_port',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncedAtIsoMeta = const VerificationMeta(
    'lastSyncedAtIso',
  );
  @override
  late final GeneratedColumn<String> lastSyncedAtIso = GeneratedColumn<String>(
    'last_synced_at_iso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastKnownPeerVectorJsonMeta =
      const VerificationMeta('lastKnownPeerVectorJson');
  @override
  late final GeneratedColumn<String> lastKnownPeerVectorJson =
      GeneratedColumn<String>(
        'last_known_peer_vector_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    deviceName,
    memberId,
    publicKeyB64,
    sharedSecretB64,
    lastIp,
    lastPort,
    lastSyncedAtIso,
    lastKnownPeerVectorJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'paired_devices';
  @override
  VerificationContext validateIntegrity(
    Insertable<PairedDeviceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('device_name')) {
      context.handle(
        _deviceNameMeta,
        deviceName.isAcceptableOrUnknown(data['device_name']!, _deviceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceNameMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('public_key_b64')) {
      context.handle(
        _publicKeyB64Meta,
        publicKeyB64.isAcceptableOrUnknown(
          data['public_key_b64']!,
          _publicKeyB64Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publicKeyB64Meta);
    }
    if (data.containsKey('shared_secret_b64')) {
      context.handle(
        _sharedSecretB64Meta,
        sharedSecretB64.isAcceptableOrUnknown(
          data['shared_secret_b64']!,
          _sharedSecretB64Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sharedSecretB64Meta);
    }
    if (data.containsKey('last_ip')) {
      context.handle(
        _lastIpMeta,
        lastIp.isAcceptableOrUnknown(data['last_ip']!, _lastIpMeta),
      );
    }
    if (data.containsKey('last_port')) {
      context.handle(
        _lastPortMeta,
        lastPort.isAcceptableOrUnknown(data['last_port']!, _lastPortMeta),
      );
    }
    if (data.containsKey('last_synced_at_iso')) {
      context.handle(
        _lastSyncedAtIsoMeta,
        lastSyncedAtIso.isAcceptableOrUnknown(
          data['last_synced_at_iso']!,
          _lastSyncedAtIsoMeta,
        ),
      );
    }
    if (data.containsKey('last_known_peer_vector_json')) {
      context.handle(
        _lastKnownPeerVectorJsonMeta,
        lastKnownPeerVectorJson.isAcceptableOrUnknown(
          data['last_known_peer_vector_json']!,
          _lastKnownPeerVectorJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId};
  @override
  PairedDeviceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PairedDeviceRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      deviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_name'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      publicKeyB64: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}public_key_b64'],
      )!,
      sharedSecretB64: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shared_secret_b64'],
      )!,
      lastIp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_ip'],
      ),
      lastPort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_port'],
      ),
      lastSyncedAtIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_synced_at_iso'],
      ),
      lastKnownPeerVectorJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_known_peer_vector_json'],
      )!,
    );
  }

  @override
  $PairedDevicesTable createAlias(String alias) {
    return $PairedDevicesTable(attachedDatabase, alias);
  }
}

class PairedDeviceRow extends DataClass implements Insertable<PairedDeviceRow> {
  final String deviceId;
  final String deviceName;
  final String memberId;
  final String publicKeyB64;
  final String sharedSecretB64;
  final String? lastIp;
  final int? lastPort;
  final String? lastSyncedAtIso;
  final String lastKnownPeerVectorJson;
  const PairedDeviceRow({
    required this.deviceId,
    required this.deviceName,
    required this.memberId,
    required this.publicKeyB64,
    required this.sharedSecretB64,
    this.lastIp,
    this.lastPort,
    this.lastSyncedAtIso,
    required this.lastKnownPeerVectorJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['device_name'] = Variable<String>(deviceName);
    map['member_id'] = Variable<String>(memberId);
    map['public_key_b64'] = Variable<String>(publicKeyB64);
    map['shared_secret_b64'] = Variable<String>(sharedSecretB64);
    if (!nullToAbsent || lastIp != null) {
      map['last_ip'] = Variable<String>(lastIp);
    }
    if (!nullToAbsent || lastPort != null) {
      map['last_port'] = Variable<int>(lastPort);
    }
    if (!nullToAbsent || lastSyncedAtIso != null) {
      map['last_synced_at_iso'] = Variable<String>(lastSyncedAtIso);
    }
    map['last_known_peer_vector_json'] = Variable<String>(
      lastKnownPeerVectorJson,
    );
    return map;
  }

  PairedDevicesCompanion toCompanion(bool nullToAbsent) {
    return PairedDevicesCompanion(
      deviceId: Value(deviceId),
      deviceName: Value(deviceName),
      memberId: Value(memberId),
      publicKeyB64: Value(publicKeyB64),
      sharedSecretB64: Value(sharedSecretB64),
      lastIp: lastIp == null && nullToAbsent
          ? const Value.absent()
          : Value(lastIp),
      lastPort: lastPort == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPort),
      lastSyncedAtIso: lastSyncedAtIso == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAtIso),
      lastKnownPeerVectorJson: Value(lastKnownPeerVectorJson),
    );
  }

  factory PairedDeviceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PairedDeviceRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      deviceName: serializer.fromJson<String>(json['deviceName']),
      memberId: serializer.fromJson<String>(json['memberId']),
      publicKeyB64: serializer.fromJson<String>(json['publicKeyB64']),
      sharedSecretB64: serializer.fromJson<String>(json['sharedSecretB64']),
      lastIp: serializer.fromJson<String?>(json['lastIp']),
      lastPort: serializer.fromJson<int?>(json['lastPort']),
      lastSyncedAtIso: serializer.fromJson<String?>(json['lastSyncedAtIso']),
      lastKnownPeerVectorJson: serializer.fromJson<String>(
        json['lastKnownPeerVectorJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'deviceName': serializer.toJson<String>(deviceName),
      'memberId': serializer.toJson<String>(memberId),
      'publicKeyB64': serializer.toJson<String>(publicKeyB64),
      'sharedSecretB64': serializer.toJson<String>(sharedSecretB64),
      'lastIp': serializer.toJson<String?>(lastIp),
      'lastPort': serializer.toJson<int?>(lastPort),
      'lastSyncedAtIso': serializer.toJson<String?>(lastSyncedAtIso),
      'lastKnownPeerVectorJson': serializer.toJson<String>(
        lastKnownPeerVectorJson,
      ),
    };
  }

  PairedDeviceRow copyWith({
    String? deviceId,
    String? deviceName,
    String? memberId,
    String? publicKeyB64,
    String? sharedSecretB64,
    Value<String?> lastIp = const Value.absent(),
    Value<int?> lastPort = const Value.absent(),
    Value<String?> lastSyncedAtIso = const Value.absent(),
    String? lastKnownPeerVectorJson,
  }) => PairedDeviceRow(
    deviceId: deviceId ?? this.deviceId,
    deviceName: deviceName ?? this.deviceName,
    memberId: memberId ?? this.memberId,
    publicKeyB64: publicKeyB64 ?? this.publicKeyB64,
    sharedSecretB64: sharedSecretB64 ?? this.sharedSecretB64,
    lastIp: lastIp.present ? lastIp.value : this.lastIp,
    lastPort: lastPort.present ? lastPort.value : this.lastPort,
    lastSyncedAtIso: lastSyncedAtIso.present
        ? lastSyncedAtIso.value
        : this.lastSyncedAtIso,
    lastKnownPeerVectorJson:
        lastKnownPeerVectorJson ?? this.lastKnownPeerVectorJson,
  );
  PairedDeviceRow copyWithCompanion(PairedDevicesCompanion data) {
    return PairedDeviceRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      deviceName: data.deviceName.present
          ? data.deviceName.value
          : this.deviceName,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      publicKeyB64: data.publicKeyB64.present
          ? data.publicKeyB64.value
          : this.publicKeyB64,
      sharedSecretB64: data.sharedSecretB64.present
          ? data.sharedSecretB64.value
          : this.sharedSecretB64,
      lastIp: data.lastIp.present ? data.lastIp.value : this.lastIp,
      lastPort: data.lastPort.present ? data.lastPort.value : this.lastPort,
      lastSyncedAtIso: data.lastSyncedAtIso.present
          ? data.lastSyncedAtIso.value
          : this.lastSyncedAtIso,
      lastKnownPeerVectorJson: data.lastKnownPeerVectorJson.present
          ? data.lastKnownPeerVectorJson.value
          : this.lastKnownPeerVectorJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PairedDeviceRow(')
          ..write('deviceId: $deviceId, ')
          ..write('deviceName: $deviceName, ')
          ..write('memberId: $memberId, ')
          ..write('publicKeyB64: $publicKeyB64, ')
          ..write('sharedSecretB64: $sharedSecretB64, ')
          ..write('lastIp: $lastIp, ')
          ..write('lastPort: $lastPort, ')
          ..write('lastSyncedAtIso: $lastSyncedAtIso, ')
          ..write('lastKnownPeerVectorJson: $lastKnownPeerVectorJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    deviceId,
    deviceName,
    memberId,
    publicKeyB64,
    sharedSecretB64,
    lastIp,
    lastPort,
    lastSyncedAtIso,
    lastKnownPeerVectorJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PairedDeviceRow &&
          other.deviceId == this.deviceId &&
          other.deviceName == this.deviceName &&
          other.memberId == this.memberId &&
          other.publicKeyB64 == this.publicKeyB64 &&
          other.sharedSecretB64 == this.sharedSecretB64 &&
          other.lastIp == this.lastIp &&
          other.lastPort == this.lastPort &&
          other.lastSyncedAtIso == this.lastSyncedAtIso &&
          other.lastKnownPeerVectorJson == this.lastKnownPeerVectorJson);
}

class PairedDevicesCompanion extends UpdateCompanion<PairedDeviceRow> {
  final Value<String> deviceId;
  final Value<String> deviceName;
  final Value<String> memberId;
  final Value<String> publicKeyB64;
  final Value<String> sharedSecretB64;
  final Value<String?> lastIp;
  final Value<int?> lastPort;
  final Value<String?> lastSyncedAtIso;
  final Value<String> lastKnownPeerVectorJson;
  final Value<int> rowid;
  const PairedDevicesCompanion({
    this.deviceId = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.memberId = const Value.absent(),
    this.publicKeyB64 = const Value.absent(),
    this.sharedSecretB64 = const Value.absent(),
    this.lastIp = const Value.absent(),
    this.lastPort = const Value.absent(),
    this.lastSyncedAtIso = const Value.absent(),
    this.lastKnownPeerVectorJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PairedDevicesCompanion.insert({
    required String deviceId,
    required String deviceName,
    required String memberId,
    required String publicKeyB64,
    required String sharedSecretB64,
    this.lastIp = const Value.absent(),
    this.lastPort = const Value.absent(),
    this.lastSyncedAtIso = const Value.absent(),
    this.lastKnownPeerVectorJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       deviceName = Value(deviceName),
       memberId = Value(memberId),
       publicKeyB64 = Value(publicKeyB64),
       sharedSecretB64 = Value(sharedSecretB64);
  static Insertable<PairedDeviceRow> custom({
    Expression<String>? deviceId,
    Expression<String>? deviceName,
    Expression<String>? memberId,
    Expression<String>? publicKeyB64,
    Expression<String>? sharedSecretB64,
    Expression<String>? lastIp,
    Expression<int>? lastPort,
    Expression<String>? lastSyncedAtIso,
    Expression<String>? lastKnownPeerVectorJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (deviceName != null) 'device_name': deviceName,
      if (memberId != null) 'member_id': memberId,
      if (publicKeyB64 != null) 'public_key_b64': publicKeyB64,
      if (sharedSecretB64 != null) 'shared_secret_b64': sharedSecretB64,
      if (lastIp != null) 'last_ip': lastIp,
      if (lastPort != null) 'last_port': lastPort,
      if (lastSyncedAtIso != null) 'last_synced_at_iso': lastSyncedAtIso,
      if (lastKnownPeerVectorJson != null)
        'last_known_peer_vector_json': lastKnownPeerVectorJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PairedDevicesCompanion copyWith({
    Value<String>? deviceId,
    Value<String>? deviceName,
    Value<String>? memberId,
    Value<String>? publicKeyB64,
    Value<String>? sharedSecretB64,
    Value<String?>? lastIp,
    Value<int?>? lastPort,
    Value<String?>? lastSyncedAtIso,
    Value<String>? lastKnownPeerVectorJson,
    Value<int>? rowid,
  }) {
    return PairedDevicesCompanion(
      deviceId: deviceId ?? this.deviceId,
      deviceName: deviceName ?? this.deviceName,
      memberId: memberId ?? this.memberId,
      publicKeyB64: publicKeyB64 ?? this.publicKeyB64,
      sharedSecretB64: sharedSecretB64 ?? this.sharedSecretB64,
      lastIp: lastIp ?? this.lastIp,
      lastPort: lastPort ?? this.lastPort,
      lastSyncedAtIso: lastSyncedAtIso ?? this.lastSyncedAtIso,
      lastKnownPeerVectorJson:
          lastKnownPeerVectorJson ?? this.lastKnownPeerVectorJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (deviceName.present) {
      map['device_name'] = Variable<String>(deviceName.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (publicKeyB64.present) {
      map['public_key_b64'] = Variable<String>(publicKeyB64.value);
    }
    if (sharedSecretB64.present) {
      map['shared_secret_b64'] = Variable<String>(sharedSecretB64.value);
    }
    if (lastIp.present) {
      map['last_ip'] = Variable<String>(lastIp.value);
    }
    if (lastPort.present) {
      map['last_port'] = Variable<int>(lastPort.value);
    }
    if (lastSyncedAtIso.present) {
      map['last_synced_at_iso'] = Variable<String>(lastSyncedAtIso.value);
    }
    if (lastKnownPeerVectorJson.present) {
      map['last_known_peer_vector_json'] = Variable<String>(
        lastKnownPeerVectorJson.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PairedDevicesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('deviceName: $deviceName, ')
          ..write('memberId: $memberId, ')
          ..write('publicKeyB64: $publicKeyB64, ')
          ..write('sharedSecretB64: $sharedSecretB64, ')
          ..write('lastIp: $lastIp, ')
          ..write('lastPort: $lastPort, ')
          ..write('lastSyncedAtIso: $lastSyncedAtIso, ')
          ..write('lastKnownPeerVectorJson: $lastKnownPeerVectorJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOplogTable extends SyncOplog
    with TableInfo<$SyncOplogTable, SyncOplogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOplogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originDeviceIdMeta = const VerificationMeta(
    'originDeviceId',
  );
  @override
  late final GeneratedColumn<String> originDeviceId = GeneratedColumn<String>(
    'origin_device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originSeqMeta = const VerificationMeta(
    'originSeq',
  );
  @override
  late final GeneratedColumn<int> originSeq = GeneratedColumn<int>(
    'origin_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _senderMemberIdMeta = const VerificationMeta(
    'senderMemberId',
  );
  @override
  late final GeneratedColumn<String> senderMemberId = GeneratedColumn<String>(
    'sender_member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changeGroupIdMeta = const VerificationMeta(
    'changeGroupId',
  );
  @override
  late final GeneratedColumn<String> changeGroupId = GeneratedColumn<String>(
    'change_group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tableNameColMeta = const VerificationMeta(
    'tableNameCol',
  );
  @override
  late final GeneratedColumn<String> tableNameCol = GeneratedColumn<String>(
    'table_name_col',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<String> rowId = GeneratedColumn<String>(
    'row_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldNameMeta = const VerificationMeta(
    'fieldName',
  );
  @override
  late final GeneratedColumn<String> fieldName = GeneratedColumn<String>(
    'field_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueJsonMeta = const VerificationMeta(
    'valueJson',
  );
  @override
  late final GeneratedColumn<String> valueJson = GeneratedColumn<String>(
    'value_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    originDeviceId,
    originSeq,
    hlc,
    senderMemberId,
    changeGroupId,
    tableNameCol,
    rowId,
    fieldName,
    valueJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_oplog';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOplogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('origin_device_id')) {
      context.handle(
        _originDeviceIdMeta,
        originDeviceId.isAcceptableOrUnknown(
          data['origin_device_id']!,
          _originDeviceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originDeviceIdMeta);
    }
    if (data.containsKey('origin_seq')) {
      context.handle(
        _originSeqMeta,
        originSeq.isAcceptableOrUnknown(data['origin_seq']!, _originSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_originSeqMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('sender_member_id')) {
      context.handle(
        _senderMemberIdMeta,
        senderMemberId.isAcceptableOrUnknown(
          data['sender_member_id']!,
          _senderMemberIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_senderMemberIdMeta);
    }
    if (data.containsKey('change_group_id')) {
      context.handle(
        _changeGroupIdMeta,
        changeGroupId.isAcceptableOrUnknown(
          data['change_group_id']!,
          _changeGroupIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_changeGroupIdMeta);
    }
    if (data.containsKey('table_name_col')) {
      context.handle(
        _tableNameColMeta,
        tableNameCol.isAcceptableOrUnknown(
          data['table_name_col']!,
          _tableNameColMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tableNameColMeta);
    }
    if (data.containsKey('row_id')) {
      context.handle(
        _rowIdMeta,
        rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rowIdMeta);
    }
    if (data.containsKey('field_name')) {
      context.handle(
        _fieldNameMeta,
        fieldName.isAcceptableOrUnknown(data['field_name']!, _fieldNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldNameMeta);
    }
    if (data.containsKey('value_json')) {
      context.handle(
        _valueJsonMeta,
        valueJson.isAcceptableOrUnknown(data['value_json']!, _valueJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_valueJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncOplogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOplogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      originDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_device_id'],
      )!,
      originSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}origin_seq'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      senderMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sender_member_id'],
      )!,
      changeGroupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_group_id'],
      )!,
      tableNameCol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}table_name_col'],
      )!,
      rowId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}row_id'],
      )!,
      fieldName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_name'],
      )!,
      valueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_json'],
      )!,
    );
  }

  @override
  $SyncOplogTable createAlias(String alias) {
    return $SyncOplogTable(attachedDatabase, alias);
  }
}

class SyncOplogRow extends DataClass implements Insertable<SyncOplogRow> {
  final String id;
  final String originDeviceId;
  final int originSeq;
  final String hlc;
  final String senderMemberId;
  final String changeGroupId;
  final String tableNameCol;
  final String rowId;
  final String fieldName;
  final String valueJson;
  const SyncOplogRow({
    required this.id,
    required this.originDeviceId,
    required this.originSeq,
    required this.hlc,
    required this.senderMemberId,
    required this.changeGroupId,
    required this.tableNameCol,
    required this.rowId,
    required this.fieldName,
    required this.valueJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['origin_device_id'] = Variable<String>(originDeviceId);
    map['origin_seq'] = Variable<int>(originSeq);
    map['hlc'] = Variable<String>(hlc);
    map['sender_member_id'] = Variable<String>(senderMemberId);
    map['change_group_id'] = Variable<String>(changeGroupId);
    map['table_name_col'] = Variable<String>(tableNameCol);
    map['row_id'] = Variable<String>(rowId);
    map['field_name'] = Variable<String>(fieldName);
    map['value_json'] = Variable<String>(valueJson);
    return map;
  }

  SyncOplogCompanion toCompanion(bool nullToAbsent) {
    return SyncOplogCompanion(
      id: Value(id),
      originDeviceId: Value(originDeviceId),
      originSeq: Value(originSeq),
      hlc: Value(hlc),
      senderMemberId: Value(senderMemberId),
      changeGroupId: Value(changeGroupId),
      tableNameCol: Value(tableNameCol),
      rowId: Value(rowId),
      fieldName: Value(fieldName),
      valueJson: Value(valueJson),
    );
  }

  factory SyncOplogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOplogRow(
      id: serializer.fromJson<String>(json['id']),
      originDeviceId: serializer.fromJson<String>(json['originDeviceId']),
      originSeq: serializer.fromJson<int>(json['originSeq']),
      hlc: serializer.fromJson<String>(json['hlc']),
      senderMemberId: serializer.fromJson<String>(json['senderMemberId']),
      changeGroupId: serializer.fromJson<String>(json['changeGroupId']),
      tableNameCol: serializer.fromJson<String>(json['tableNameCol']),
      rowId: serializer.fromJson<String>(json['rowId']),
      fieldName: serializer.fromJson<String>(json['fieldName']),
      valueJson: serializer.fromJson<String>(json['valueJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'originDeviceId': serializer.toJson<String>(originDeviceId),
      'originSeq': serializer.toJson<int>(originSeq),
      'hlc': serializer.toJson<String>(hlc),
      'senderMemberId': serializer.toJson<String>(senderMemberId),
      'changeGroupId': serializer.toJson<String>(changeGroupId),
      'tableNameCol': serializer.toJson<String>(tableNameCol),
      'rowId': serializer.toJson<String>(rowId),
      'fieldName': serializer.toJson<String>(fieldName),
      'valueJson': serializer.toJson<String>(valueJson),
    };
  }

  SyncOplogRow copyWith({
    String? id,
    String? originDeviceId,
    int? originSeq,
    String? hlc,
    String? senderMemberId,
    String? changeGroupId,
    String? tableNameCol,
    String? rowId,
    String? fieldName,
    String? valueJson,
  }) => SyncOplogRow(
    id: id ?? this.id,
    originDeviceId: originDeviceId ?? this.originDeviceId,
    originSeq: originSeq ?? this.originSeq,
    hlc: hlc ?? this.hlc,
    senderMemberId: senderMemberId ?? this.senderMemberId,
    changeGroupId: changeGroupId ?? this.changeGroupId,
    tableNameCol: tableNameCol ?? this.tableNameCol,
    rowId: rowId ?? this.rowId,
    fieldName: fieldName ?? this.fieldName,
    valueJson: valueJson ?? this.valueJson,
  );
  SyncOplogRow copyWithCompanion(SyncOplogCompanion data) {
    return SyncOplogRow(
      id: data.id.present ? data.id.value : this.id,
      originDeviceId: data.originDeviceId.present
          ? data.originDeviceId.value
          : this.originDeviceId,
      originSeq: data.originSeq.present ? data.originSeq.value : this.originSeq,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      senderMemberId: data.senderMemberId.present
          ? data.senderMemberId.value
          : this.senderMemberId,
      changeGroupId: data.changeGroupId.present
          ? data.changeGroupId.value
          : this.changeGroupId,
      tableNameCol: data.tableNameCol.present
          ? data.tableNameCol.value
          : this.tableNameCol,
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      fieldName: data.fieldName.present ? data.fieldName.value : this.fieldName,
      valueJson: data.valueJson.present ? data.valueJson.value : this.valueJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOplogRow(')
          ..write('id: $id, ')
          ..write('originDeviceId: $originDeviceId, ')
          ..write('originSeq: $originSeq, ')
          ..write('hlc: $hlc, ')
          ..write('senderMemberId: $senderMemberId, ')
          ..write('changeGroupId: $changeGroupId, ')
          ..write('tableNameCol: $tableNameCol, ')
          ..write('rowId: $rowId, ')
          ..write('fieldName: $fieldName, ')
          ..write('valueJson: $valueJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    originDeviceId,
    originSeq,
    hlc,
    senderMemberId,
    changeGroupId,
    tableNameCol,
    rowId,
    fieldName,
    valueJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOplogRow &&
          other.id == this.id &&
          other.originDeviceId == this.originDeviceId &&
          other.originSeq == this.originSeq &&
          other.hlc == this.hlc &&
          other.senderMemberId == this.senderMemberId &&
          other.changeGroupId == this.changeGroupId &&
          other.tableNameCol == this.tableNameCol &&
          other.rowId == this.rowId &&
          other.fieldName == this.fieldName &&
          other.valueJson == this.valueJson);
}

class SyncOplogCompanion extends UpdateCompanion<SyncOplogRow> {
  final Value<String> id;
  final Value<String> originDeviceId;
  final Value<int> originSeq;
  final Value<String> hlc;
  final Value<String> senderMemberId;
  final Value<String> changeGroupId;
  final Value<String> tableNameCol;
  final Value<String> rowId;
  final Value<String> fieldName;
  final Value<String> valueJson;
  final Value<int> rowid;
  const SyncOplogCompanion({
    this.id = const Value.absent(),
    this.originDeviceId = const Value.absent(),
    this.originSeq = const Value.absent(),
    this.hlc = const Value.absent(),
    this.senderMemberId = const Value.absent(),
    this.changeGroupId = const Value.absent(),
    this.tableNameCol = const Value.absent(),
    this.rowId = const Value.absent(),
    this.fieldName = const Value.absent(),
    this.valueJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncOplogCompanion.insert({
    required String id,
    required String originDeviceId,
    required int originSeq,
    required String hlc,
    required String senderMemberId,
    required String changeGroupId,
    required String tableNameCol,
    required String rowId,
    required String fieldName,
    required String valueJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       originDeviceId = Value(originDeviceId),
       originSeq = Value(originSeq),
       hlc = Value(hlc),
       senderMemberId = Value(senderMemberId),
       changeGroupId = Value(changeGroupId),
       tableNameCol = Value(tableNameCol),
       rowId = Value(rowId),
       fieldName = Value(fieldName),
       valueJson = Value(valueJson);
  static Insertable<SyncOplogRow> custom({
    Expression<String>? id,
    Expression<String>? originDeviceId,
    Expression<int>? originSeq,
    Expression<String>? hlc,
    Expression<String>? senderMemberId,
    Expression<String>? changeGroupId,
    Expression<String>? tableNameCol,
    Expression<String>? rowId,
    Expression<String>? fieldName,
    Expression<String>? valueJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (originDeviceId != null) 'origin_device_id': originDeviceId,
      if (originSeq != null) 'origin_seq': originSeq,
      if (hlc != null) 'hlc': hlc,
      if (senderMemberId != null) 'sender_member_id': senderMemberId,
      if (changeGroupId != null) 'change_group_id': changeGroupId,
      if (tableNameCol != null) 'table_name_col': tableNameCol,
      if (rowId != null) 'row_id': rowId,
      if (fieldName != null) 'field_name': fieldName,
      if (valueJson != null) 'value_json': valueJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncOplogCompanion copyWith({
    Value<String>? id,
    Value<String>? originDeviceId,
    Value<int>? originSeq,
    Value<String>? hlc,
    Value<String>? senderMemberId,
    Value<String>? changeGroupId,
    Value<String>? tableNameCol,
    Value<String>? rowId,
    Value<String>? fieldName,
    Value<String>? valueJson,
    Value<int>? rowid,
  }) {
    return SyncOplogCompanion(
      id: id ?? this.id,
      originDeviceId: originDeviceId ?? this.originDeviceId,
      originSeq: originSeq ?? this.originSeq,
      hlc: hlc ?? this.hlc,
      senderMemberId: senderMemberId ?? this.senderMemberId,
      changeGroupId: changeGroupId ?? this.changeGroupId,
      tableNameCol: tableNameCol ?? this.tableNameCol,
      rowId: rowId ?? this.rowId,
      fieldName: fieldName ?? this.fieldName,
      valueJson: valueJson ?? this.valueJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (originDeviceId.present) {
      map['origin_device_id'] = Variable<String>(originDeviceId.value);
    }
    if (originSeq.present) {
      map['origin_seq'] = Variable<int>(originSeq.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (senderMemberId.present) {
      map['sender_member_id'] = Variable<String>(senderMemberId.value);
    }
    if (changeGroupId.present) {
      map['change_group_id'] = Variable<String>(changeGroupId.value);
    }
    if (tableNameCol.present) {
      map['table_name_col'] = Variable<String>(tableNameCol.value);
    }
    if (rowId.present) {
      map['row_id'] = Variable<String>(rowId.value);
    }
    if (fieldName.present) {
      map['field_name'] = Variable<String>(fieldName.value);
    }
    if (valueJson.present) {
      map['value_json'] = Variable<String>(valueJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOplogCompanion(')
          ..write('id: $id, ')
          ..write('originDeviceId: $originDeviceId, ')
          ..write('originSeq: $originSeq, ')
          ..write('hlc: $hlc, ')
          ..write('senderMemberId: $senderMemberId, ')
          ..write('changeGroupId: $changeGroupId, ')
          ..write('tableNameCol: $tableNameCol, ')
          ..write('rowId: $rowId, ')
          ..write('fieldName: $fieldName, ')
          ..write('valueJson: $valueJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncFieldClocksTable extends SyncFieldClocks
    with TableInfo<$SyncFieldClocksTable, SyncFieldClockRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncFieldClocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tableNameColMeta = const VerificationMeta(
    'tableNameCol',
  );
  @override
  late final GeneratedColumn<String> tableNameCol = GeneratedColumn<String>(
    'table_name_col',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<String> rowId = GeneratedColumn<String>(
    'row_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldNameMeta = const VerificationMeta(
    'fieldName',
  );
  @override
  late final GeneratedColumn<String> fieldName = GeneratedColumn<String>(
    'field_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueJsonMeta = const VerificationMeta(
    'valueJson',
  );
  @override
  late final GeneratedColumn<String> valueJson = GeneratedColumn<String>(
    'value_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    tableNameCol,
    rowId,
    fieldName,
    hlc,
    valueJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_field_clocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncFieldClockRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('table_name_col')) {
      context.handle(
        _tableNameColMeta,
        tableNameCol.isAcceptableOrUnknown(
          data['table_name_col']!,
          _tableNameColMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tableNameColMeta);
    }
    if (data.containsKey('row_id')) {
      context.handle(
        _rowIdMeta,
        rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rowIdMeta);
    }
    if (data.containsKey('field_name')) {
      context.handle(
        _fieldNameMeta,
        fieldName.isAcceptableOrUnknown(data['field_name']!, _fieldNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldNameMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('value_json')) {
      context.handle(
        _valueJsonMeta,
        valueJson.isAcceptableOrUnknown(data['value_json']!, _valueJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_valueJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tableNameCol, rowId, fieldName};
  @override
  SyncFieldClockRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncFieldClockRow(
      tableNameCol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}table_name_col'],
      )!,
      rowId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}row_id'],
      )!,
      fieldName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_name'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      valueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_json'],
      )!,
    );
  }

  @override
  $SyncFieldClocksTable createAlias(String alias) {
    return $SyncFieldClocksTable(attachedDatabase, alias);
  }
}

class SyncFieldClockRow extends DataClass
    implements Insertable<SyncFieldClockRow> {
  final String tableNameCol;
  final String rowId;
  final String fieldName;
  final String hlc;
  final String valueJson;
  const SyncFieldClockRow({
    required this.tableNameCol,
    required this.rowId,
    required this.fieldName,
    required this.hlc,
    required this.valueJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['table_name_col'] = Variable<String>(tableNameCol);
    map['row_id'] = Variable<String>(rowId);
    map['field_name'] = Variable<String>(fieldName);
    map['hlc'] = Variable<String>(hlc);
    map['value_json'] = Variable<String>(valueJson);
    return map;
  }

  SyncFieldClocksCompanion toCompanion(bool nullToAbsent) {
    return SyncFieldClocksCompanion(
      tableNameCol: Value(tableNameCol),
      rowId: Value(rowId),
      fieldName: Value(fieldName),
      hlc: Value(hlc),
      valueJson: Value(valueJson),
    );
  }

  factory SyncFieldClockRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncFieldClockRow(
      tableNameCol: serializer.fromJson<String>(json['tableNameCol']),
      rowId: serializer.fromJson<String>(json['rowId']),
      fieldName: serializer.fromJson<String>(json['fieldName']),
      hlc: serializer.fromJson<String>(json['hlc']),
      valueJson: serializer.fromJson<String>(json['valueJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tableNameCol': serializer.toJson<String>(tableNameCol),
      'rowId': serializer.toJson<String>(rowId),
      'fieldName': serializer.toJson<String>(fieldName),
      'hlc': serializer.toJson<String>(hlc),
      'valueJson': serializer.toJson<String>(valueJson),
    };
  }

  SyncFieldClockRow copyWith({
    String? tableNameCol,
    String? rowId,
    String? fieldName,
    String? hlc,
    String? valueJson,
  }) => SyncFieldClockRow(
    tableNameCol: tableNameCol ?? this.tableNameCol,
    rowId: rowId ?? this.rowId,
    fieldName: fieldName ?? this.fieldName,
    hlc: hlc ?? this.hlc,
    valueJson: valueJson ?? this.valueJson,
  );
  SyncFieldClockRow copyWithCompanion(SyncFieldClocksCompanion data) {
    return SyncFieldClockRow(
      tableNameCol: data.tableNameCol.present
          ? data.tableNameCol.value
          : this.tableNameCol,
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      fieldName: data.fieldName.present ? data.fieldName.value : this.fieldName,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      valueJson: data.valueJson.present ? data.valueJson.value : this.valueJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncFieldClockRow(')
          ..write('tableNameCol: $tableNameCol, ')
          ..write('rowId: $rowId, ')
          ..write('fieldName: $fieldName, ')
          ..write('hlc: $hlc, ')
          ..write('valueJson: $valueJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(tableNameCol, rowId, fieldName, hlc, valueJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncFieldClockRow &&
          other.tableNameCol == this.tableNameCol &&
          other.rowId == this.rowId &&
          other.fieldName == this.fieldName &&
          other.hlc == this.hlc &&
          other.valueJson == this.valueJson);
}

class SyncFieldClocksCompanion extends UpdateCompanion<SyncFieldClockRow> {
  final Value<String> tableNameCol;
  final Value<String> rowId;
  final Value<String> fieldName;
  final Value<String> hlc;
  final Value<String> valueJson;
  final Value<int> rowid;
  const SyncFieldClocksCompanion({
    this.tableNameCol = const Value.absent(),
    this.rowId = const Value.absent(),
    this.fieldName = const Value.absent(),
    this.hlc = const Value.absent(),
    this.valueJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncFieldClocksCompanion.insert({
    required String tableNameCol,
    required String rowId,
    required String fieldName,
    required String hlc,
    required String valueJson,
    this.rowid = const Value.absent(),
  }) : tableNameCol = Value(tableNameCol),
       rowId = Value(rowId),
       fieldName = Value(fieldName),
       hlc = Value(hlc),
       valueJson = Value(valueJson);
  static Insertable<SyncFieldClockRow> custom({
    Expression<String>? tableNameCol,
    Expression<String>? rowId,
    Expression<String>? fieldName,
    Expression<String>? hlc,
    Expression<String>? valueJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tableNameCol != null) 'table_name_col': tableNameCol,
      if (rowId != null) 'row_id': rowId,
      if (fieldName != null) 'field_name': fieldName,
      if (hlc != null) 'hlc': hlc,
      if (valueJson != null) 'value_json': valueJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncFieldClocksCompanion copyWith({
    Value<String>? tableNameCol,
    Value<String>? rowId,
    Value<String>? fieldName,
    Value<String>? hlc,
    Value<String>? valueJson,
    Value<int>? rowid,
  }) {
    return SyncFieldClocksCompanion(
      tableNameCol: tableNameCol ?? this.tableNameCol,
      rowId: rowId ?? this.rowId,
      fieldName: fieldName ?? this.fieldName,
      hlc: hlc ?? this.hlc,
      valueJson: valueJson ?? this.valueJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tableNameCol.present) {
      map['table_name_col'] = Variable<String>(tableNameCol.value);
    }
    if (rowId.present) {
      map['row_id'] = Variable<String>(rowId.value);
    }
    if (fieldName.present) {
      map['field_name'] = Variable<String>(fieldName.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (valueJson.present) {
      map['value_json'] = Variable<String>(valueJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncFieldClocksCompanion(')
          ..write('tableNameCol: $tableNameCol, ')
          ..write('rowId: $rowId, ')
          ..write('fieldName: $fieldName, ')
          ..write('hlc: $hlc, ')
          ..write('valueJson: $valueJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncWatermarksTable extends SyncWatermarks
    with TableInfo<$SyncWatermarksTable, SyncWatermarkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncWatermarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _originDeviceIdMeta = const VerificationMeta(
    'originDeviceId',
  );
  @override
  late final GeneratedColumn<String> originDeviceId = GeneratedColumn<String>(
    'origin_device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _highestOriginSeqMeta = const VerificationMeta(
    'highestOriginSeq',
  );
  @override
  late final GeneratedColumn<int> highestOriginSeq = GeneratedColumn<int>(
    'highest_origin_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [originDeviceId, highestOriginSeq];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_watermarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncWatermarkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('origin_device_id')) {
      context.handle(
        _originDeviceIdMeta,
        originDeviceId.isAcceptableOrUnknown(
          data['origin_device_id']!,
          _originDeviceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originDeviceIdMeta);
    }
    if (data.containsKey('highest_origin_seq')) {
      context.handle(
        _highestOriginSeqMeta,
        highestOriginSeq.isAcceptableOrUnknown(
          data['highest_origin_seq']!,
          _highestOriginSeqMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_highestOriginSeqMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {originDeviceId};
  @override
  SyncWatermarkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncWatermarkRow(
      originDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_device_id'],
      )!,
      highestOriginSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}highest_origin_seq'],
      )!,
    );
  }

  @override
  $SyncWatermarksTable createAlias(String alias) {
    return $SyncWatermarksTable(attachedDatabase, alias);
  }
}

class SyncWatermarkRow extends DataClass
    implements Insertable<SyncWatermarkRow> {
  final String originDeviceId;
  final int highestOriginSeq;
  const SyncWatermarkRow({
    required this.originDeviceId,
    required this.highestOriginSeq,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['origin_device_id'] = Variable<String>(originDeviceId);
    map['highest_origin_seq'] = Variable<int>(highestOriginSeq);
    return map;
  }

  SyncWatermarksCompanion toCompanion(bool nullToAbsent) {
    return SyncWatermarksCompanion(
      originDeviceId: Value(originDeviceId),
      highestOriginSeq: Value(highestOriginSeq),
    );
  }

  factory SyncWatermarkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncWatermarkRow(
      originDeviceId: serializer.fromJson<String>(json['originDeviceId']),
      highestOriginSeq: serializer.fromJson<int>(json['highestOriginSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'originDeviceId': serializer.toJson<String>(originDeviceId),
      'highestOriginSeq': serializer.toJson<int>(highestOriginSeq),
    };
  }

  SyncWatermarkRow copyWith({String? originDeviceId, int? highestOriginSeq}) =>
      SyncWatermarkRow(
        originDeviceId: originDeviceId ?? this.originDeviceId,
        highestOriginSeq: highestOriginSeq ?? this.highestOriginSeq,
      );
  SyncWatermarkRow copyWithCompanion(SyncWatermarksCompanion data) {
    return SyncWatermarkRow(
      originDeviceId: data.originDeviceId.present
          ? data.originDeviceId.value
          : this.originDeviceId,
      highestOriginSeq: data.highestOriginSeq.present
          ? data.highestOriginSeq.value
          : this.highestOriginSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncWatermarkRow(')
          ..write('originDeviceId: $originDeviceId, ')
          ..write('highestOriginSeq: $highestOriginSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(originDeviceId, highestOriginSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncWatermarkRow &&
          other.originDeviceId == this.originDeviceId &&
          other.highestOriginSeq == this.highestOriginSeq);
}

class SyncWatermarksCompanion extends UpdateCompanion<SyncWatermarkRow> {
  final Value<String> originDeviceId;
  final Value<int> highestOriginSeq;
  final Value<int> rowid;
  const SyncWatermarksCompanion({
    this.originDeviceId = const Value.absent(),
    this.highestOriginSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncWatermarksCompanion.insert({
    required String originDeviceId,
    required int highestOriginSeq,
    this.rowid = const Value.absent(),
  }) : originDeviceId = Value(originDeviceId),
       highestOriginSeq = Value(highestOriginSeq);
  static Insertable<SyncWatermarkRow> custom({
    Expression<String>? originDeviceId,
    Expression<int>? highestOriginSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (originDeviceId != null) 'origin_device_id': originDeviceId,
      if (highestOriginSeq != null) 'highest_origin_seq': highestOriginSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncWatermarksCompanion copyWith({
    Value<String>? originDeviceId,
    Value<int>? highestOriginSeq,
    Value<int>? rowid,
  }) {
    return SyncWatermarksCompanion(
      originDeviceId: originDeviceId ?? this.originDeviceId,
      highestOriginSeq: highestOriginSeq ?? this.highestOriginSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (originDeviceId.present) {
      map['origin_device_id'] = Variable<String>(originDeviceId.value);
    }
    if (highestOriginSeq.present) {
      map['highest_origin_seq'] = Variable<int>(highestOriginSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncWatermarksCompanion(')
          ..write('originDeviceId: $originDeviceId, ')
          ..write('highestOriginSeq: $highestOriginSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncConflictsTable extends SyncConflicts
    with TableInfo<$SyncConflictsTable, SyncConflictRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncConflictsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changeGroupIdMeta = const VerificationMeta(
    'changeGroupId',
  );
  @override
  late final GeneratedColumn<String> changeGroupId = GeneratedColumn<String>(
    'change_group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleCodeMeta = const VerificationMeta(
    'ruleCode',
  );
  @override
  late final GeneratedColumn<String> ruleCode = GeneratedColumn<String>(
    'rule_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtIsoMeta = const VerificationMeta(
    'createdAtIso',
  );
  @override
  late final GeneratedColumn<String> createdAtIso = GeneratedColumn<String>(
    'created_at_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resolvedMeta = const VerificationMeta(
    'resolved',
  );
  @override
  late final GeneratedColumn<bool> resolved = GeneratedColumn<bool>(
    'resolved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("resolved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    changeGroupId,
    ruleCode,
    description,
    payloadJson,
    createdAtIso,
    resolved,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_conflicts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncConflictRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('change_group_id')) {
      context.handle(
        _changeGroupIdMeta,
        changeGroupId.isAcceptableOrUnknown(
          data['change_group_id']!,
          _changeGroupIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_changeGroupIdMeta);
    }
    if (data.containsKey('rule_code')) {
      context.handle(
        _ruleCodeMeta,
        ruleCode.isAcceptableOrUnknown(data['rule_code']!, _ruleCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_ruleCodeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('created_at_iso')) {
      context.handle(
        _createdAtIsoMeta,
        createdAtIso.isAcceptableOrUnknown(
          data['created_at_iso']!,
          _createdAtIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtIsoMeta);
    }
    if (data.containsKey('resolved')) {
      context.handle(
        _resolvedMeta,
        resolved.isAcceptableOrUnknown(data['resolved']!, _resolvedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncConflictRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncConflictRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      changeGroupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_group_id'],
      )!,
      ruleCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      createdAtIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at_iso'],
      )!,
      resolved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}resolved'],
      )!,
    );
  }

  @override
  $SyncConflictsTable createAlias(String alias) {
    return $SyncConflictsTable(attachedDatabase, alias);
  }
}

class SyncConflictRow extends DataClass implements Insertable<SyncConflictRow> {
  final String id;
  final String changeGroupId;
  final String ruleCode;
  final String description;
  final String payloadJson;
  final String createdAtIso;
  final bool resolved;
  const SyncConflictRow({
    required this.id,
    required this.changeGroupId,
    required this.ruleCode,
    required this.description,
    required this.payloadJson,
    required this.createdAtIso,
    required this.resolved,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['change_group_id'] = Variable<String>(changeGroupId);
    map['rule_code'] = Variable<String>(ruleCode);
    map['description'] = Variable<String>(description);
    map['payload_json'] = Variable<String>(payloadJson);
    map['created_at_iso'] = Variable<String>(createdAtIso);
    map['resolved'] = Variable<bool>(resolved);
    return map;
  }

  SyncConflictsCompanion toCompanion(bool nullToAbsent) {
    return SyncConflictsCompanion(
      id: Value(id),
      changeGroupId: Value(changeGroupId),
      ruleCode: Value(ruleCode),
      description: Value(description),
      payloadJson: Value(payloadJson),
      createdAtIso: Value(createdAtIso),
      resolved: Value(resolved),
    );
  }

  factory SyncConflictRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncConflictRow(
      id: serializer.fromJson<String>(json['id']),
      changeGroupId: serializer.fromJson<String>(json['changeGroupId']),
      ruleCode: serializer.fromJson<String>(json['ruleCode']),
      description: serializer.fromJson<String>(json['description']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      createdAtIso: serializer.fromJson<String>(json['createdAtIso']),
      resolved: serializer.fromJson<bool>(json['resolved']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'changeGroupId': serializer.toJson<String>(changeGroupId),
      'ruleCode': serializer.toJson<String>(ruleCode),
      'description': serializer.toJson<String>(description),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'createdAtIso': serializer.toJson<String>(createdAtIso),
      'resolved': serializer.toJson<bool>(resolved),
    };
  }

  SyncConflictRow copyWith({
    String? id,
    String? changeGroupId,
    String? ruleCode,
    String? description,
    String? payloadJson,
    String? createdAtIso,
    bool? resolved,
  }) => SyncConflictRow(
    id: id ?? this.id,
    changeGroupId: changeGroupId ?? this.changeGroupId,
    ruleCode: ruleCode ?? this.ruleCode,
    description: description ?? this.description,
    payloadJson: payloadJson ?? this.payloadJson,
    createdAtIso: createdAtIso ?? this.createdAtIso,
    resolved: resolved ?? this.resolved,
  );
  SyncConflictRow copyWithCompanion(SyncConflictsCompanion data) {
    return SyncConflictRow(
      id: data.id.present ? data.id.value : this.id,
      changeGroupId: data.changeGroupId.present
          ? data.changeGroupId.value
          : this.changeGroupId,
      ruleCode: data.ruleCode.present ? data.ruleCode.value : this.ruleCode,
      description: data.description.present
          ? data.description.value
          : this.description,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      createdAtIso: data.createdAtIso.present
          ? data.createdAtIso.value
          : this.createdAtIso,
      resolved: data.resolved.present ? data.resolved.value : this.resolved,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncConflictRow(')
          ..write('id: $id, ')
          ..write('changeGroupId: $changeGroupId, ')
          ..write('ruleCode: $ruleCode, ')
          ..write('description: $description, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAtIso: $createdAtIso, ')
          ..write('resolved: $resolved')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    changeGroupId,
    ruleCode,
    description,
    payloadJson,
    createdAtIso,
    resolved,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncConflictRow &&
          other.id == this.id &&
          other.changeGroupId == this.changeGroupId &&
          other.ruleCode == this.ruleCode &&
          other.description == this.description &&
          other.payloadJson == this.payloadJson &&
          other.createdAtIso == this.createdAtIso &&
          other.resolved == this.resolved);
}

class SyncConflictsCompanion extends UpdateCompanion<SyncConflictRow> {
  final Value<String> id;
  final Value<String> changeGroupId;
  final Value<String> ruleCode;
  final Value<String> description;
  final Value<String> payloadJson;
  final Value<String> createdAtIso;
  final Value<bool> resolved;
  final Value<int> rowid;
  const SyncConflictsCompanion({
    this.id = const Value.absent(),
    this.changeGroupId = const Value.absent(),
    this.ruleCode = const Value.absent(),
    this.description = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.createdAtIso = const Value.absent(),
    this.resolved = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncConflictsCompanion.insert({
    required String id,
    required String changeGroupId,
    required String ruleCode,
    required String description,
    required String payloadJson,
    required String createdAtIso,
    this.resolved = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       changeGroupId = Value(changeGroupId),
       ruleCode = Value(ruleCode),
       description = Value(description),
       payloadJson = Value(payloadJson),
       createdAtIso = Value(createdAtIso);
  static Insertable<SyncConflictRow> custom({
    Expression<String>? id,
    Expression<String>? changeGroupId,
    Expression<String>? ruleCode,
    Expression<String>? description,
    Expression<String>? payloadJson,
    Expression<String>? createdAtIso,
    Expression<bool>? resolved,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (changeGroupId != null) 'change_group_id': changeGroupId,
      if (ruleCode != null) 'rule_code': ruleCode,
      if (description != null) 'description': description,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (createdAtIso != null) 'created_at_iso': createdAtIso,
      if (resolved != null) 'resolved': resolved,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncConflictsCompanion copyWith({
    Value<String>? id,
    Value<String>? changeGroupId,
    Value<String>? ruleCode,
    Value<String>? description,
    Value<String>? payloadJson,
    Value<String>? createdAtIso,
    Value<bool>? resolved,
    Value<int>? rowid,
  }) {
    return SyncConflictsCompanion(
      id: id ?? this.id,
      changeGroupId: changeGroupId ?? this.changeGroupId,
      ruleCode: ruleCode ?? this.ruleCode,
      description: description ?? this.description,
      payloadJson: payloadJson ?? this.payloadJson,
      createdAtIso: createdAtIso ?? this.createdAtIso,
      resolved: resolved ?? this.resolved,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (changeGroupId.present) {
      map['change_group_id'] = Variable<String>(changeGroupId.value);
    }
    if (ruleCode.present) {
      map['rule_code'] = Variable<String>(ruleCode.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (createdAtIso.present) {
      map['created_at_iso'] = Variable<String>(createdAtIso.value);
    }
    if (resolved.present) {
      map['resolved'] = Variable<bool>(resolved.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncConflictsCompanion(')
          ..write('id: $id, ')
          ..write('changeGroupId: $changeGroupId, ')
          ..write('ruleCode: $ruleCode, ')
          ..write('description: $description, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAtIso: $createdAtIso, ')
          ..write('resolved: $resolved, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertiesTable extends Properties
    with TableInfo<$PropertiesTable, PropertyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    address,
    notes,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'properties';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $PropertiesTable createAlias(String alias) {
    return $PropertiesTable(attachedDatabase, alias);
  }
}

class PropertyRow extends DataClass implements Insertable<PropertyRow> {
  final String id;
  final String name;
  final String address;
  final String notes;
  final bool isDeleted;
  final String updatedAtHlc;
  const PropertyRow({
    required this.id,
    required this.name,
    required this.address,
    required this.notes,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['address'] = Variable<String>(address);
    map['notes'] = Variable<String>(notes);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  PropertiesCompanion toCompanion(bool nullToAbsent) {
    return PropertiesCompanion(
      id: Value(id),
      name: Value(name),
      address: Value(address),
      notes: Value(notes),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory PropertyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String>(json['address']),
      notes: serializer.fromJson<String>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String>(address),
      'notes': serializer.toJson<String>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  PropertyRow copyWith({
    String? id,
    String? name,
    String? address,
    String? notes,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => PropertyRow(
    id: id ?? this.id,
    name: name ?? this.name,
    address: address ?? this.address,
    notes: notes ?? this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  PropertyRow copyWithCompanion(PropertiesCompanion data) {
    return PropertyRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, address, notes, isDeleted, updatedAtHlc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class PropertiesCompanion extends UpdateCompanion<PropertyRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> address;
  final Value<String> notes;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const PropertiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertiesCompanion.insert({
    required String id,
    required String name,
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<PropertyRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertiesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? address,
    Value<String>? notes,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return PropertiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UnitsTable extends Units with TableInfo<$UnitsTable, UnitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    label,
    notes,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'units';
  @override
  VerificationContext validateIntegrity(
    Insertable<UnitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UnitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UnitRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $UnitsTable createAlias(String alias) {
    return $UnitsTable(attachedDatabase, alias);
  }
}

class UnitRow extends DataClass implements Insertable<UnitRow> {
  final String id;
  final String propertyId;
  final String label;
  final String notes;
  final bool isDeleted;
  final String updatedAtHlc;
  const UnitRow({
    required this.id,
    required this.propertyId,
    required this.label,
    required this.notes,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['label'] = Variable<String>(label);
    map['notes'] = Variable<String>(notes);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  UnitsCompanion toCompanion(bool nullToAbsent) {
    return UnitsCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      label: Value(label),
      notes: Value(notes),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory UnitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UnitRow(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      label: serializer.fromJson<String>(json['label']),
      notes: serializer.fromJson<String>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'label': serializer.toJson<String>(label),
      'notes': serializer.toJson<String>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  UnitRow copyWith({
    String? id,
    String? propertyId,
    String? label,
    String? notes,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => UnitRow(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    label: label ?? this.label,
    notes: notes ?? this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  UnitRow copyWithCompanion(UnitsCompanion data) {
    return UnitRow(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      label: data.label.present ? data.label.value : this.label,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UnitRow(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('label: $label, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, propertyId, label, notes, isDeleted, updatedAtHlc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnitRow &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.label == this.label &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class UnitsCompanion extends UpdateCompanion<UnitRow> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> label;
  final Value<String> notes;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const UnitsCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.label = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UnitsCompanion.insert({
    required String id,
    required String propertyId,
    required String label,
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       label = Value(label),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<UnitRow> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? label,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (label != null) 'label': label,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UnitsCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? label,
    Value<String>? notes,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return UnitsCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      label: label ?? this.label,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnitsCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('label: $label, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TenantsTable extends Tenants with TableInfo<$TenantsTable, TenantRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TenantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    phone,
    notes,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tenants';
  @override
  VerificationContext validateIntegrity(
    Insertable<TenantRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TenantRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TenantRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $TenantsTable createAlias(String alias) {
    return $TenantsTable(attachedDatabase, alias);
  }
}

class TenantRow extends DataClass implements Insertable<TenantRow> {
  final String id;
  final String name;
  final String phone;
  final String notes;
  final bool isDeleted;
  final String updatedAtHlc;
  const TenantRow({
    required this.id,
    required this.name,
    required this.phone,
    required this.notes,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['phone'] = Variable<String>(phone);
    map['notes'] = Variable<String>(notes);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  TenantsCompanion toCompanion(bool nullToAbsent) {
    return TenantsCompanion(
      id: Value(id),
      name: Value(name),
      phone: Value(phone),
      notes: Value(notes),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory TenantRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TenantRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
      notes: serializer.fromJson<String>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String>(phone),
      'notes': serializer.toJson<String>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  TenantRow copyWith({
    String? id,
    String? name,
    String? phone,
    String? notes,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => TenantRow(
    id: id ?? this.id,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    notes: notes ?? this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  TenantRow copyWithCompanion(TenantsCompanion data) {
    return TenantRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TenantRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, phone, notes, isDeleted, updatedAtHlc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TenantRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class TenantsCompanion extends UpdateCompanion<TenantRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> phone;
  final Value<String> notes;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const TenantsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TenantsCompanion.insert({
    required String id,
    required String name,
    this.phone = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<TenantRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TenantsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? phone,
    Value<String>? notes,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return TenantsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TenantsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LeasesTable extends Leases with TableInfo<$LeasesTable, LeaseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LeasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitIdMeta = const VerificationMeta('unitId');
  @override
  late final GeneratedColumn<String> unitId = GeneratedColumn<String>(
    'unit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rentPaiseMeta = const VerificationMeta(
    'rentPaise',
  );
  @override
  late final GeneratedColumn<int> rentPaise = GeneratedColumn<int>(
    'rent_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDayMeta = const VerificationMeta('dueDay');
  @override
  late final GeneratedColumn<int> dueDay = GeneratedColumn<int>(
    'due_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _startDateIsoMeta = const VerificationMeta(
    'startDateIso',
  );
  @override
  late final GeneratedColumn<String> startDateIso = GeneratedColumn<String>(
    'start_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateIsoMeta = const VerificationMeta(
    'endDateIso',
  );
  @override
  late final GeneratedColumn<String> endDateIso = GeneratedColumn<String>(
    'end_date_iso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _depositAgreedPaiseMeta =
      const VerificationMeta('depositAgreedPaise');
  @override
  late final GeneratedColumn<int> depositAgreedPaise = GeneratedColumn<int>(
    'deposit_agreed_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    unitId,
    tenantId,
    rentPaise,
    dueDay,
    startDateIso,
    endDateIso,
    depositAgreedPaise,
    status,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'leases';
  @override
  VerificationContext validateIntegrity(
    Insertable<LeaseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('unit_id')) {
      context.handle(
        _unitIdMeta,
        unitId.isAcceptableOrUnknown(data['unit_id']!, _unitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_unitIdMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('rent_paise')) {
      context.handle(
        _rentPaiseMeta,
        rentPaise.isAcceptableOrUnknown(data['rent_paise']!, _rentPaiseMeta),
      );
    } else if (isInserting) {
      context.missing(_rentPaiseMeta);
    }
    if (data.containsKey('due_day')) {
      context.handle(
        _dueDayMeta,
        dueDay.isAcceptableOrUnknown(data['due_day']!, _dueDayMeta),
      );
    }
    if (data.containsKey('start_date_iso')) {
      context.handle(
        _startDateIsoMeta,
        startDateIso.isAcceptableOrUnknown(
          data['start_date_iso']!,
          _startDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startDateIsoMeta);
    }
    if (data.containsKey('end_date_iso')) {
      context.handle(
        _endDateIsoMeta,
        endDateIso.isAcceptableOrUnknown(
          data['end_date_iso']!,
          _endDateIsoMeta,
        ),
      );
    }
    if (data.containsKey('deposit_agreed_paise')) {
      context.handle(
        _depositAgreedPaiseMeta,
        depositAgreedPaise.isAcceptableOrUnknown(
          data['deposit_agreed_paise']!,
          _depositAgreedPaiseMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LeaseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LeaseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      unitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      rentPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rent_paise'],
      )!,
      dueDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_day'],
      )!,
      startDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date_iso'],
      )!,
      endDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date_iso'],
      ),
      depositAgreedPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deposit_agreed_paise'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $LeasesTable createAlias(String alias) {
    return $LeasesTable(attachedDatabase, alias);
  }
}

class LeaseRow extends DataClass implements Insertable<LeaseRow> {
  final String id;
  final String unitId;
  final String tenantId;
  final int rentPaise;
  final int dueDay;
  final String startDateIso;
  final String? endDateIso;
  final int depositAgreedPaise;
  final String status;
  final bool isDeleted;
  final String updatedAtHlc;
  const LeaseRow({
    required this.id,
    required this.unitId,
    required this.tenantId,
    required this.rentPaise,
    required this.dueDay,
    required this.startDateIso,
    this.endDateIso,
    required this.depositAgreedPaise,
    required this.status,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['unit_id'] = Variable<String>(unitId);
    map['tenant_id'] = Variable<String>(tenantId);
    map['rent_paise'] = Variable<int>(rentPaise);
    map['due_day'] = Variable<int>(dueDay);
    map['start_date_iso'] = Variable<String>(startDateIso);
    if (!nullToAbsent || endDateIso != null) {
      map['end_date_iso'] = Variable<String>(endDateIso);
    }
    map['deposit_agreed_paise'] = Variable<int>(depositAgreedPaise);
    map['status'] = Variable<String>(status);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  LeasesCompanion toCompanion(bool nullToAbsent) {
    return LeasesCompanion(
      id: Value(id),
      unitId: Value(unitId),
      tenantId: Value(tenantId),
      rentPaise: Value(rentPaise),
      dueDay: Value(dueDay),
      startDateIso: Value(startDateIso),
      endDateIso: endDateIso == null && nullToAbsent
          ? const Value.absent()
          : Value(endDateIso),
      depositAgreedPaise: Value(depositAgreedPaise),
      status: Value(status),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory LeaseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LeaseRow(
      id: serializer.fromJson<String>(json['id']),
      unitId: serializer.fromJson<String>(json['unitId']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      rentPaise: serializer.fromJson<int>(json['rentPaise']),
      dueDay: serializer.fromJson<int>(json['dueDay']),
      startDateIso: serializer.fromJson<String>(json['startDateIso']),
      endDateIso: serializer.fromJson<String?>(json['endDateIso']),
      depositAgreedPaise: serializer.fromJson<int>(json['depositAgreedPaise']),
      status: serializer.fromJson<String>(json['status']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'unitId': serializer.toJson<String>(unitId),
      'tenantId': serializer.toJson<String>(tenantId),
      'rentPaise': serializer.toJson<int>(rentPaise),
      'dueDay': serializer.toJson<int>(dueDay),
      'startDateIso': serializer.toJson<String>(startDateIso),
      'endDateIso': serializer.toJson<String?>(endDateIso),
      'depositAgreedPaise': serializer.toJson<int>(depositAgreedPaise),
      'status': serializer.toJson<String>(status),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  LeaseRow copyWith({
    String? id,
    String? unitId,
    String? tenantId,
    int? rentPaise,
    int? dueDay,
    String? startDateIso,
    Value<String?> endDateIso = const Value.absent(),
    int? depositAgreedPaise,
    String? status,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => LeaseRow(
    id: id ?? this.id,
    unitId: unitId ?? this.unitId,
    tenantId: tenantId ?? this.tenantId,
    rentPaise: rentPaise ?? this.rentPaise,
    dueDay: dueDay ?? this.dueDay,
    startDateIso: startDateIso ?? this.startDateIso,
    endDateIso: endDateIso.present ? endDateIso.value : this.endDateIso,
    depositAgreedPaise: depositAgreedPaise ?? this.depositAgreedPaise,
    status: status ?? this.status,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  LeaseRow copyWithCompanion(LeasesCompanion data) {
    return LeaseRow(
      id: data.id.present ? data.id.value : this.id,
      unitId: data.unitId.present ? data.unitId.value : this.unitId,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      rentPaise: data.rentPaise.present ? data.rentPaise.value : this.rentPaise,
      dueDay: data.dueDay.present ? data.dueDay.value : this.dueDay,
      startDateIso: data.startDateIso.present
          ? data.startDateIso.value
          : this.startDateIso,
      endDateIso: data.endDateIso.present
          ? data.endDateIso.value
          : this.endDateIso,
      depositAgreedPaise: data.depositAgreedPaise.present
          ? data.depositAgreedPaise.value
          : this.depositAgreedPaise,
      status: data.status.present ? data.status.value : this.status,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LeaseRow(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('tenantId: $tenantId, ')
          ..write('rentPaise: $rentPaise, ')
          ..write('dueDay: $dueDay, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('endDateIso: $endDateIso, ')
          ..write('depositAgreedPaise: $depositAgreedPaise, ')
          ..write('status: $status, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    unitId,
    tenantId,
    rentPaise,
    dueDay,
    startDateIso,
    endDateIso,
    depositAgreedPaise,
    status,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LeaseRow &&
          other.id == this.id &&
          other.unitId == this.unitId &&
          other.tenantId == this.tenantId &&
          other.rentPaise == this.rentPaise &&
          other.dueDay == this.dueDay &&
          other.startDateIso == this.startDateIso &&
          other.endDateIso == this.endDateIso &&
          other.depositAgreedPaise == this.depositAgreedPaise &&
          other.status == this.status &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class LeasesCompanion extends UpdateCompanion<LeaseRow> {
  final Value<String> id;
  final Value<String> unitId;
  final Value<String> tenantId;
  final Value<int> rentPaise;
  final Value<int> dueDay;
  final Value<String> startDateIso;
  final Value<String?> endDateIso;
  final Value<int> depositAgreedPaise;
  final Value<String> status;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const LeasesCompanion({
    this.id = const Value.absent(),
    this.unitId = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.rentPaise = const Value.absent(),
    this.dueDay = const Value.absent(),
    this.startDateIso = const Value.absent(),
    this.endDateIso = const Value.absent(),
    this.depositAgreedPaise = const Value.absent(),
    this.status = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LeasesCompanion.insert({
    required String id,
    required String unitId,
    required String tenantId,
    required int rentPaise,
    this.dueDay = const Value.absent(),
    required String startDateIso,
    this.endDateIso = const Value.absent(),
    this.depositAgreedPaise = const Value.absent(),
    this.status = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       unitId = Value(unitId),
       tenantId = Value(tenantId),
       rentPaise = Value(rentPaise),
       startDateIso = Value(startDateIso),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<LeaseRow> custom({
    Expression<String>? id,
    Expression<String>? unitId,
    Expression<String>? tenantId,
    Expression<int>? rentPaise,
    Expression<int>? dueDay,
    Expression<String>? startDateIso,
    Expression<String>? endDateIso,
    Expression<int>? depositAgreedPaise,
    Expression<String>? status,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unitId != null) 'unit_id': unitId,
      if (tenantId != null) 'tenant_id': tenantId,
      if (rentPaise != null) 'rent_paise': rentPaise,
      if (dueDay != null) 'due_day': dueDay,
      if (startDateIso != null) 'start_date_iso': startDateIso,
      if (endDateIso != null) 'end_date_iso': endDateIso,
      if (depositAgreedPaise != null)
        'deposit_agreed_paise': depositAgreedPaise,
      if (status != null) 'status': status,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LeasesCompanion copyWith({
    Value<String>? id,
    Value<String>? unitId,
    Value<String>? tenantId,
    Value<int>? rentPaise,
    Value<int>? dueDay,
    Value<String>? startDateIso,
    Value<String?>? endDateIso,
    Value<int>? depositAgreedPaise,
    Value<String>? status,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return LeasesCompanion(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
      tenantId: tenantId ?? this.tenantId,
      rentPaise: rentPaise ?? this.rentPaise,
      dueDay: dueDay ?? this.dueDay,
      startDateIso: startDateIso ?? this.startDateIso,
      endDateIso: endDateIso ?? this.endDateIso,
      depositAgreedPaise: depositAgreedPaise ?? this.depositAgreedPaise,
      status: status ?? this.status,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (unitId.present) {
      map['unit_id'] = Variable<String>(unitId.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (rentPaise.present) {
      map['rent_paise'] = Variable<int>(rentPaise.value);
    }
    if (dueDay.present) {
      map['due_day'] = Variable<int>(dueDay.value);
    }
    if (startDateIso.present) {
      map['start_date_iso'] = Variable<String>(startDateIso.value);
    }
    if (endDateIso.present) {
      map['end_date_iso'] = Variable<String>(endDateIso.value);
    }
    if (depositAgreedPaise.present) {
      map['deposit_agreed_paise'] = Variable<int>(depositAgreedPaise.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LeasesCompanion(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('tenantId: $tenantId, ')
          ..write('rentPaise: $rentPaise, ')
          ..write('dueDay: $dueDay, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('endDateIso: $endDateIso, ')
          ..write('depositAgreedPaise: $depositAgreedPaise, ')
          ..write('status: $status, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RentChargesTable extends RentCharges
    with TableInfo<$RentChargesTable, RentChargeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RentChargesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _leaseIdMeta = const VerificationMeta(
    'leaseId',
  );
  @override
  late final GeneratedColumn<String> leaseId = GeneratedColumn<String>(
    'lease_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthKeyMeta = const VerificationMeta(
    'monthKey',
  );
  @override
  late final GeneratedColumn<String> monthKey = GeneratedColumn<String>(
    'month_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateIsoMeta = const VerificationMeta(
    'dueDateIso',
  );
  @override
  late final GeneratedColumn<String> dueDateIso = GeneratedColumn<String>(
    'due_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    leaseId,
    monthKey,
    dueDateIso,
    amountPaise,
    status,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rent_charges';
  @override
  VerificationContext validateIntegrity(
    Insertable<RentChargeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lease_id')) {
      context.handle(
        _leaseIdMeta,
        leaseId.isAcceptableOrUnknown(data['lease_id']!, _leaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_leaseIdMeta);
    }
    if (data.containsKey('month_key')) {
      context.handle(
        _monthKeyMeta,
        monthKey.isAcceptableOrUnknown(data['month_key']!, _monthKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_monthKeyMeta);
    }
    if (data.containsKey('due_date_iso')) {
      context.handle(
        _dueDateIsoMeta,
        dueDateIso.isAcceptableOrUnknown(
          data['due_date_iso']!,
          _dueDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dueDateIsoMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RentChargeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RentChargeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      leaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lease_id'],
      )!,
      monthKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month_key'],
      )!,
      dueDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date_iso'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $RentChargesTable createAlias(String alias) {
    return $RentChargesTable(attachedDatabase, alias);
  }
}

class RentChargeRow extends DataClass implements Insertable<RentChargeRow> {
  final String id;
  final String leaseId;
  final String monthKey;
  final String dueDateIso;
  final int amountPaise;
  final String status;
  final bool isDeleted;
  final String updatedAtHlc;
  const RentChargeRow({
    required this.id,
    required this.leaseId,
    required this.monthKey,
    required this.dueDateIso,
    required this.amountPaise,
    required this.status,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lease_id'] = Variable<String>(leaseId);
    map['month_key'] = Variable<String>(monthKey);
    map['due_date_iso'] = Variable<String>(dueDateIso);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['status'] = Variable<String>(status);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  RentChargesCompanion toCompanion(bool nullToAbsent) {
    return RentChargesCompanion(
      id: Value(id),
      leaseId: Value(leaseId),
      monthKey: Value(monthKey),
      dueDateIso: Value(dueDateIso),
      amountPaise: Value(amountPaise),
      status: Value(status),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory RentChargeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RentChargeRow(
      id: serializer.fromJson<String>(json['id']),
      leaseId: serializer.fromJson<String>(json['leaseId']),
      monthKey: serializer.fromJson<String>(json['monthKey']),
      dueDateIso: serializer.fromJson<String>(json['dueDateIso']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      status: serializer.fromJson<String>(json['status']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'leaseId': serializer.toJson<String>(leaseId),
      'monthKey': serializer.toJson<String>(monthKey),
      'dueDateIso': serializer.toJson<String>(dueDateIso),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'status': serializer.toJson<String>(status),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  RentChargeRow copyWith({
    String? id,
    String? leaseId,
    String? monthKey,
    String? dueDateIso,
    int? amountPaise,
    String? status,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => RentChargeRow(
    id: id ?? this.id,
    leaseId: leaseId ?? this.leaseId,
    monthKey: monthKey ?? this.monthKey,
    dueDateIso: dueDateIso ?? this.dueDateIso,
    amountPaise: amountPaise ?? this.amountPaise,
    status: status ?? this.status,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  RentChargeRow copyWithCompanion(RentChargesCompanion data) {
    return RentChargeRow(
      id: data.id.present ? data.id.value : this.id,
      leaseId: data.leaseId.present ? data.leaseId.value : this.leaseId,
      monthKey: data.monthKey.present ? data.monthKey.value : this.monthKey,
      dueDateIso: data.dueDateIso.present
          ? data.dueDateIso.value
          : this.dueDateIso,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      status: data.status.present ? data.status.value : this.status,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RentChargeRow(')
          ..write('id: $id, ')
          ..write('leaseId: $leaseId, ')
          ..write('monthKey: $monthKey, ')
          ..write('dueDateIso: $dueDateIso, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('status: $status, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    leaseId,
    monthKey,
    dueDateIso,
    amountPaise,
    status,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RentChargeRow &&
          other.id == this.id &&
          other.leaseId == this.leaseId &&
          other.monthKey == this.monthKey &&
          other.dueDateIso == this.dueDateIso &&
          other.amountPaise == this.amountPaise &&
          other.status == this.status &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class RentChargesCompanion extends UpdateCompanion<RentChargeRow> {
  final Value<String> id;
  final Value<String> leaseId;
  final Value<String> monthKey;
  final Value<String> dueDateIso;
  final Value<int> amountPaise;
  final Value<String> status;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const RentChargesCompanion({
    this.id = const Value.absent(),
    this.leaseId = const Value.absent(),
    this.monthKey = const Value.absent(),
    this.dueDateIso = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.status = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RentChargesCompanion.insert({
    required String id,
    required String leaseId,
    required String monthKey,
    required String dueDateIso,
    required int amountPaise,
    required String status,
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       leaseId = Value(leaseId),
       monthKey = Value(monthKey),
       dueDateIso = Value(dueDateIso),
       amountPaise = Value(amountPaise),
       status = Value(status),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<RentChargeRow> custom({
    Expression<String>? id,
    Expression<String>? leaseId,
    Expression<String>? monthKey,
    Expression<String>? dueDateIso,
    Expression<int>? amountPaise,
    Expression<String>? status,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (leaseId != null) 'lease_id': leaseId,
      if (monthKey != null) 'month_key': monthKey,
      if (dueDateIso != null) 'due_date_iso': dueDateIso,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (status != null) 'status': status,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RentChargesCompanion copyWith({
    Value<String>? id,
    Value<String>? leaseId,
    Value<String>? monthKey,
    Value<String>? dueDateIso,
    Value<int>? amountPaise,
    Value<String>? status,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return RentChargesCompanion(
      id: id ?? this.id,
      leaseId: leaseId ?? this.leaseId,
      monthKey: monthKey ?? this.monthKey,
      dueDateIso: dueDateIso ?? this.dueDateIso,
      amountPaise: amountPaise ?? this.amountPaise,
      status: status ?? this.status,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (leaseId.present) {
      map['lease_id'] = Variable<String>(leaseId.value);
    }
    if (monthKey.present) {
      map['month_key'] = Variable<String>(monthKey.value);
    }
    if (dueDateIso.present) {
      map['due_date_iso'] = Variable<String>(dueDateIso.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RentChargesCompanion(')
          ..write('id: $id, ')
          ..write('leaseId: $leaseId, ')
          ..write('monthKey: $monthKey, ')
          ..write('dueDateIso: $dueDateIso, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('status: $status, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RentPaymentsTable extends RentPayments
    with TableInfo<$RentPaymentsTable, RentPaymentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RentPaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _leaseIdMeta = const VerificationMeta(
    'leaseId',
  );
  @override
  late final GeneratedColumn<String> leaseId = GeneratedColumn<String>(
    'lease_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('upi'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _linkedFinanceTxnIdMeta =
      const VerificationMeta('linkedFinanceTxnId');
  @override
  late final GeneratedColumn<String> linkedFinanceTxnId =
      GeneratedColumn<String>(
        'linked_finance_txn_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isVoidMeta = const VerificationMeta('isVoid');
  @override
  late final GeneratedColumn<bool> isVoid = GeneratedColumn<bool>(
    'is_void',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_void" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdByMemberIdMeta = const VerificationMeta(
    'createdByMemberId',
  );
  @override
  late final GeneratedColumn<String> createdByMemberId =
      GeneratedColumn<String>(
        'created_by_member_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _updatedByMemberIdMeta = const VerificationMeta(
    'updatedByMemberId',
  );
  @override
  late final GeneratedColumn<String> updatedByMemberId =
      GeneratedColumn<String>(
        'updated_by_member_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    leaseId,
    tenantId,
    amountPaise,
    dateIso,
    accountId,
    paymentMethod,
    note,
    linkedFinanceTxnId,
    isVoid,
    isDeleted,
    createdByMemberId,
    updatedByMemberId,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rent_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<RentPaymentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lease_id')) {
      context.handle(
        _leaseIdMeta,
        leaseId.isAcceptableOrUnknown(data['lease_id']!, _leaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_leaseIdMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('linked_finance_txn_id')) {
      context.handle(
        _linkedFinanceTxnIdMeta,
        linkedFinanceTxnId.isAcceptableOrUnknown(
          data['linked_finance_txn_id']!,
          _linkedFinanceTxnIdMeta,
        ),
      );
    }
    if (data.containsKey('is_void')) {
      context.handle(
        _isVoidMeta,
        isVoid.isAcceptableOrUnknown(data['is_void']!, _isVoidMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_by_member_id')) {
      context.handle(
        _createdByMemberIdMeta,
        createdByMemberId.isAcceptableOrUnknown(
          data['created_by_member_id']!,
          _createdByMemberIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByMemberIdMeta);
    }
    if (data.containsKey('updated_by_member_id')) {
      context.handle(
        _updatedByMemberIdMeta,
        updatedByMemberId.isAcceptableOrUnknown(
          data['updated_by_member_id']!,
          _updatedByMemberIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedByMemberIdMeta);
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RentPaymentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RentPaymentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      leaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lease_id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      linkedFinanceTxnId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_finance_txn_id'],
      ),
      isVoid: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_void'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdByMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_member_id'],
      )!,
      updatedByMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by_member_id'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $RentPaymentsTable createAlias(String alias) {
    return $RentPaymentsTable(attachedDatabase, alias);
  }
}

class RentPaymentRow extends DataClass implements Insertable<RentPaymentRow> {
  final String id;
  final String leaseId;
  final String tenantId;
  final int amountPaise;
  final String dateIso;
  final String accountId;
  final String paymentMethod;
  final String note;
  final String? linkedFinanceTxnId;
  final bool isVoid;
  final bool isDeleted;
  final String createdByMemberId;
  final String updatedByMemberId;
  final String updatedAtHlc;
  const RentPaymentRow({
    required this.id,
    required this.leaseId,
    required this.tenantId,
    required this.amountPaise,
    required this.dateIso,
    required this.accountId,
    required this.paymentMethod,
    required this.note,
    this.linkedFinanceTxnId,
    required this.isVoid,
    required this.isDeleted,
    required this.createdByMemberId,
    required this.updatedByMemberId,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lease_id'] = Variable<String>(leaseId);
    map['tenant_id'] = Variable<String>(tenantId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['date_iso'] = Variable<String>(dateIso);
    map['account_id'] = Variable<String>(accountId);
    map['payment_method'] = Variable<String>(paymentMethod);
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || linkedFinanceTxnId != null) {
      map['linked_finance_txn_id'] = Variable<String>(linkedFinanceTxnId);
    }
    map['is_void'] = Variable<bool>(isVoid);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_by_member_id'] = Variable<String>(createdByMemberId);
    map['updated_by_member_id'] = Variable<String>(updatedByMemberId);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  RentPaymentsCompanion toCompanion(bool nullToAbsent) {
    return RentPaymentsCompanion(
      id: Value(id),
      leaseId: Value(leaseId),
      tenantId: Value(tenantId),
      amountPaise: Value(amountPaise),
      dateIso: Value(dateIso),
      accountId: Value(accountId),
      paymentMethod: Value(paymentMethod),
      note: Value(note),
      linkedFinanceTxnId: linkedFinanceTxnId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedFinanceTxnId),
      isVoid: Value(isVoid),
      isDeleted: Value(isDeleted),
      createdByMemberId: Value(createdByMemberId),
      updatedByMemberId: Value(updatedByMemberId),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory RentPaymentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RentPaymentRow(
      id: serializer.fromJson<String>(json['id']),
      leaseId: serializer.fromJson<String>(json['leaseId']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      accountId: serializer.fromJson<String>(json['accountId']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      note: serializer.fromJson<String>(json['note']),
      linkedFinanceTxnId: serializer.fromJson<String?>(
        json['linkedFinanceTxnId'],
      ),
      isVoid: serializer.fromJson<bool>(json['isVoid']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdByMemberId: serializer.fromJson<String>(json['createdByMemberId']),
      updatedByMemberId: serializer.fromJson<String>(json['updatedByMemberId']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'leaseId': serializer.toJson<String>(leaseId),
      'tenantId': serializer.toJson<String>(tenantId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'dateIso': serializer.toJson<String>(dateIso),
      'accountId': serializer.toJson<String>(accountId),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'note': serializer.toJson<String>(note),
      'linkedFinanceTxnId': serializer.toJson<String?>(linkedFinanceTxnId),
      'isVoid': serializer.toJson<bool>(isVoid),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdByMemberId': serializer.toJson<String>(createdByMemberId),
      'updatedByMemberId': serializer.toJson<String>(updatedByMemberId),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  RentPaymentRow copyWith({
    String? id,
    String? leaseId,
    String? tenantId,
    int? amountPaise,
    String? dateIso,
    String? accountId,
    String? paymentMethod,
    String? note,
    Value<String?> linkedFinanceTxnId = const Value.absent(),
    bool? isVoid,
    bool? isDeleted,
    String? createdByMemberId,
    String? updatedByMemberId,
    String? updatedAtHlc,
  }) => RentPaymentRow(
    id: id ?? this.id,
    leaseId: leaseId ?? this.leaseId,
    tenantId: tenantId ?? this.tenantId,
    amountPaise: amountPaise ?? this.amountPaise,
    dateIso: dateIso ?? this.dateIso,
    accountId: accountId ?? this.accountId,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    note: note ?? this.note,
    linkedFinanceTxnId: linkedFinanceTxnId.present
        ? linkedFinanceTxnId.value
        : this.linkedFinanceTxnId,
    isVoid: isVoid ?? this.isVoid,
    isDeleted: isDeleted ?? this.isDeleted,
    createdByMemberId: createdByMemberId ?? this.createdByMemberId,
    updatedByMemberId: updatedByMemberId ?? this.updatedByMemberId,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  RentPaymentRow copyWithCompanion(RentPaymentsCompanion data) {
    return RentPaymentRow(
      id: data.id.present ? data.id.value : this.id,
      leaseId: data.leaseId.present ? data.leaseId.value : this.leaseId,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      note: data.note.present ? data.note.value : this.note,
      linkedFinanceTxnId: data.linkedFinanceTxnId.present
          ? data.linkedFinanceTxnId.value
          : this.linkedFinanceTxnId,
      isVoid: data.isVoid.present ? data.isVoid.value : this.isVoid,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdByMemberId: data.createdByMemberId.present
          ? data.createdByMemberId.value
          : this.createdByMemberId,
      updatedByMemberId: data.updatedByMemberId.present
          ? data.updatedByMemberId.value
          : this.updatedByMemberId,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RentPaymentRow(')
          ..write('id: $id, ')
          ..write('leaseId: $leaseId, ')
          ..write('tenantId: $tenantId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('dateIso: $dateIso, ')
          ..write('accountId: $accountId, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('linkedFinanceTxnId: $linkedFinanceTxnId, ')
          ..write('isVoid: $isVoid, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('updatedByMemberId: $updatedByMemberId, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    leaseId,
    tenantId,
    amountPaise,
    dateIso,
    accountId,
    paymentMethod,
    note,
    linkedFinanceTxnId,
    isVoid,
    isDeleted,
    createdByMemberId,
    updatedByMemberId,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RentPaymentRow &&
          other.id == this.id &&
          other.leaseId == this.leaseId &&
          other.tenantId == this.tenantId &&
          other.amountPaise == this.amountPaise &&
          other.dateIso == this.dateIso &&
          other.accountId == this.accountId &&
          other.paymentMethod == this.paymentMethod &&
          other.note == this.note &&
          other.linkedFinanceTxnId == this.linkedFinanceTxnId &&
          other.isVoid == this.isVoid &&
          other.isDeleted == this.isDeleted &&
          other.createdByMemberId == this.createdByMemberId &&
          other.updatedByMemberId == this.updatedByMemberId &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class RentPaymentsCompanion extends UpdateCompanion<RentPaymentRow> {
  final Value<String> id;
  final Value<String> leaseId;
  final Value<String> tenantId;
  final Value<int> amountPaise;
  final Value<String> dateIso;
  final Value<String> accountId;
  final Value<String> paymentMethod;
  final Value<String> note;
  final Value<String?> linkedFinanceTxnId;
  final Value<bool> isVoid;
  final Value<bool> isDeleted;
  final Value<String> createdByMemberId;
  final Value<String> updatedByMemberId;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const RentPaymentsCompanion({
    this.id = const Value.absent(),
    this.leaseId = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.accountId = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.note = const Value.absent(),
    this.linkedFinanceTxnId = const Value.absent(),
    this.isVoid = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdByMemberId = const Value.absent(),
    this.updatedByMemberId = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RentPaymentsCompanion.insert({
    required String id,
    required String leaseId,
    required String tenantId,
    required int amountPaise,
    required String dateIso,
    required String accountId,
    this.paymentMethod = const Value.absent(),
    this.note = const Value.absent(),
    this.linkedFinanceTxnId = const Value.absent(),
    this.isVoid = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String createdByMemberId,
    required String updatedByMemberId,
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       leaseId = Value(leaseId),
       tenantId = Value(tenantId),
       amountPaise = Value(amountPaise),
       dateIso = Value(dateIso),
       accountId = Value(accountId),
       createdByMemberId = Value(createdByMemberId),
       updatedByMemberId = Value(updatedByMemberId),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<RentPaymentRow> custom({
    Expression<String>? id,
    Expression<String>? leaseId,
    Expression<String>? tenantId,
    Expression<int>? amountPaise,
    Expression<String>? dateIso,
    Expression<String>? accountId,
    Expression<String>? paymentMethod,
    Expression<String>? note,
    Expression<String>? linkedFinanceTxnId,
    Expression<bool>? isVoid,
    Expression<bool>? isDeleted,
    Expression<String>? createdByMemberId,
    Expression<String>? updatedByMemberId,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (leaseId != null) 'lease_id': leaseId,
      if (tenantId != null) 'tenant_id': tenantId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (dateIso != null) 'date_iso': dateIso,
      if (accountId != null) 'account_id': accountId,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (note != null) 'note': note,
      if (linkedFinanceTxnId != null)
        'linked_finance_txn_id': linkedFinanceTxnId,
      if (isVoid != null) 'is_void': isVoid,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdByMemberId != null) 'created_by_member_id': createdByMemberId,
      if (updatedByMemberId != null) 'updated_by_member_id': updatedByMemberId,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RentPaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? leaseId,
    Value<String>? tenantId,
    Value<int>? amountPaise,
    Value<String>? dateIso,
    Value<String>? accountId,
    Value<String>? paymentMethod,
    Value<String>? note,
    Value<String?>? linkedFinanceTxnId,
    Value<bool>? isVoid,
    Value<bool>? isDeleted,
    Value<String>? createdByMemberId,
    Value<String>? updatedByMemberId,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return RentPaymentsCompanion(
      id: id ?? this.id,
      leaseId: leaseId ?? this.leaseId,
      tenantId: tenantId ?? this.tenantId,
      amountPaise: amountPaise ?? this.amountPaise,
      dateIso: dateIso ?? this.dateIso,
      accountId: accountId ?? this.accountId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      note: note ?? this.note,
      linkedFinanceTxnId: linkedFinanceTxnId ?? this.linkedFinanceTxnId,
      isVoid: isVoid ?? this.isVoid,
      isDeleted: isDeleted ?? this.isDeleted,
      createdByMemberId: createdByMemberId ?? this.createdByMemberId,
      updatedByMemberId: updatedByMemberId ?? this.updatedByMemberId,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (leaseId.present) {
      map['lease_id'] = Variable<String>(leaseId.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (linkedFinanceTxnId.present) {
      map['linked_finance_txn_id'] = Variable<String>(linkedFinanceTxnId.value);
    }
    if (isVoid.present) {
      map['is_void'] = Variable<bool>(isVoid.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdByMemberId.present) {
      map['created_by_member_id'] = Variable<String>(createdByMemberId.value);
    }
    if (updatedByMemberId.present) {
      map['updated_by_member_id'] = Variable<String>(updatedByMemberId.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RentPaymentsCompanion(')
          ..write('id: $id, ')
          ..write('leaseId: $leaseId, ')
          ..write('tenantId: $tenantId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('dateIso: $dateIso, ')
          ..write('accountId: $accountId, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('note: $note, ')
          ..write('linkedFinanceTxnId: $linkedFinanceTxnId, ')
          ..write('isVoid: $isVoid, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdByMemberId: $createdByMemberId, ')
          ..write('updatedByMemberId: $updatedByMemberId, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RentAllocationsTable extends RentAllocations
    with TableInfo<$RentAllocationsTable, RentAllocationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RentAllocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentIdMeta = const VerificationMeta(
    'paymentId',
  );
  @override
  late final GeneratedColumn<String> paymentId = GeneratedColumn<String>(
    'payment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chargeIdMeta = const VerificationMeta(
    'chargeId',
  );
  @override
  late final GeneratedColumn<String> chargeId = GeneratedColumn<String>(
    'charge_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _allocatedPaiseMeta = const VerificationMeta(
    'allocatedPaise',
  );
  @override
  late final GeneratedColumn<int> allocatedPaise = GeneratedColumn<int>(
    'allocated_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    paymentId,
    chargeId,
    allocatedPaise,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rent_allocations';
  @override
  VerificationContext validateIntegrity(
    Insertable<RentAllocationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payment_id')) {
      context.handle(
        _paymentIdMeta,
        paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_paymentIdMeta);
    }
    if (data.containsKey('charge_id')) {
      context.handle(
        _chargeIdMeta,
        chargeId.isAcceptableOrUnknown(data['charge_id']!, _chargeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chargeIdMeta);
    }
    if (data.containsKey('allocated_paise')) {
      context.handle(
        _allocatedPaiseMeta,
        allocatedPaise.isAcceptableOrUnknown(
          data['allocated_paise']!,
          _allocatedPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_allocatedPaiseMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RentAllocationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RentAllocationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      paymentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_id'],
      )!,
      chargeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}charge_id'],
      )!,
      allocatedPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}allocated_paise'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $RentAllocationsTable createAlias(String alias) {
    return $RentAllocationsTable(attachedDatabase, alias);
  }
}

class RentAllocationRow extends DataClass
    implements Insertable<RentAllocationRow> {
  final String id;
  final String paymentId;
  final String chargeId;
  final int allocatedPaise;
  final bool isDeleted;
  final String updatedAtHlc;
  const RentAllocationRow({
    required this.id,
    required this.paymentId,
    required this.chargeId,
    required this.allocatedPaise,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payment_id'] = Variable<String>(paymentId);
    map['charge_id'] = Variable<String>(chargeId);
    map['allocated_paise'] = Variable<int>(allocatedPaise);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  RentAllocationsCompanion toCompanion(bool nullToAbsent) {
    return RentAllocationsCompanion(
      id: Value(id),
      paymentId: Value(paymentId),
      chargeId: Value(chargeId),
      allocatedPaise: Value(allocatedPaise),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory RentAllocationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RentAllocationRow(
      id: serializer.fromJson<String>(json['id']),
      paymentId: serializer.fromJson<String>(json['paymentId']),
      chargeId: serializer.fromJson<String>(json['chargeId']),
      allocatedPaise: serializer.fromJson<int>(json['allocatedPaise']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'paymentId': serializer.toJson<String>(paymentId),
      'chargeId': serializer.toJson<String>(chargeId),
      'allocatedPaise': serializer.toJson<int>(allocatedPaise),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  RentAllocationRow copyWith({
    String? id,
    String? paymentId,
    String? chargeId,
    int? allocatedPaise,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => RentAllocationRow(
    id: id ?? this.id,
    paymentId: paymentId ?? this.paymentId,
    chargeId: chargeId ?? this.chargeId,
    allocatedPaise: allocatedPaise ?? this.allocatedPaise,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  RentAllocationRow copyWithCompanion(RentAllocationsCompanion data) {
    return RentAllocationRow(
      id: data.id.present ? data.id.value : this.id,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      chargeId: data.chargeId.present ? data.chargeId.value : this.chargeId,
      allocatedPaise: data.allocatedPaise.present
          ? data.allocatedPaise.value
          : this.allocatedPaise,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RentAllocationRow(')
          ..write('id: $id, ')
          ..write('paymentId: $paymentId, ')
          ..write('chargeId: $chargeId, ')
          ..write('allocatedPaise: $allocatedPaise, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    paymentId,
    chargeId,
    allocatedPaise,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RentAllocationRow &&
          other.id == this.id &&
          other.paymentId == this.paymentId &&
          other.chargeId == this.chargeId &&
          other.allocatedPaise == this.allocatedPaise &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class RentAllocationsCompanion extends UpdateCompanion<RentAllocationRow> {
  final Value<String> id;
  final Value<String> paymentId;
  final Value<String> chargeId;
  final Value<int> allocatedPaise;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const RentAllocationsCompanion({
    this.id = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.chargeId = const Value.absent(),
    this.allocatedPaise = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RentAllocationsCompanion.insert({
    required String id,
    required String paymentId,
    required String chargeId,
    required int allocatedPaise,
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       paymentId = Value(paymentId),
       chargeId = Value(chargeId),
       allocatedPaise = Value(allocatedPaise),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<RentAllocationRow> custom({
    Expression<String>? id,
    Expression<String>? paymentId,
    Expression<String>? chargeId,
    Expression<int>? allocatedPaise,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (paymentId != null) 'payment_id': paymentId,
      if (chargeId != null) 'charge_id': chargeId,
      if (allocatedPaise != null) 'allocated_paise': allocatedPaise,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RentAllocationsCompanion copyWith({
    Value<String>? id,
    Value<String>? paymentId,
    Value<String>? chargeId,
    Value<int>? allocatedPaise,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return RentAllocationsCompanion(
      id: id ?? this.id,
      paymentId: paymentId ?? this.paymentId,
      chargeId: chargeId ?? this.chargeId,
      allocatedPaise: allocatedPaise ?? this.allocatedPaise,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (paymentId.present) {
      map['payment_id'] = Variable<String>(paymentId.value);
    }
    if (chargeId.present) {
      map['charge_id'] = Variable<String>(chargeId.value);
    }
    if (allocatedPaise.present) {
      map['allocated_paise'] = Variable<int>(allocatedPaise.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RentAllocationsCompanion(')
          ..write('id: $id, ')
          ..write('paymentId: $paymentId, ')
          ..write('chargeId: $chargeId, ')
          ..write('allocatedPaise: $allocatedPaise, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DepositEntriesTable extends DepositEntries
    with TableInfo<$DepositEntriesTable, DepositEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepositEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _leaseIdMeta = const VerificationMeta(
    'leaseId',
  );
  @override
  late final GeneratedColumn<String> leaseId = GeneratedColumn<String>(
    'lease_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryTypeMeta = const VerificationMeta(
    'entryType',
  );
  @override
  late final GeneratedColumn<String> entryType = GeneratedColumn<String>(
    'entry_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedFinanceTxnIdMeta =
      const VerificationMeta('linkedFinanceTxnId');
  @override
  late final GeneratedColumn<String> linkedFinanceTxnId =
      GeneratedColumn<String>(
        'linked_finance_txn_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    leaseId,
    entryType,
    amountPaise,
    dateIso,
    accountId,
    linkedFinanceTxnId,
    note,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deposit_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DepositEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lease_id')) {
      context.handle(
        _leaseIdMeta,
        leaseId.isAcceptableOrUnknown(data['lease_id']!, _leaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_leaseIdMeta);
    }
    if (data.containsKey('entry_type')) {
      context.handle(
        _entryTypeMeta,
        entryType.isAcceptableOrUnknown(data['entry_type']!, _entryTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entryTypeMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('linked_finance_txn_id')) {
      context.handle(
        _linkedFinanceTxnIdMeta,
        linkedFinanceTxnId.isAcceptableOrUnknown(
          data['linked_finance_txn_id']!,
          _linkedFinanceTxnIdMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DepositEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DepositEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      leaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lease_id'],
      )!,
      entryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_type'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      ),
      linkedFinanceTxnId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_finance_txn_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $DepositEntriesTable createAlias(String alias) {
    return $DepositEntriesTable(attachedDatabase, alias);
  }
}

class DepositEntryRow extends DataClass implements Insertable<DepositEntryRow> {
  final String id;
  final String leaseId;
  final String entryType;
  final int amountPaise;
  final String dateIso;
  final String? accountId;
  final String? linkedFinanceTxnId;
  final String note;
  final bool isDeleted;
  final String updatedAtHlc;
  const DepositEntryRow({
    required this.id,
    required this.leaseId,
    required this.entryType,
    required this.amountPaise,
    required this.dateIso,
    this.accountId,
    this.linkedFinanceTxnId,
    required this.note,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lease_id'] = Variable<String>(leaseId);
    map['entry_type'] = Variable<String>(entryType);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['date_iso'] = Variable<String>(dateIso);
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<String>(accountId);
    }
    if (!nullToAbsent || linkedFinanceTxnId != null) {
      map['linked_finance_txn_id'] = Variable<String>(linkedFinanceTxnId);
    }
    map['note'] = Variable<String>(note);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  DepositEntriesCompanion toCompanion(bool nullToAbsent) {
    return DepositEntriesCompanion(
      id: Value(id),
      leaseId: Value(leaseId),
      entryType: Value(entryType),
      amountPaise: Value(amountPaise),
      dateIso: Value(dateIso),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      linkedFinanceTxnId: linkedFinanceTxnId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedFinanceTxnId),
      note: Value(note),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory DepositEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DepositEntryRow(
      id: serializer.fromJson<String>(json['id']),
      leaseId: serializer.fromJson<String>(json['leaseId']),
      entryType: serializer.fromJson<String>(json['entryType']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      accountId: serializer.fromJson<String?>(json['accountId']),
      linkedFinanceTxnId: serializer.fromJson<String?>(
        json['linkedFinanceTxnId'],
      ),
      note: serializer.fromJson<String>(json['note']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'leaseId': serializer.toJson<String>(leaseId),
      'entryType': serializer.toJson<String>(entryType),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'dateIso': serializer.toJson<String>(dateIso),
      'accountId': serializer.toJson<String?>(accountId),
      'linkedFinanceTxnId': serializer.toJson<String?>(linkedFinanceTxnId),
      'note': serializer.toJson<String>(note),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  DepositEntryRow copyWith({
    String? id,
    String? leaseId,
    String? entryType,
    int? amountPaise,
    String? dateIso,
    Value<String?> accountId = const Value.absent(),
    Value<String?> linkedFinanceTxnId = const Value.absent(),
    String? note,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => DepositEntryRow(
    id: id ?? this.id,
    leaseId: leaseId ?? this.leaseId,
    entryType: entryType ?? this.entryType,
    amountPaise: amountPaise ?? this.amountPaise,
    dateIso: dateIso ?? this.dateIso,
    accountId: accountId.present ? accountId.value : this.accountId,
    linkedFinanceTxnId: linkedFinanceTxnId.present
        ? linkedFinanceTxnId.value
        : this.linkedFinanceTxnId,
    note: note ?? this.note,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  DepositEntryRow copyWithCompanion(DepositEntriesCompanion data) {
    return DepositEntryRow(
      id: data.id.present ? data.id.value : this.id,
      leaseId: data.leaseId.present ? data.leaseId.value : this.leaseId,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      linkedFinanceTxnId: data.linkedFinanceTxnId.present
          ? data.linkedFinanceTxnId.value
          : this.linkedFinanceTxnId,
      note: data.note.present ? data.note.value : this.note,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DepositEntryRow(')
          ..write('id: $id, ')
          ..write('leaseId: $leaseId, ')
          ..write('entryType: $entryType, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('dateIso: $dateIso, ')
          ..write('accountId: $accountId, ')
          ..write('linkedFinanceTxnId: $linkedFinanceTxnId, ')
          ..write('note: $note, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    leaseId,
    entryType,
    amountPaise,
    dateIso,
    accountId,
    linkedFinanceTxnId,
    note,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DepositEntryRow &&
          other.id == this.id &&
          other.leaseId == this.leaseId &&
          other.entryType == this.entryType &&
          other.amountPaise == this.amountPaise &&
          other.dateIso == this.dateIso &&
          other.accountId == this.accountId &&
          other.linkedFinanceTxnId == this.linkedFinanceTxnId &&
          other.note == this.note &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class DepositEntriesCompanion extends UpdateCompanion<DepositEntryRow> {
  final Value<String> id;
  final Value<String> leaseId;
  final Value<String> entryType;
  final Value<int> amountPaise;
  final Value<String> dateIso;
  final Value<String?> accountId;
  final Value<String?> linkedFinanceTxnId;
  final Value<String> note;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const DepositEntriesCompanion({
    this.id = const Value.absent(),
    this.leaseId = const Value.absent(),
    this.entryType = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.accountId = const Value.absent(),
    this.linkedFinanceTxnId = const Value.absent(),
    this.note = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DepositEntriesCompanion.insert({
    required String id,
    required String leaseId,
    required String entryType,
    required int amountPaise,
    required String dateIso,
    this.accountId = const Value.absent(),
    this.linkedFinanceTxnId = const Value.absent(),
    this.note = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       leaseId = Value(leaseId),
       entryType = Value(entryType),
       amountPaise = Value(amountPaise),
       dateIso = Value(dateIso),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<DepositEntryRow> custom({
    Expression<String>? id,
    Expression<String>? leaseId,
    Expression<String>? entryType,
    Expression<int>? amountPaise,
    Expression<String>? dateIso,
    Expression<String>? accountId,
    Expression<String>? linkedFinanceTxnId,
    Expression<String>? note,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (leaseId != null) 'lease_id': leaseId,
      if (entryType != null) 'entry_type': entryType,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (dateIso != null) 'date_iso': dateIso,
      if (accountId != null) 'account_id': accountId,
      if (linkedFinanceTxnId != null)
        'linked_finance_txn_id': linkedFinanceTxnId,
      if (note != null) 'note': note,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DepositEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? leaseId,
    Value<String>? entryType,
    Value<int>? amountPaise,
    Value<String>? dateIso,
    Value<String?>? accountId,
    Value<String?>? linkedFinanceTxnId,
    Value<String>? note,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return DepositEntriesCompanion(
      id: id ?? this.id,
      leaseId: leaseId ?? this.leaseId,
      entryType: entryType ?? this.entryType,
      amountPaise: amountPaise ?? this.amountPaise,
      dateIso: dateIso ?? this.dateIso,
      accountId: accountId ?? this.accountId,
      linkedFinanceTxnId: linkedFinanceTxnId ?? this.linkedFinanceTxnId,
      note: note ?? this.note,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (leaseId.present) {
      map['lease_id'] = Variable<String>(leaseId.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<String>(entryType.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (linkedFinanceTxnId.present) {
      map['linked_finance_txn_id'] = Variable<String>(linkedFinanceTxnId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepositEntriesCompanion(')
          ..write('id: $id, ')
          ..write('leaseId: $leaseId, ')
          ..write('entryType: $entryType, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('dateIso: $dateIso, ')
          ..write('accountId: $accountId, ')
          ..write('linkedFinanceTxnId: $linkedFinanceTxnId, ')
          ..write('note: $note, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BudgetAllocationsTable extends BudgetAllocations
    with TableInfo<$BudgetAllocationsTable, BudgetAllocationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetAllocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthKeyMeta = const VerificationMeta(
    'monthKey',
  );
  @override
  late final GeneratedColumn<String> monthKey = GeneratedColumn<String>(
    'month_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assignedPaiseMeta = const VerificationMeta(
    'assignedPaise',
  );
  @override
  late final GeneratedColumn<int> assignedPaise = GeneratedColumn<int>(
    'assigned_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carryNegativeMeta = const VerificationMeta(
    'carryNegative',
  );
  @override
  late final GeneratedColumn<bool> carryNegative = GeneratedColumn<bool>(
    'carry_negative',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("carry_negative" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    monthKey,
    categoryId,
    assignedPaise,
    carryNegative,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budget_allocations';
  @override
  VerificationContext validateIntegrity(
    Insertable<BudgetAllocationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('month_key')) {
      context.handle(
        _monthKeyMeta,
        monthKey.isAcceptableOrUnknown(data['month_key']!, _monthKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_monthKeyMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('assigned_paise')) {
      context.handle(
        _assignedPaiseMeta,
        assignedPaise.isAcceptableOrUnknown(
          data['assigned_paise']!,
          _assignedPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assignedPaiseMeta);
    }
    if (data.containsKey('carry_negative')) {
      context.handle(
        _carryNegativeMeta,
        carryNegative.isAcceptableOrUnknown(
          data['carry_negative']!,
          _carryNegativeMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BudgetAllocationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BudgetAllocationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      monthKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month_key'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      assignedPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assigned_paise'],
      )!,
      carryNegative: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}carry_negative'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $BudgetAllocationsTable createAlias(String alias) {
    return $BudgetAllocationsTable(attachedDatabase, alias);
  }
}

class BudgetAllocationRow extends DataClass
    implements Insertable<BudgetAllocationRow> {
  final String id;
  final String monthKey;
  final String categoryId;
  final int assignedPaise;
  final bool carryNegative;
  final bool isDeleted;
  final String updatedAtHlc;
  const BudgetAllocationRow({
    required this.id,
    required this.monthKey,
    required this.categoryId,
    required this.assignedPaise,
    required this.carryNegative,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['month_key'] = Variable<String>(monthKey);
    map['category_id'] = Variable<String>(categoryId);
    map['assigned_paise'] = Variable<int>(assignedPaise);
    map['carry_negative'] = Variable<bool>(carryNegative);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  BudgetAllocationsCompanion toCompanion(bool nullToAbsent) {
    return BudgetAllocationsCompanion(
      id: Value(id),
      monthKey: Value(monthKey),
      categoryId: Value(categoryId),
      assignedPaise: Value(assignedPaise),
      carryNegative: Value(carryNegative),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory BudgetAllocationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BudgetAllocationRow(
      id: serializer.fromJson<String>(json['id']),
      monthKey: serializer.fromJson<String>(json['monthKey']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      assignedPaise: serializer.fromJson<int>(json['assignedPaise']),
      carryNegative: serializer.fromJson<bool>(json['carryNegative']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'monthKey': serializer.toJson<String>(monthKey),
      'categoryId': serializer.toJson<String>(categoryId),
      'assignedPaise': serializer.toJson<int>(assignedPaise),
      'carryNegative': serializer.toJson<bool>(carryNegative),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  BudgetAllocationRow copyWith({
    String? id,
    String? monthKey,
    String? categoryId,
    int? assignedPaise,
    bool? carryNegative,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => BudgetAllocationRow(
    id: id ?? this.id,
    monthKey: monthKey ?? this.monthKey,
    categoryId: categoryId ?? this.categoryId,
    assignedPaise: assignedPaise ?? this.assignedPaise,
    carryNegative: carryNegative ?? this.carryNegative,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  BudgetAllocationRow copyWithCompanion(BudgetAllocationsCompanion data) {
    return BudgetAllocationRow(
      id: data.id.present ? data.id.value : this.id,
      monthKey: data.monthKey.present ? data.monthKey.value : this.monthKey,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      assignedPaise: data.assignedPaise.present
          ? data.assignedPaise.value
          : this.assignedPaise,
      carryNegative: data.carryNegative.present
          ? data.carryNegative.value
          : this.carryNegative,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BudgetAllocationRow(')
          ..write('id: $id, ')
          ..write('monthKey: $monthKey, ')
          ..write('categoryId: $categoryId, ')
          ..write('assignedPaise: $assignedPaise, ')
          ..write('carryNegative: $carryNegative, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    monthKey,
    categoryId,
    assignedPaise,
    carryNegative,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BudgetAllocationRow &&
          other.id == this.id &&
          other.monthKey == this.monthKey &&
          other.categoryId == this.categoryId &&
          other.assignedPaise == this.assignedPaise &&
          other.carryNegative == this.carryNegative &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class BudgetAllocationsCompanion extends UpdateCompanion<BudgetAllocationRow> {
  final Value<String> id;
  final Value<String> monthKey;
  final Value<String> categoryId;
  final Value<int> assignedPaise;
  final Value<bool> carryNegative;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const BudgetAllocationsCompanion({
    this.id = const Value.absent(),
    this.monthKey = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.assignedPaise = const Value.absent(),
    this.carryNegative = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetAllocationsCompanion.insert({
    required String id,
    required String monthKey,
    required String categoryId,
    required int assignedPaise,
    this.carryNegative = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       monthKey = Value(monthKey),
       categoryId = Value(categoryId),
       assignedPaise = Value(assignedPaise),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<BudgetAllocationRow> custom({
    Expression<String>? id,
    Expression<String>? monthKey,
    Expression<String>? categoryId,
    Expression<int>? assignedPaise,
    Expression<bool>? carryNegative,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthKey != null) 'month_key': monthKey,
      if (categoryId != null) 'category_id': categoryId,
      if (assignedPaise != null) 'assigned_paise': assignedPaise,
      if (carryNegative != null) 'carry_negative': carryNegative,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetAllocationsCompanion copyWith({
    Value<String>? id,
    Value<String>? monthKey,
    Value<String>? categoryId,
    Value<int>? assignedPaise,
    Value<bool>? carryNegative,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return BudgetAllocationsCompanion(
      id: id ?? this.id,
      monthKey: monthKey ?? this.monthKey,
      categoryId: categoryId ?? this.categoryId,
      assignedPaise: assignedPaise ?? this.assignedPaise,
      carryNegative: carryNegative ?? this.carryNegative,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (monthKey.present) {
      map['month_key'] = Variable<String>(monthKey.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (assignedPaise.present) {
      map['assigned_paise'] = Variable<int>(assignedPaise.value);
    }
    if (carryNegative.present) {
      map['carry_negative'] = Variable<bool>(carryNegative.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetAllocationsCompanion(')
          ..write('id: $id, ')
          ..write('monthKey: $monthKey, ')
          ..write('categoryId: $categoryId, ')
          ..write('assignedPaise: $assignedPaise, ')
          ..write('carryNegative: $carryNegative, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecurringSchedulesTable extends RecurringSchedules
    with TableInfo<$RecurringSchedulesTable, RecurringScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toAccountIdMeta = const VerificationMeta(
    'toAccountId',
  );
  @override
  late final GeneratedColumn<String> toAccountId = GeneratedColumn<String>(
    'to_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalNMeta = const VerificationMeta(
    'intervalN',
  );
  @override
  late final GeneratedColumn<int> intervalN = GeneratedColumn<int>(
    'interval_n',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _anchorDayMeta = const VerificationMeta(
    'anchorDay',
  );
  @override
  late final GeneratedColumn<int> anchorDay = GeneratedColumn<int>(
    'anchor_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _startDateIsoMeta = const VerificationMeta(
    'startDateIso',
  );
  @override
  late final GeneratedColumn<String> startDateIso = GeneratedColumn<String>(
    'start_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateIsoMeta = const VerificationMeta(
    'endDateIso',
  );
  @override
  late final GeneratedColumn<String> endDateIso = GeneratedColumn<String>(
    'end_date_iso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    type,
    accountId,
    toAccountId,
    categoryId,
    amountPaise,
    frequency,
    intervalN,
    anchorDay,
    startDateIso,
    endDateIso,
    isActive,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecurringScheduleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('to_account_id')) {
      context.handle(
        _toAccountIdMeta,
        toAccountId.isAcceptableOrUnknown(
          data['to_account_id']!,
          _toAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('interval_n')) {
      context.handle(
        _intervalNMeta,
        intervalN.isAcceptableOrUnknown(data['interval_n']!, _intervalNMeta),
      );
    }
    if (data.containsKey('anchor_day')) {
      context.handle(
        _anchorDayMeta,
        anchorDay.isAcceptableOrUnknown(data['anchor_day']!, _anchorDayMeta),
      );
    }
    if (data.containsKey('start_date_iso')) {
      context.handle(
        _startDateIsoMeta,
        startDateIso.isAcceptableOrUnknown(
          data['start_date_iso']!,
          _startDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startDateIsoMeta);
    }
    if (data.containsKey('end_date_iso')) {
      context.handle(
        _endDateIsoMeta,
        endDateIso.isAcceptableOrUnknown(
          data['end_date_iso']!,
          _endDateIsoMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringScheduleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringScheduleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      toAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_account_id'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      intervalN: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_n'],
      )!,
      anchorDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anchor_day'],
      )!,
      startDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date_iso'],
      )!,
      endDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date_iso'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $RecurringSchedulesTable createAlias(String alias) {
    return $RecurringSchedulesTable(attachedDatabase, alias);
  }
}

class RecurringScheduleRow extends DataClass
    implements Insertable<RecurringScheduleRow> {
  final String id;
  final String title;
  final String type;
  final String accountId;
  final String? toAccountId;
  final String? categoryId;
  final int amountPaise;
  final String frequency;
  final int intervalN;
  final int anchorDay;
  final String startDateIso;
  final String? endDateIso;
  final bool isActive;
  final bool isDeleted;
  final String updatedAtHlc;
  const RecurringScheduleRow({
    required this.id,
    required this.title,
    required this.type,
    required this.accountId,
    this.toAccountId,
    this.categoryId,
    required this.amountPaise,
    required this.frequency,
    required this.intervalN,
    required this.anchorDay,
    required this.startDateIso,
    this.endDateIso,
    required this.isActive,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['type'] = Variable<String>(type);
    map['account_id'] = Variable<String>(accountId);
    if (!nullToAbsent || toAccountId != null) {
      map['to_account_id'] = Variable<String>(toAccountId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    map['amount_paise'] = Variable<int>(amountPaise);
    map['frequency'] = Variable<String>(frequency);
    map['interval_n'] = Variable<int>(intervalN);
    map['anchor_day'] = Variable<int>(anchorDay);
    map['start_date_iso'] = Variable<String>(startDateIso);
    if (!nullToAbsent || endDateIso != null) {
      map['end_date_iso'] = Variable<String>(endDateIso);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  RecurringSchedulesCompanion toCompanion(bool nullToAbsent) {
    return RecurringSchedulesCompanion(
      id: Value(id),
      title: Value(title),
      type: Value(type),
      accountId: Value(accountId),
      toAccountId: toAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(toAccountId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      amountPaise: Value(amountPaise),
      frequency: Value(frequency),
      intervalN: Value(intervalN),
      anchorDay: Value(anchorDay),
      startDateIso: Value(startDateIso),
      endDateIso: endDateIso == null && nullToAbsent
          ? const Value.absent()
          : Value(endDateIso),
      isActive: Value(isActive),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory RecurringScheduleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringScheduleRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      type: serializer.fromJson<String>(json['type']),
      accountId: serializer.fromJson<String>(json['accountId']),
      toAccountId: serializer.fromJson<String?>(json['toAccountId']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      frequency: serializer.fromJson<String>(json['frequency']),
      intervalN: serializer.fromJson<int>(json['intervalN']),
      anchorDay: serializer.fromJson<int>(json['anchorDay']),
      startDateIso: serializer.fromJson<String>(json['startDateIso']),
      endDateIso: serializer.fromJson<String?>(json['endDateIso']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<String>(type),
      'accountId': serializer.toJson<String>(accountId),
      'toAccountId': serializer.toJson<String?>(toAccountId),
      'categoryId': serializer.toJson<String?>(categoryId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'frequency': serializer.toJson<String>(frequency),
      'intervalN': serializer.toJson<int>(intervalN),
      'anchorDay': serializer.toJson<int>(anchorDay),
      'startDateIso': serializer.toJson<String>(startDateIso),
      'endDateIso': serializer.toJson<String?>(endDateIso),
      'isActive': serializer.toJson<bool>(isActive),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  RecurringScheduleRow copyWith({
    String? id,
    String? title,
    String? type,
    String? accountId,
    Value<String?> toAccountId = const Value.absent(),
    Value<String?> categoryId = const Value.absent(),
    int? amountPaise,
    String? frequency,
    int? intervalN,
    int? anchorDay,
    String? startDateIso,
    Value<String?> endDateIso = const Value.absent(),
    bool? isActive,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => RecurringScheduleRow(
    id: id ?? this.id,
    title: title ?? this.title,
    type: type ?? this.type,
    accountId: accountId ?? this.accountId,
    toAccountId: toAccountId.present ? toAccountId.value : this.toAccountId,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    amountPaise: amountPaise ?? this.amountPaise,
    frequency: frequency ?? this.frequency,
    intervalN: intervalN ?? this.intervalN,
    anchorDay: anchorDay ?? this.anchorDay,
    startDateIso: startDateIso ?? this.startDateIso,
    endDateIso: endDateIso.present ? endDateIso.value : this.endDateIso,
    isActive: isActive ?? this.isActive,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  RecurringScheduleRow copyWithCompanion(RecurringSchedulesCompanion data) {
    return RecurringScheduleRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      toAccountId: data.toAccountId.present
          ? data.toAccountId.value
          : this.toAccountId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      intervalN: data.intervalN.present ? data.intervalN.value : this.intervalN,
      anchorDay: data.anchorDay.present ? data.anchorDay.value : this.anchorDay,
      startDateIso: data.startDateIso.present
          ? data.startDateIso.value
          : this.startDateIso,
      endDateIso: data.endDateIso.present
          ? data.endDateIso.value
          : this.endDateIso,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringScheduleRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('accountId: $accountId, ')
          ..write('toAccountId: $toAccountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('frequency: $frequency, ')
          ..write('intervalN: $intervalN, ')
          ..write('anchorDay: $anchorDay, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('endDateIso: $endDateIso, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    type,
    accountId,
    toAccountId,
    categoryId,
    amountPaise,
    frequency,
    intervalN,
    anchorDay,
    startDateIso,
    endDateIso,
    isActive,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringScheduleRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.type == this.type &&
          other.accountId == this.accountId &&
          other.toAccountId == this.toAccountId &&
          other.categoryId == this.categoryId &&
          other.amountPaise == this.amountPaise &&
          other.frequency == this.frequency &&
          other.intervalN == this.intervalN &&
          other.anchorDay == this.anchorDay &&
          other.startDateIso == this.startDateIso &&
          other.endDateIso == this.endDateIso &&
          other.isActive == this.isActive &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class RecurringSchedulesCompanion
    extends UpdateCompanion<RecurringScheduleRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> type;
  final Value<String> accountId;
  final Value<String?> toAccountId;
  final Value<String?> categoryId;
  final Value<int> amountPaise;
  final Value<String> frequency;
  final Value<int> intervalN;
  final Value<int> anchorDay;
  final Value<String> startDateIso;
  final Value<String?> endDateIso;
  final Value<bool> isActive;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const RecurringSchedulesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.accountId = const Value.absent(),
    this.toAccountId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.frequency = const Value.absent(),
    this.intervalN = const Value.absent(),
    this.anchorDay = const Value.absent(),
    this.startDateIso = const Value.absent(),
    this.endDateIso = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecurringSchedulesCompanion.insert({
    required String id,
    required String title,
    required String type,
    required String accountId,
    this.toAccountId = const Value.absent(),
    this.categoryId = const Value.absent(),
    required int amountPaise,
    required String frequency,
    this.intervalN = const Value.absent(),
    this.anchorDay = const Value.absent(),
    required String startDateIso,
    this.endDateIso = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       type = Value(type),
       accountId = Value(accountId),
       amountPaise = Value(amountPaise),
       frequency = Value(frequency),
       startDateIso = Value(startDateIso),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<RecurringScheduleRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? type,
    Expression<String>? accountId,
    Expression<String>? toAccountId,
    Expression<String>? categoryId,
    Expression<int>? amountPaise,
    Expression<String>? frequency,
    Expression<int>? intervalN,
    Expression<int>? anchorDay,
    Expression<String>? startDateIso,
    Expression<String>? endDateIso,
    Expression<bool>? isActive,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (accountId != null) 'account_id': accountId,
      if (toAccountId != null) 'to_account_id': toAccountId,
      if (categoryId != null) 'category_id': categoryId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (frequency != null) 'frequency': frequency,
      if (intervalN != null) 'interval_n': intervalN,
      if (anchorDay != null) 'anchor_day': anchorDay,
      if (startDateIso != null) 'start_date_iso': startDateIso,
      if (endDateIso != null) 'end_date_iso': endDateIso,
      if (isActive != null) 'is_active': isActive,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecurringSchedulesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? type,
    Value<String>? accountId,
    Value<String?>? toAccountId,
    Value<String?>? categoryId,
    Value<int>? amountPaise,
    Value<String>? frequency,
    Value<int>? intervalN,
    Value<int>? anchorDay,
    Value<String>? startDateIso,
    Value<String?>? endDateIso,
    Value<bool>? isActive,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return RecurringSchedulesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      accountId: accountId ?? this.accountId,
      toAccountId: toAccountId ?? this.toAccountId,
      categoryId: categoryId ?? this.categoryId,
      amountPaise: amountPaise ?? this.amountPaise,
      frequency: frequency ?? this.frequency,
      intervalN: intervalN ?? this.intervalN,
      anchorDay: anchorDay ?? this.anchorDay,
      startDateIso: startDateIso ?? this.startDateIso,
      endDateIso: endDateIso ?? this.endDateIso,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (toAccountId.present) {
      map['to_account_id'] = Variable<String>(toAccountId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (intervalN.present) {
      map['interval_n'] = Variable<int>(intervalN.value);
    }
    if (anchorDay.present) {
      map['anchor_day'] = Variable<int>(anchorDay.value);
    }
    if (startDateIso.present) {
      map['start_date_iso'] = Variable<String>(startDateIso.value);
    }
    if (endDateIso.present) {
      map['end_date_iso'] = Variable<String>(endDateIso.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('accountId: $accountId, ')
          ..write('toAccountId: $toAccountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('frequency: $frequency, ')
          ..write('intervalN: $intervalN, ')
          ..write('anchorDay: $anchorDay, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('endDateIso: $endDateIso, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecurringOccurrencesTable extends RecurringOccurrences
    with TableInfo<$RecurringOccurrencesTable, RecurringOccurrenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringOccurrencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
    'schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateIsoMeta = const VerificationMeta(
    'dueDateIso',
  );
  @override
  late final GeneratedColumn<String> dueDateIso = GeneratedColumn<String>(
    'due_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _transactionIdMeta = const VerificationMeta(
    'transactionId',
  );
  @override
  late final GeneratedColumn<String> transactionId = GeneratedColumn<String>(
    'transaction_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scheduleId,
    dueDateIso,
    status,
    transactionId,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_occurrences';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecurringOccurrenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('due_date_iso')) {
      context.handle(
        _dueDateIsoMeta,
        dueDateIso.isAcceptableOrUnknown(
          data['due_date_iso']!,
          _dueDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dueDateIsoMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('transaction_id')) {
      context.handle(
        _transactionIdMeta,
        transactionId.isAcceptableOrUnknown(
          data['transaction_id']!,
          _transactionIdMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringOccurrenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringOccurrenceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_id'],
      )!,
      dueDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date_iso'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      transactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_id'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $RecurringOccurrencesTable createAlias(String alias) {
    return $RecurringOccurrencesTable(attachedDatabase, alias);
  }
}

class RecurringOccurrenceRow extends DataClass
    implements Insertable<RecurringOccurrenceRow> {
  final String id;
  final String scheduleId;
  final String dueDateIso;
  final String status;
  final String? transactionId;
  final bool isDeleted;
  final String updatedAtHlc;
  const RecurringOccurrenceRow({
    required this.id,
    required this.scheduleId,
    required this.dueDateIso,
    required this.status,
    this.transactionId,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schedule_id'] = Variable<String>(scheduleId);
    map['due_date_iso'] = Variable<String>(dueDateIso);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || transactionId != null) {
      map['transaction_id'] = Variable<String>(transactionId);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  RecurringOccurrencesCompanion toCompanion(bool nullToAbsent) {
    return RecurringOccurrencesCompanion(
      id: Value(id),
      scheduleId: Value(scheduleId),
      dueDateIso: Value(dueDateIso),
      status: Value(status),
      transactionId: transactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionId),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory RecurringOccurrenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringOccurrenceRow(
      id: serializer.fromJson<String>(json['id']),
      scheduleId: serializer.fromJson<String>(json['scheduleId']),
      dueDateIso: serializer.fromJson<String>(json['dueDateIso']),
      status: serializer.fromJson<String>(json['status']),
      transactionId: serializer.fromJson<String?>(json['transactionId']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scheduleId': serializer.toJson<String>(scheduleId),
      'dueDateIso': serializer.toJson<String>(dueDateIso),
      'status': serializer.toJson<String>(status),
      'transactionId': serializer.toJson<String?>(transactionId),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  RecurringOccurrenceRow copyWith({
    String? id,
    String? scheduleId,
    String? dueDateIso,
    String? status,
    Value<String?> transactionId = const Value.absent(),
    bool? isDeleted,
    String? updatedAtHlc,
  }) => RecurringOccurrenceRow(
    id: id ?? this.id,
    scheduleId: scheduleId ?? this.scheduleId,
    dueDateIso: dueDateIso ?? this.dueDateIso,
    status: status ?? this.status,
    transactionId: transactionId.present
        ? transactionId.value
        : this.transactionId,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  RecurringOccurrenceRow copyWithCompanion(RecurringOccurrencesCompanion data) {
    return RecurringOccurrenceRow(
      id: data.id.present ? data.id.value : this.id,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      dueDateIso: data.dueDateIso.present
          ? data.dueDateIso.value
          : this.dueDateIso,
      status: data.status.present ? data.status.value : this.status,
      transactionId: data.transactionId.present
          ? data.transactionId.value
          : this.transactionId,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringOccurrenceRow(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('dueDateIso: $dueDateIso, ')
          ..write('status: $status, ')
          ..write('transactionId: $transactionId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scheduleId,
    dueDateIso,
    status,
    transactionId,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringOccurrenceRow &&
          other.id == this.id &&
          other.scheduleId == this.scheduleId &&
          other.dueDateIso == this.dueDateIso &&
          other.status == this.status &&
          other.transactionId == this.transactionId &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class RecurringOccurrencesCompanion
    extends UpdateCompanion<RecurringOccurrenceRow> {
  final Value<String> id;
  final Value<String> scheduleId;
  final Value<String> dueDateIso;
  final Value<String> status;
  final Value<String?> transactionId;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const RecurringOccurrencesCompanion({
    this.id = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.dueDateIso = const Value.absent(),
    this.status = const Value.absent(),
    this.transactionId = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecurringOccurrencesCompanion.insert({
    required String id,
    required String scheduleId,
    required String dueDateIso,
    this.status = const Value.absent(),
    this.transactionId = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scheduleId = Value(scheduleId),
       dueDateIso = Value(dueDateIso),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<RecurringOccurrenceRow> custom({
    Expression<String>? id,
    Expression<String>? scheduleId,
    Expression<String>? dueDateIso,
    Expression<String>? status,
    Expression<String>? transactionId,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (dueDateIso != null) 'due_date_iso': dueDateIso,
      if (status != null) 'status': status,
      if (transactionId != null) 'transaction_id': transactionId,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecurringOccurrencesCompanion copyWith({
    Value<String>? id,
    Value<String>? scheduleId,
    Value<String>? dueDateIso,
    Value<String>? status,
    Value<String?>? transactionId,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return RecurringOccurrencesCompanion(
      id: id ?? this.id,
      scheduleId: scheduleId ?? this.scheduleId,
      dueDateIso: dueDateIso ?? this.dueDateIso,
      status: status ?? this.status,
      transactionId: transactionId ?? this.transactionId,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (dueDateIso.present) {
      map['due_date_iso'] = Variable<String>(dueDateIso.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (transactionId.present) {
      map['transaction_id'] = Variable<String>(transactionId.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringOccurrencesCompanion(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('dueDateIso: $dueDateIso, ')
          ..write('status: $status, ')
          ..write('transactionId: $transactionId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoansTable extends Loans with TableInfo<$LoansTable, LoanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _counterpartyMeta = const VerificationMeta(
    'counterparty',
  );
  @override
  late final GeneratedColumn<String> counterparty = GeneratedColumn<String>(
    'counterparty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _principalPaiseMeta = const VerificationMeta(
    'principalPaise',
  );
  @override
  late final GeneratedColumn<int> principalPaise = GeneratedColumn<int>(
    'principal_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interestRateBpsMeta = const VerificationMeta(
    'interestRateBps',
  );
  @override
  late final GeneratedColumn<int> interestRateBps = GeneratedColumn<int>(
    'interest_rate_bps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _linkedAccountIdMeta = const VerificationMeta(
    'linkedAccountId',
  );
  @override
  late final GeneratedColumn<String> linkedAccountId = GeneratedColumn<String>(
    'linked_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateIsoMeta = const VerificationMeta(
    'startDateIso',
  );
  @override
  late final GeneratedColumn<String> startDateIso = GeneratedColumn<String>(
    'start_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateIsoMeta = const VerificationMeta(
    'dueDateIso',
  );
  @override
  late final GeneratedColumn<String> dueDateIso = GeneratedColumn<String>(
    'due_date_iso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    direction,
    counterparty,
    principalPaise,
    interestRateBps,
    linkedAccountId,
    startDateIso,
    dueDateIso,
    notes,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loans';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('counterparty')) {
      context.handle(
        _counterpartyMeta,
        counterparty.isAcceptableOrUnknown(
          data['counterparty']!,
          _counterpartyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_counterpartyMeta);
    }
    if (data.containsKey('principal_paise')) {
      context.handle(
        _principalPaiseMeta,
        principalPaise.isAcceptableOrUnknown(
          data['principal_paise']!,
          _principalPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_principalPaiseMeta);
    }
    if (data.containsKey('interest_rate_bps')) {
      context.handle(
        _interestRateBpsMeta,
        interestRateBps.isAcceptableOrUnknown(
          data['interest_rate_bps']!,
          _interestRateBpsMeta,
        ),
      );
    }
    if (data.containsKey('linked_account_id')) {
      context.handle(
        _linkedAccountIdMeta,
        linkedAccountId.isAcceptableOrUnknown(
          data['linked_account_id']!,
          _linkedAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('start_date_iso')) {
      context.handle(
        _startDateIsoMeta,
        startDateIso.isAcceptableOrUnknown(
          data['start_date_iso']!,
          _startDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startDateIsoMeta);
    }
    if (data.containsKey('due_date_iso')) {
      context.handle(
        _dueDateIsoMeta,
        dueDateIso.isAcceptableOrUnknown(
          data['due_date_iso']!,
          _dueDateIsoMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      counterparty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counterparty'],
      )!,
      principalPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}principal_paise'],
      )!,
      interestRateBps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interest_rate_bps'],
      )!,
      linkedAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_account_id'],
      ),
      startDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date_iso'],
      )!,
      dueDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date_iso'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $LoansTable createAlias(String alias) {
    return $LoansTable(attachedDatabase, alias);
  }
}

class LoanRow extends DataClass implements Insertable<LoanRow> {
  final String id;
  final String direction;
  final String counterparty;
  final int principalPaise;
  final int interestRateBps;
  final String? linkedAccountId;
  final String startDateIso;
  final String? dueDateIso;
  final String notes;
  final bool isDeleted;
  final String updatedAtHlc;
  const LoanRow({
    required this.id,
    required this.direction,
    required this.counterparty,
    required this.principalPaise,
    required this.interestRateBps,
    this.linkedAccountId,
    required this.startDateIso,
    this.dueDateIso,
    required this.notes,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['direction'] = Variable<String>(direction);
    map['counterparty'] = Variable<String>(counterparty);
    map['principal_paise'] = Variable<int>(principalPaise);
    map['interest_rate_bps'] = Variable<int>(interestRateBps);
    if (!nullToAbsent || linkedAccountId != null) {
      map['linked_account_id'] = Variable<String>(linkedAccountId);
    }
    map['start_date_iso'] = Variable<String>(startDateIso);
    if (!nullToAbsent || dueDateIso != null) {
      map['due_date_iso'] = Variable<String>(dueDateIso);
    }
    map['notes'] = Variable<String>(notes);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  LoansCompanion toCompanion(bool nullToAbsent) {
    return LoansCompanion(
      id: Value(id),
      direction: Value(direction),
      counterparty: Value(counterparty),
      principalPaise: Value(principalPaise),
      interestRateBps: Value(interestRateBps),
      linkedAccountId: linkedAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedAccountId),
      startDateIso: Value(startDateIso),
      dueDateIso: dueDateIso == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDateIso),
      notes: Value(notes),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory LoanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoanRow(
      id: serializer.fromJson<String>(json['id']),
      direction: serializer.fromJson<String>(json['direction']),
      counterparty: serializer.fromJson<String>(json['counterparty']),
      principalPaise: serializer.fromJson<int>(json['principalPaise']),
      interestRateBps: serializer.fromJson<int>(json['interestRateBps']),
      linkedAccountId: serializer.fromJson<String?>(json['linkedAccountId']),
      startDateIso: serializer.fromJson<String>(json['startDateIso']),
      dueDateIso: serializer.fromJson<String?>(json['dueDateIso']),
      notes: serializer.fromJson<String>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'direction': serializer.toJson<String>(direction),
      'counterparty': serializer.toJson<String>(counterparty),
      'principalPaise': serializer.toJson<int>(principalPaise),
      'interestRateBps': serializer.toJson<int>(interestRateBps),
      'linkedAccountId': serializer.toJson<String?>(linkedAccountId),
      'startDateIso': serializer.toJson<String>(startDateIso),
      'dueDateIso': serializer.toJson<String?>(dueDateIso),
      'notes': serializer.toJson<String>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  LoanRow copyWith({
    String? id,
    String? direction,
    String? counterparty,
    int? principalPaise,
    int? interestRateBps,
    Value<String?> linkedAccountId = const Value.absent(),
    String? startDateIso,
    Value<String?> dueDateIso = const Value.absent(),
    String? notes,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => LoanRow(
    id: id ?? this.id,
    direction: direction ?? this.direction,
    counterparty: counterparty ?? this.counterparty,
    principalPaise: principalPaise ?? this.principalPaise,
    interestRateBps: interestRateBps ?? this.interestRateBps,
    linkedAccountId: linkedAccountId.present
        ? linkedAccountId.value
        : this.linkedAccountId,
    startDateIso: startDateIso ?? this.startDateIso,
    dueDateIso: dueDateIso.present ? dueDateIso.value : this.dueDateIso,
    notes: notes ?? this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  LoanRow copyWithCompanion(LoansCompanion data) {
    return LoanRow(
      id: data.id.present ? data.id.value : this.id,
      direction: data.direction.present ? data.direction.value : this.direction,
      counterparty: data.counterparty.present
          ? data.counterparty.value
          : this.counterparty,
      principalPaise: data.principalPaise.present
          ? data.principalPaise.value
          : this.principalPaise,
      interestRateBps: data.interestRateBps.present
          ? data.interestRateBps.value
          : this.interestRateBps,
      linkedAccountId: data.linkedAccountId.present
          ? data.linkedAccountId.value
          : this.linkedAccountId,
      startDateIso: data.startDateIso.present
          ? data.startDateIso.value
          : this.startDateIso,
      dueDateIso: data.dueDateIso.present
          ? data.dueDateIso.value
          : this.dueDateIso,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoanRow(')
          ..write('id: $id, ')
          ..write('direction: $direction, ')
          ..write('counterparty: $counterparty, ')
          ..write('principalPaise: $principalPaise, ')
          ..write('interestRateBps: $interestRateBps, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('dueDateIso: $dueDateIso, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    direction,
    counterparty,
    principalPaise,
    interestRateBps,
    linkedAccountId,
    startDateIso,
    dueDateIso,
    notes,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoanRow &&
          other.id == this.id &&
          other.direction == this.direction &&
          other.counterparty == this.counterparty &&
          other.principalPaise == this.principalPaise &&
          other.interestRateBps == this.interestRateBps &&
          other.linkedAccountId == this.linkedAccountId &&
          other.startDateIso == this.startDateIso &&
          other.dueDateIso == this.dueDateIso &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class LoansCompanion extends UpdateCompanion<LoanRow> {
  final Value<String> id;
  final Value<String> direction;
  final Value<String> counterparty;
  final Value<int> principalPaise;
  final Value<int> interestRateBps;
  final Value<String?> linkedAccountId;
  final Value<String> startDateIso;
  final Value<String?> dueDateIso;
  final Value<String> notes;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const LoansCompanion({
    this.id = const Value.absent(),
    this.direction = const Value.absent(),
    this.counterparty = const Value.absent(),
    this.principalPaise = const Value.absent(),
    this.interestRateBps = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    this.startDateIso = const Value.absent(),
    this.dueDateIso = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoansCompanion.insert({
    required String id,
    required String direction,
    required String counterparty,
    required int principalPaise,
    this.interestRateBps = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    required String startDateIso,
    this.dueDateIso = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       direction = Value(direction),
       counterparty = Value(counterparty),
       principalPaise = Value(principalPaise),
       startDateIso = Value(startDateIso),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<LoanRow> custom({
    Expression<String>? id,
    Expression<String>? direction,
    Expression<String>? counterparty,
    Expression<int>? principalPaise,
    Expression<int>? interestRateBps,
    Expression<String>? linkedAccountId,
    Expression<String>? startDateIso,
    Expression<String>? dueDateIso,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (direction != null) 'direction': direction,
      if (counterparty != null) 'counterparty': counterparty,
      if (principalPaise != null) 'principal_paise': principalPaise,
      if (interestRateBps != null) 'interest_rate_bps': interestRateBps,
      if (linkedAccountId != null) 'linked_account_id': linkedAccountId,
      if (startDateIso != null) 'start_date_iso': startDateIso,
      if (dueDateIso != null) 'due_date_iso': dueDateIso,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoansCompanion copyWith({
    Value<String>? id,
    Value<String>? direction,
    Value<String>? counterparty,
    Value<int>? principalPaise,
    Value<int>? interestRateBps,
    Value<String?>? linkedAccountId,
    Value<String>? startDateIso,
    Value<String?>? dueDateIso,
    Value<String>? notes,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return LoansCompanion(
      id: id ?? this.id,
      direction: direction ?? this.direction,
      counterparty: counterparty ?? this.counterparty,
      principalPaise: principalPaise ?? this.principalPaise,
      interestRateBps: interestRateBps ?? this.interestRateBps,
      linkedAccountId: linkedAccountId ?? this.linkedAccountId,
      startDateIso: startDateIso ?? this.startDateIso,
      dueDateIso: dueDateIso ?? this.dueDateIso,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (counterparty.present) {
      map['counterparty'] = Variable<String>(counterparty.value);
    }
    if (principalPaise.present) {
      map['principal_paise'] = Variable<int>(principalPaise.value);
    }
    if (interestRateBps.present) {
      map['interest_rate_bps'] = Variable<int>(interestRateBps.value);
    }
    if (linkedAccountId.present) {
      map['linked_account_id'] = Variable<String>(linkedAccountId.value);
    }
    if (startDateIso.present) {
      map['start_date_iso'] = Variable<String>(startDateIso.value);
    }
    if (dueDateIso.present) {
      map['due_date_iso'] = Variable<String>(dueDateIso.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoansCompanion(')
          ..write('id: $id, ')
          ..write('direction: $direction, ')
          ..write('counterparty: $counterparty, ')
          ..write('principalPaise: $principalPaise, ')
          ..write('interestRateBps: $interestRateBps, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('dueDateIso: $dueDateIso, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoanRepaymentsTable extends LoanRepayments
    with TableInfo<$LoanRepaymentsTable, LoanRepaymentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoanRepaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loanIdMeta = const VerificationMeta('loanId');
  @override
  late final GeneratedColumn<String> loanId = GeneratedColumn<String>(
    'loan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _principalPaiseMeta = const VerificationMeta(
    'principalPaise',
  );
  @override
  late final GeneratedColumn<int> principalPaise = GeneratedColumn<int>(
    'principal_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interestPaiseMeta = const VerificationMeta(
    'interestPaise',
  );
  @override
  late final GeneratedColumn<int> interestPaise = GeneratedColumn<int>(
    'interest_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _principalTxnIdMeta = const VerificationMeta(
    'principalTxnId',
  );
  @override
  late final GeneratedColumn<String> principalTxnId = GeneratedColumn<String>(
    'principal_txn_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _interestTxnIdMeta = const VerificationMeta(
    'interestTxnId',
  );
  @override
  late final GeneratedColumn<String> interestTxnId = GeneratedColumn<String>(
    'interest_txn_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    loanId,
    dateIso,
    principalPaise,
    interestPaise,
    accountId,
    principalTxnId,
    interestTxnId,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loan_repayments';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoanRepaymentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('loan_id')) {
      context.handle(
        _loanIdMeta,
        loanId.isAcceptableOrUnknown(data['loan_id']!, _loanIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loanIdMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('principal_paise')) {
      context.handle(
        _principalPaiseMeta,
        principalPaise.isAcceptableOrUnknown(
          data['principal_paise']!,
          _principalPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_principalPaiseMeta);
    }
    if (data.containsKey('interest_paise')) {
      context.handle(
        _interestPaiseMeta,
        interestPaise.isAcceptableOrUnknown(
          data['interest_paise']!,
          _interestPaiseMeta,
        ),
      );
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('principal_txn_id')) {
      context.handle(
        _principalTxnIdMeta,
        principalTxnId.isAcceptableOrUnknown(
          data['principal_txn_id']!,
          _principalTxnIdMeta,
        ),
      );
    }
    if (data.containsKey('interest_txn_id')) {
      context.handle(
        _interestTxnIdMeta,
        interestTxnId.isAcceptableOrUnknown(
          data['interest_txn_id']!,
          _interestTxnIdMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoanRepaymentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoanRepaymentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      loanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loan_id'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      principalPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}principal_paise'],
      )!,
      interestPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interest_paise'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      principalTxnId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}principal_txn_id'],
      ),
      interestTxnId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interest_txn_id'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $LoanRepaymentsTable createAlias(String alias) {
    return $LoanRepaymentsTable(attachedDatabase, alias);
  }
}

class LoanRepaymentRow extends DataClass
    implements Insertable<LoanRepaymentRow> {
  final String id;
  final String loanId;
  final String dateIso;
  final int principalPaise;
  final int interestPaise;
  final String accountId;
  final String? principalTxnId;
  final String? interestTxnId;
  final bool isDeleted;
  final String updatedAtHlc;
  const LoanRepaymentRow({
    required this.id,
    required this.loanId,
    required this.dateIso,
    required this.principalPaise,
    required this.interestPaise,
    required this.accountId,
    this.principalTxnId,
    this.interestTxnId,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['loan_id'] = Variable<String>(loanId);
    map['date_iso'] = Variable<String>(dateIso);
    map['principal_paise'] = Variable<int>(principalPaise);
    map['interest_paise'] = Variable<int>(interestPaise);
    map['account_id'] = Variable<String>(accountId);
    if (!nullToAbsent || principalTxnId != null) {
      map['principal_txn_id'] = Variable<String>(principalTxnId);
    }
    if (!nullToAbsent || interestTxnId != null) {
      map['interest_txn_id'] = Variable<String>(interestTxnId);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  LoanRepaymentsCompanion toCompanion(bool nullToAbsent) {
    return LoanRepaymentsCompanion(
      id: Value(id),
      loanId: Value(loanId),
      dateIso: Value(dateIso),
      principalPaise: Value(principalPaise),
      interestPaise: Value(interestPaise),
      accountId: Value(accountId),
      principalTxnId: principalTxnId == null && nullToAbsent
          ? const Value.absent()
          : Value(principalTxnId),
      interestTxnId: interestTxnId == null && nullToAbsent
          ? const Value.absent()
          : Value(interestTxnId),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory LoanRepaymentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoanRepaymentRow(
      id: serializer.fromJson<String>(json['id']),
      loanId: serializer.fromJson<String>(json['loanId']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      principalPaise: serializer.fromJson<int>(json['principalPaise']),
      interestPaise: serializer.fromJson<int>(json['interestPaise']),
      accountId: serializer.fromJson<String>(json['accountId']),
      principalTxnId: serializer.fromJson<String?>(json['principalTxnId']),
      interestTxnId: serializer.fromJson<String?>(json['interestTxnId']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'loanId': serializer.toJson<String>(loanId),
      'dateIso': serializer.toJson<String>(dateIso),
      'principalPaise': serializer.toJson<int>(principalPaise),
      'interestPaise': serializer.toJson<int>(interestPaise),
      'accountId': serializer.toJson<String>(accountId),
      'principalTxnId': serializer.toJson<String?>(principalTxnId),
      'interestTxnId': serializer.toJson<String?>(interestTxnId),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  LoanRepaymentRow copyWith({
    String? id,
    String? loanId,
    String? dateIso,
    int? principalPaise,
    int? interestPaise,
    String? accountId,
    Value<String?> principalTxnId = const Value.absent(),
    Value<String?> interestTxnId = const Value.absent(),
    bool? isDeleted,
    String? updatedAtHlc,
  }) => LoanRepaymentRow(
    id: id ?? this.id,
    loanId: loanId ?? this.loanId,
    dateIso: dateIso ?? this.dateIso,
    principalPaise: principalPaise ?? this.principalPaise,
    interestPaise: interestPaise ?? this.interestPaise,
    accountId: accountId ?? this.accountId,
    principalTxnId: principalTxnId.present
        ? principalTxnId.value
        : this.principalTxnId,
    interestTxnId: interestTxnId.present
        ? interestTxnId.value
        : this.interestTxnId,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  LoanRepaymentRow copyWithCompanion(LoanRepaymentsCompanion data) {
    return LoanRepaymentRow(
      id: data.id.present ? data.id.value : this.id,
      loanId: data.loanId.present ? data.loanId.value : this.loanId,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      principalPaise: data.principalPaise.present
          ? data.principalPaise.value
          : this.principalPaise,
      interestPaise: data.interestPaise.present
          ? data.interestPaise.value
          : this.interestPaise,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      principalTxnId: data.principalTxnId.present
          ? data.principalTxnId.value
          : this.principalTxnId,
      interestTxnId: data.interestTxnId.present
          ? data.interestTxnId.value
          : this.interestTxnId,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoanRepaymentRow(')
          ..write('id: $id, ')
          ..write('loanId: $loanId, ')
          ..write('dateIso: $dateIso, ')
          ..write('principalPaise: $principalPaise, ')
          ..write('interestPaise: $interestPaise, ')
          ..write('accountId: $accountId, ')
          ..write('principalTxnId: $principalTxnId, ')
          ..write('interestTxnId: $interestTxnId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    loanId,
    dateIso,
    principalPaise,
    interestPaise,
    accountId,
    principalTxnId,
    interestTxnId,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoanRepaymentRow &&
          other.id == this.id &&
          other.loanId == this.loanId &&
          other.dateIso == this.dateIso &&
          other.principalPaise == this.principalPaise &&
          other.interestPaise == this.interestPaise &&
          other.accountId == this.accountId &&
          other.principalTxnId == this.principalTxnId &&
          other.interestTxnId == this.interestTxnId &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class LoanRepaymentsCompanion extends UpdateCompanion<LoanRepaymentRow> {
  final Value<String> id;
  final Value<String> loanId;
  final Value<String> dateIso;
  final Value<int> principalPaise;
  final Value<int> interestPaise;
  final Value<String> accountId;
  final Value<String?> principalTxnId;
  final Value<String?> interestTxnId;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const LoanRepaymentsCompanion({
    this.id = const Value.absent(),
    this.loanId = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.principalPaise = const Value.absent(),
    this.interestPaise = const Value.absent(),
    this.accountId = const Value.absent(),
    this.principalTxnId = const Value.absent(),
    this.interestTxnId = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoanRepaymentsCompanion.insert({
    required String id,
    required String loanId,
    required String dateIso,
    required int principalPaise,
    this.interestPaise = const Value.absent(),
    required String accountId,
    this.principalTxnId = const Value.absent(),
    this.interestTxnId = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       loanId = Value(loanId),
       dateIso = Value(dateIso),
       principalPaise = Value(principalPaise),
       accountId = Value(accountId),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<LoanRepaymentRow> custom({
    Expression<String>? id,
    Expression<String>? loanId,
    Expression<String>? dateIso,
    Expression<int>? principalPaise,
    Expression<int>? interestPaise,
    Expression<String>? accountId,
    Expression<String>? principalTxnId,
    Expression<String>? interestTxnId,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (loanId != null) 'loan_id': loanId,
      if (dateIso != null) 'date_iso': dateIso,
      if (principalPaise != null) 'principal_paise': principalPaise,
      if (interestPaise != null) 'interest_paise': interestPaise,
      if (accountId != null) 'account_id': accountId,
      if (principalTxnId != null) 'principal_txn_id': principalTxnId,
      if (interestTxnId != null) 'interest_txn_id': interestTxnId,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoanRepaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? loanId,
    Value<String>? dateIso,
    Value<int>? principalPaise,
    Value<int>? interestPaise,
    Value<String>? accountId,
    Value<String?>? principalTxnId,
    Value<String?>? interestTxnId,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return LoanRepaymentsCompanion(
      id: id ?? this.id,
      loanId: loanId ?? this.loanId,
      dateIso: dateIso ?? this.dateIso,
      principalPaise: principalPaise ?? this.principalPaise,
      interestPaise: interestPaise ?? this.interestPaise,
      accountId: accountId ?? this.accountId,
      principalTxnId: principalTxnId ?? this.principalTxnId,
      interestTxnId: interestTxnId ?? this.interestTxnId,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (loanId.present) {
      map['loan_id'] = Variable<String>(loanId.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (principalPaise.present) {
      map['principal_paise'] = Variable<int>(principalPaise.value);
    }
    if (interestPaise.present) {
      map['interest_paise'] = Variable<int>(interestPaise.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (principalTxnId.present) {
      map['principal_txn_id'] = Variable<String>(principalTxnId.value);
    }
    if (interestTxnId.present) {
      map['interest_txn_id'] = Variable<String>(interestTxnId.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoanRepaymentsCompanion(')
          ..write('id: $id, ')
          ..write('loanId: $loanId, ')
          ..write('dateIso: $dateIso, ')
          ..write('principalPaise: $principalPaise, ')
          ..write('interestPaise: $interestPaise, ')
          ..write('accountId: $accountId, ')
          ..write('principalTxnId: $principalTxnId, ')
          ..write('interestTxnId: $interestTxnId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavingsGoalsTable extends SavingsGoals
    with TableInfo<$SavingsGoalsTable, SavingsGoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavingsGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetPaiseMeta = const VerificationMeta(
    'targetPaise',
  );
  @override
  late final GeneratedColumn<int> targetPaise = GeneratedColumn<int>(
    'target_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedPaiseMeta = const VerificationMeta(
    'savedPaise',
  );
  @override
  late final GeneratedColumn<int> savedPaise = GeneratedColumn<int>(
    'saved_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _linkedAccountIdMeta = const VerificationMeta(
    'linkedAccountId',
  );
  @override
  late final GeneratedColumn<String> linkedAccountId = GeneratedColumn<String>(
    'linked_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetDateIsoMeta = const VerificationMeta(
    'targetDateIso',
  );
  @override
  late final GeneratedColumn<String> targetDateIso = GeneratedColumn<String>(
    'target_date_iso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtHlcMeta = const VerificationMeta(
    'updatedAtHlc',
  );
  @override
  late final GeneratedColumn<String> updatedAtHlc = GeneratedColumn<String>(
    'updated_at_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    targetPaise,
    savedPaise,
    linkedAccountId,
    targetDateIso,
    note,
    isDeleted,
    updatedAtHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'savings_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavingsGoalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('target_paise')) {
      context.handle(
        _targetPaiseMeta,
        targetPaise.isAcceptableOrUnknown(
          data['target_paise']!,
          _targetPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetPaiseMeta);
    }
    if (data.containsKey('saved_paise')) {
      context.handle(
        _savedPaiseMeta,
        savedPaise.isAcceptableOrUnknown(data['saved_paise']!, _savedPaiseMeta),
      );
    }
    if (data.containsKey('linked_account_id')) {
      context.handle(
        _linkedAccountIdMeta,
        linkedAccountId.isAcceptableOrUnknown(
          data['linked_account_id']!,
          _linkedAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('target_date_iso')) {
      context.handle(
        _targetDateIsoMeta,
        targetDateIso.isAcceptableOrUnknown(
          data['target_date_iso']!,
          _targetDateIsoMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at_hlc')) {
      context.handle(
        _updatedAtHlcMeta,
        updatedAtHlc.isAcceptableOrUnknown(
          data['updated_at_hlc']!,
          _updatedAtHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtHlcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavingsGoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavingsGoalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      targetPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_paise'],
      )!,
      savedPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}saved_paise'],
      )!,
      linkedAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_account_id'],
      ),
      targetDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_date_iso'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAtHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at_hlc'],
      )!,
    );
  }

  @override
  $SavingsGoalsTable createAlias(String alias) {
    return $SavingsGoalsTable(attachedDatabase, alias);
  }
}

class SavingsGoalRow extends DataClass implements Insertable<SavingsGoalRow> {
  final String id;
  final String name;
  final int targetPaise;
  final int savedPaise;
  final String? linkedAccountId;
  final String? targetDateIso;
  final String note;
  final bool isDeleted;
  final String updatedAtHlc;
  const SavingsGoalRow({
    required this.id,
    required this.name,
    required this.targetPaise,
    required this.savedPaise,
    this.linkedAccountId,
    this.targetDateIso,
    required this.note,
    required this.isDeleted,
    required this.updatedAtHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['target_paise'] = Variable<int>(targetPaise);
    map['saved_paise'] = Variable<int>(savedPaise);
    if (!nullToAbsent || linkedAccountId != null) {
      map['linked_account_id'] = Variable<String>(linkedAccountId);
    }
    if (!nullToAbsent || targetDateIso != null) {
      map['target_date_iso'] = Variable<String>(targetDateIso);
    }
    map['note'] = Variable<String>(note);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at_hlc'] = Variable<String>(updatedAtHlc);
    return map;
  }

  SavingsGoalsCompanion toCompanion(bool nullToAbsent) {
    return SavingsGoalsCompanion(
      id: Value(id),
      name: Value(name),
      targetPaise: Value(targetPaise),
      savedPaise: Value(savedPaise),
      linkedAccountId: linkedAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedAccountId),
      targetDateIso: targetDateIso == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDateIso),
      note: Value(note),
      isDeleted: Value(isDeleted),
      updatedAtHlc: Value(updatedAtHlc),
    );
  }

  factory SavingsGoalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavingsGoalRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      targetPaise: serializer.fromJson<int>(json['targetPaise']),
      savedPaise: serializer.fromJson<int>(json['savedPaise']),
      linkedAccountId: serializer.fromJson<String?>(json['linkedAccountId']),
      targetDateIso: serializer.fromJson<String?>(json['targetDateIso']),
      note: serializer.fromJson<String>(json['note']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAtHlc: serializer.fromJson<String>(json['updatedAtHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'targetPaise': serializer.toJson<int>(targetPaise),
      'savedPaise': serializer.toJson<int>(savedPaise),
      'linkedAccountId': serializer.toJson<String?>(linkedAccountId),
      'targetDateIso': serializer.toJson<String?>(targetDateIso),
      'note': serializer.toJson<String>(note),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAtHlc': serializer.toJson<String>(updatedAtHlc),
    };
  }

  SavingsGoalRow copyWith({
    String? id,
    String? name,
    int? targetPaise,
    int? savedPaise,
    Value<String?> linkedAccountId = const Value.absent(),
    Value<String?> targetDateIso = const Value.absent(),
    String? note,
    bool? isDeleted,
    String? updatedAtHlc,
  }) => SavingsGoalRow(
    id: id ?? this.id,
    name: name ?? this.name,
    targetPaise: targetPaise ?? this.targetPaise,
    savedPaise: savedPaise ?? this.savedPaise,
    linkedAccountId: linkedAccountId.present
        ? linkedAccountId.value
        : this.linkedAccountId,
    targetDateIso: targetDateIso.present
        ? targetDateIso.value
        : this.targetDateIso,
    note: note ?? this.note,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
  );
  SavingsGoalRow copyWithCompanion(SavingsGoalsCompanion data) {
    return SavingsGoalRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      targetPaise: data.targetPaise.present
          ? data.targetPaise.value
          : this.targetPaise,
      savedPaise: data.savedPaise.present
          ? data.savedPaise.value
          : this.savedPaise,
      linkedAccountId: data.linkedAccountId.present
          ? data.linkedAccountId.value
          : this.linkedAccountId,
      targetDateIso: data.targetDateIso.present
          ? data.targetDateIso.value
          : this.targetDateIso,
      note: data.note.present ? data.note.value : this.note,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAtHlc: data.updatedAtHlc.present
          ? data.updatedAtHlc.value
          : this.updatedAtHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoalRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetPaise: $targetPaise, ')
          ..write('savedPaise: $savedPaise, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('targetDateIso: $targetDateIso, ')
          ..write('note: $note, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    targetPaise,
    savedPaise,
    linkedAccountId,
    targetDateIso,
    note,
    isDeleted,
    updatedAtHlc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavingsGoalRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.targetPaise == this.targetPaise &&
          other.savedPaise == this.savedPaise &&
          other.linkedAccountId == this.linkedAccountId &&
          other.targetDateIso == this.targetDateIso &&
          other.note == this.note &&
          other.isDeleted == this.isDeleted &&
          other.updatedAtHlc == this.updatedAtHlc);
}

class SavingsGoalsCompanion extends UpdateCompanion<SavingsGoalRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> targetPaise;
  final Value<int> savedPaise;
  final Value<String?> linkedAccountId;
  final Value<String?> targetDateIso;
  final Value<String> note;
  final Value<bool> isDeleted;
  final Value<String> updatedAtHlc;
  final Value<int> rowid;
  const SavingsGoalsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.targetPaise = const Value.absent(),
    this.savedPaise = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    this.targetDateIso = const Value.absent(),
    this.note = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAtHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavingsGoalsCompanion.insert({
    required String id,
    required String name,
    required int targetPaise,
    this.savedPaise = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    this.targetDateIso = const Value.absent(),
    this.note = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String updatedAtHlc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       targetPaise = Value(targetPaise),
       updatedAtHlc = Value(updatedAtHlc);
  static Insertable<SavingsGoalRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? targetPaise,
    Expression<int>? savedPaise,
    Expression<String>? linkedAccountId,
    Expression<String>? targetDateIso,
    Expression<String>? note,
    Expression<bool>? isDeleted,
    Expression<String>? updatedAtHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (targetPaise != null) 'target_paise': targetPaise,
      if (savedPaise != null) 'saved_paise': savedPaise,
      if (linkedAccountId != null) 'linked_account_id': linkedAccountId,
      if (targetDateIso != null) 'target_date_iso': targetDateIso,
      if (note != null) 'note': note,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAtHlc != null) 'updated_at_hlc': updatedAtHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavingsGoalsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? targetPaise,
    Value<int>? savedPaise,
    Value<String?>? linkedAccountId,
    Value<String?>? targetDateIso,
    Value<String>? note,
    Value<bool>? isDeleted,
    Value<String>? updatedAtHlc,
    Value<int>? rowid,
  }) {
    return SavingsGoalsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      targetPaise: targetPaise ?? this.targetPaise,
      savedPaise: savedPaise ?? this.savedPaise,
      linkedAccountId: linkedAccountId ?? this.linkedAccountId,
      targetDateIso: targetDateIso ?? this.targetDateIso,
      note: note ?? this.note,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (targetPaise.present) {
      map['target_paise'] = Variable<int>(targetPaise.value);
    }
    if (savedPaise.present) {
      map['saved_paise'] = Variable<int>(savedPaise.value);
    }
    if (linkedAccountId.present) {
      map['linked_account_id'] = Variable<String>(linkedAccountId.value);
    }
    if (targetDateIso.present) {
      map['target_date_iso'] = Variable<String>(targetDateIso.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAtHlc.present) {
      map['updated_at_hlc'] = Variable<String>(updatedAtHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoalsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetPaise: $targetPaise, ')
          ..write('savedPaise: $savedPaise, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('targetDateIso: $targetDateIso, ')
          ..write('note: $note, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAtHlc: $updatedAtHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FamilyMembersTable familyMembers = $FamilyMembersTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $TransactionSplitsTable transactionSplits =
      $TransactionSplitsTable(this);
  late final $QuickPresetsTable quickPresets = $QuickPresetsTable(this);
  late final $DeviceIdentitiesTable deviceIdentities = $DeviceIdentitiesTable(
    this,
  );
  late final $PairedDevicesTable pairedDevices = $PairedDevicesTable(this);
  late final $SyncOplogTable syncOplog = $SyncOplogTable(this);
  late final $SyncFieldClocksTable syncFieldClocks = $SyncFieldClocksTable(
    this,
  );
  late final $SyncWatermarksTable syncWatermarks = $SyncWatermarksTable(this);
  late final $SyncConflictsTable syncConflicts = $SyncConflictsTable(this);
  late final $PropertiesTable properties = $PropertiesTable(this);
  late final $UnitsTable units = $UnitsTable(this);
  late final $TenantsTable tenants = $TenantsTable(this);
  late final $LeasesTable leases = $LeasesTable(this);
  late final $RentChargesTable rentCharges = $RentChargesTable(this);
  late final $RentPaymentsTable rentPayments = $RentPaymentsTable(this);
  late final $RentAllocationsTable rentAllocations = $RentAllocationsTable(
    this,
  );
  late final $DepositEntriesTable depositEntries = $DepositEntriesTable(this);
  late final $BudgetAllocationsTable budgetAllocations =
      $BudgetAllocationsTable(this);
  late final $RecurringSchedulesTable recurringSchedules =
      $RecurringSchedulesTable(this);
  late final $RecurringOccurrencesTable recurringOccurrences =
      $RecurringOccurrencesTable(this);
  late final $LoansTable loans = $LoansTable(this);
  late final $LoanRepaymentsTable loanRepayments = $LoanRepaymentsTable(this);
  late final $SavingsGoalsTable savingsGoals = $SavingsGoalsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    familyMembers,
    appSettings,
    accounts,
    categories,
    transactions,
    transactionSplits,
    quickPresets,
    deviceIdentities,
    pairedDevices,
    syncOplog,
    syncFieldClocks,
    syncWatermarks,
    syncConflicts,
    properties,
    units,
    tenants,
    leases,
    rentCharges,
    rentPayments,
    rentAllocations,
    depositEntries,
    budgetAllocations,
    recurringSchedules,
    recurringOccurrences,
    loans,
    loanRepayments,
    savingsGoals,
  ];
}

typedef $$FamilyMembersTableCreateCompanionBuilder =
    FamilyMembersCompanion Function({
      required String id,
      required String name,
      required String role,
      Value<bool> isActive,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$FamilyMembersTableUpdateCompanionBuilder =
    FamilyMembersCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> role,
      Value<bool> isActive,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$FamilyMembersTableFilterComposer
    extends Composer<_$AppDatabase, $FamilyMembersTable> {
  $$FamilyMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FamilyMembersTableOrderingComposer
    extends Composer<_$AppDatabase, $FamilyMembersTable> {
  $$FamilyMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FamilyMembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $FamilyMembersTable> {
  $$FamilyMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$FamilyMembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FamilyMembersTable,
          FamilyMemberRow,
          $$FamilyMembersTableFilterComposer,
          $$FamilyMembersTableOrderingComposer,
          $$FamilyMembersTableAnnotationComposer,
          $$FamilyMembersTableCreateCompanionBuilder,
          $$FamilyMembersTableUpdateCompanionBuilder,
          (
            FamilyMemberRow,
            BaseReferences<_$AppDatabase, $FamilyMembersTable, FamilyMemberRow>,
          ),
          FamilyMemberRow,
          PrefetchHooks Function()
        > {
  $$FamilyMembersTableTableManager(_$AppDatabase db, $FamilyMembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FamilyMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FamilyMembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FamilyMembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FamilyMembersCompanion(
                id: id,
                name: name,
                role: role,
                isActive: isActive,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String role,
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => FamilyMembersCompanion.insert(
                id: id,
                name: name,
                role: role,
                isActive: isActive,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FamilyMembersTable, FamilyMemberRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FamilyMembersTable,
                    FamilyMemberRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FamilyMembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FamilyMembersTable,
      FamilyMemberRow,
      $$FamilyMembersTableFilterComposer,
      $$FamilyMembersTableOrderingComposer,
      $$FamilyMembersTableAnnotationComposer,
      $$FamilyMembersTableCreateCompanionBuilder,
      $$FamilyMembersTableUpdateCompanionBuilder,
      (
        FamilyMemberRow,
        BaseReferences<_$AppDatabase, $FamilyMembersTable, FamilyMemberRow>,
      ),
      FamilyMemberRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSettingRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    AppSettingRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;
typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  required String id,
  required String name,
  required String type,
  required int openingBalancePaise,
  Value<bool> isOffBudget,
  Value<bool> isArchived,
  Value<bool> isDeleted,
  required String createdByMemberId,
  required String updatedByMemberId,
  required String updatedAtHlc,
  Value<int> rowid,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<int> openingBalancePaise,
  Value<bool> isOffBudget,
  Value<bool> isArchived,
  Value<bool> isDeleted,
  Value<String> createdByMemberId,
  Value<String> updatedByMemberId,
  Value<String> updatedAtHlc,
  Value<int> rowid,
});

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get openingBalancePaise => $composableBuilder(
    column: $table.openingBalancePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOffBudget => $composableBuilder(
    column: $table.isOffBudget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get openingBalancePaise => $composableBuilder(
    column: $table.openingBalancePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOffBudget => $composableBuilder(
    column: $table.isOffBudget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get openingBalancePaise => $composableBuilder(
    column: $table.openingBalancePaise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOffBudget => $composableBuilder(
    column: $table.isOffBudget,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          AccountRow,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (
            AccountRow,
            BaseReferences<_$AppDatabase, $AccountsTable, AccountRow>,
          ),
          AccountRow,
          PrefetchHooks Function()
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> openingBalancePaise = const Value.absent(),
                Value<bool> isOffBudget = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdByMemberId = const Value.absent(),
                Value<String> updatedByMemberId = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                name: name,
                type: type,
                openingBalancePaise: openingBalancePaise,
                isOffBudget: isOffBudget,
                isArchived: isArchived,
                isDeleted: isDeleted,
                createdByMemberId: createdByMemberId,
                updatedByMemberId: updatedByMemberId,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String type,
                required int openingBalancePaise,
                Value<bool> isOffBudget = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String createdByMemberId,
                required String updatedByMemberId,
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                name: name,
                type: type,
                openingBalancePaise: openingBalancePaise,
                isOffBudget: isOffBudget,
                isArchived: isArchived,
                isDeleted: isDeleted,
                createdByMemberId: createdByMemberId,
                updatedByMemberId: updatedByMemberId,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountsTable, AccountRow>(table),
                  BaseReferences<_$AppDatabase, $AccountsTable, AccountRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      AccountRow,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (AccountRow, BaseReferences<_$AppDatabase, $AccountsTable, AccountRow>),
      AccountRow,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required String name,
  required String kind,
  Value<bool> isSystem,
  Value<bool> carryNegativeDefault,
  Value<int> sortOrder,
  Value<bool> isDeleted,
  required String updatedAtHlc,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> kind,
  Value<bool> isSystem,
  Value<bool> carryNegativeDefault,
  Value<int> sortOrder,
  Value<bool> isDeleted,
  Value<String> updatedAtHlc,
  Value<int> rowid,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get carryNegativeDefault => $composableBuilder(
    column: $table.carryNegativeDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get carryNegativeDefault => $composableBuilder(
    column: $table.carryNegativeDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<bool> get isSystem =>
      $composableBuilder(column: $table.isSystem, builder: (column) => column);

  GeneratedColumn<bool> get carryNegativeDefault => $composableBuilder(
    column: $table.carryNegativeDefault,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          CategoryRow,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (
            CategoryRow,
            BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>,
          ),
          CategoryRow,
          PrefetchHooks Function()
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                Value<bool> carryNegativeDefault = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                kind: kind,
                isSystem: isSystem,
                carryNegativeDefault: carryNegativeDefault,
                sortOrder: sortOrder,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String kind,
                Value<bool> isSystem = const Value.absent(),
                Value<bool> carryNegativeDefault = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                kind: kind,
                isSystem: isSystem,
                carryNegativeDefault: carryNegativeDefault,
                sortOrder: sortOrder,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, CategoryRow>(table),
                  BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      CategoryRow,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (
        CategoryRow,
        BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>,
      ),
      CategoryRow,
      PrefetchHooks Function()
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      required String id,
      required String type,
      required String accountId,
      Value<String?> toAccountId,
      Value<String?> categoryId,
      required int amountPaise,
      required String dateIso,
      Value<String> payee,
      Value<String> paymentMethod,
      Value<String> note,
      Value<String> status,
      Value<String?> toStatus,
      Value<bool> isReconcileAdjustment,
      Value<String?> linkedModule,
      Value<String?> linkedEntityId,
      Value<bool> isDeleted,
      required String createdByMemberId,
      required String updatedByMemberId,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<String> accountId,
      Value<String?> toAccountId,
      Value<String?> categoryId,
      Value<int> amountPaise,
      Value<String> dateIso,
      Value<String> payee,
      Value<String> paymentMethod,
      Value<String> note,
      Value<String> status,
      Value<String?> toStatus,
      Value<bool> isReconcileAdjustment,
      Value<String?> linkedModule,
      Value<String?> linkedEntityId,
      Value<bool> isDeleted,
      Value<String> createdByMemberId,
      Value<String> updatedByMemberId,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toAccountId => $composableBuilder(
    column: $table.toAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payee => $composableBuilder(
    column: $table.payee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toStatus => $composableBuilder(
    column: $table.toStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReconcileAdjustment => $composableBuilder(
    column: $table.isReconcileAdjustment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedModule => $composableBuilder(
    column: $table.linkedModule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toAccountId => $composableBuilder(
    column: $table.toAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payee => $composableBuilder(
    column: $table.payee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toStatus => $composableBuilder(
    column: $table.toStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReconcileAdjustment => $composableBuilder(
    column: $table.isReconcileAdjustment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedModule => $composableBuilder(
    column: $table.linkedModule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get toAccountId => $composableBuilder(
    column: $table.toAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<String> get payee =>
      $composableBuilder(column: $table.payee, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get toStatus =>
      $composableBuilder(column: $table.toStatus, builder: (column) => column);

  GeneratedColumn<bool> get isReconcileAdjustment => $composableBuilder(
    column: $table.isReconcileAdjustment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedModule => $composableBuilder(
    column: $table.linkedModule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          TransactionRow,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (
            TransactionRow,
            BaseReferences<_$AppDatabase, $TransactionsTable, TransactionRow>,
          ),
          TransactionRow,
          PrefetchHooks Function()
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<String?> toAccountId = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<String> payee = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> toStatus = const Value.absent(),
                Value<bool> isReconcileAdjustment = const Value.absent(),
                Value<String?> linkedModule = const Value.absent(),
                Value<String?> linkedEntityId = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdByMemberId = const Value.absent(),
                Value<String> updatedByMemberId = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                type: type,
                accountId: accountId,
                toAccountId: toAccountId,
                categoryId: categoryId,
                amountPaise: amountPaise,
                dateIso: dateIso,
                payee: payee,
                paymentMethod: paymentMethod,
                note: note,
                status: status,
                toStatus: toStatus,
                isReconcileAdjustment: isReconcileAdjustment,
                linkedModule: linkedModule,
                linkedEntityId: linkedEntityId,
                isDeleted: isDeleted,
                createdByMemberId: createdByMemberId,
                updatedByMemberId: updatedByMemberId,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required String accountId,
                Value<String?> toAccountId = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                required int amountPaise,
                required String dateIso,
                Value<String> payee = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> toStatus = const Value.absent(),
                Value<bool> isReconcileAdjustment = const Value.absent(),
                Value<String?> linkedModule = const Value.absent(),
                Value<String?> linkedEntityId = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String createdByMemberId,
                required String updatedByMemberId,
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                type: type,
                accountId: accountId,
                toAccountId: toAccountId,
                categoryId: categoryId,
                amountPaise: amountPaise,
                dateIso: dateIso,
                payee: payee,
                paymentMethod: paymentMethod,
                note: note,
                status: status,
                toStatus: toStatus,
                isReconcileAdjustment: isReconcileAdjustment,
                linkedModule: linkedModule,
                linkedEntityId: linkedEntityId,
                isDeleted: isDeleted,
                createdByMemberId: createdByMemberId,
                updatedByMemberId: updatedByMemberId,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, TransactionRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TransactionsTable,
                    TransactionRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      TransactionRow,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (
        TransactionRow,
        BaseReferences<_$AppDatabase, $TransactionsTable, TransactionRow>,
      ),
      TransactionRow,
      PrefetchHooks Function()
    >;
typedef $$TransactionSplitsTableCreateCompanionBuilder =
    TransactionSplitsCompanion Function({
      required String id,
      required String transactionId,
      required String categoryId,
      required int amountPaise,
      Value<String> note,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$TransactionSplitsTableUpdateCompanionBuilder =
    TransactionSplitsCompanion Function({
      Value<String> id,
      Value<String> transactionId,
      Value<String> categoryId,
      Value<int> amountPaise,
      Value<String> note,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$TransactionSplitsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionSplitsTable> {
  $$TransactionSplitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionId => $composableBuilder(
    column: $table.transactionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransactionSplitsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionSplitsTable> {
  $$TransactionSplitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionId => $composableBuilder(
    column: $table.transactionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransactionSplitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionSplitsTable> {
  $$TransactionSplitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transactionId => $composableBuilder(
    column: $table.transactionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$TransactionSplitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionSplitsTable,
          TransactionSplitRow,
          $$TransactionSplitsTableFilterComposer,
          $$TransactionSplitsTableOrderingComposer,
          $$TransactionSplitsTableAnnotationComposer,
          $$TransactionSplitsTableCreateCompanionBuilder,
          $$TransactionSplitsTableUpdateCompanionBuilder,
          (
            TransactionSplitRow,
            BaseReferences<
              _$AppDatabase,
              $TransactionSplitsTable,
              TransactionSplitRow
            >,
          ),
          TransactionSplitRow,
          PrefetchHooks Function()
        > {
  $$TransactionSplitsTableTableManager(
    _$AppDatabase db,
    $TransactionSplitsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionSplitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionSplitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionSplitsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> transactionId = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionSplitsCompanion(
                id: id,
                transactionId: transactionId,
                categoryId: categoryId,
                amountPaise: amountPaise,
                note: note,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String transactionId,
                required String categoryId,
                required int amountPaise,
                Value<String> note = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => TransactionSplitsCompanion.insert(
                id: id,
                transactionId: transactionId,
                categoryId: categoryId,
                amountPaise: amountPaise,
                note: note,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionSplitsTable, TransactionSplitRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $TransactionSplitsTable,
                    TransactionSplitRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransactionSplitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionSplitsTable,
      TransactionSplitRow,
      $$TransactionSplitsTableFilterComposer,
      $$TransactionSplitsTableOrderingComposer,
      $$TransactionSplitsTableAnnotationComposer,
      $$TransactionSplitsTableCreateCompanionBuilder,
      $$TransactionSplitsTableUpdateCompanionBuilder,
      (
        TransactionSplitRow,
        BaseReferences<
          _$AppDatabase,
          $TransactionSplitsTable,
          TransactionSplitRow
        >,
      ),
      TransactionSplitRow,
      PrefetchHooks Function()
    >;
typedef $$QuickPresetsTableCreateCompanionBuilder =
    QuickPresetsCompanion Function({
      required String id,
      required String label,
      Value<String?> accountId,
      Value<String> paymentMethod,
      required String linesJson,
      Value<int> sortOrder,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$QuickPresetsTableUpdateCompanionBuilder =
    QuickPresetsCompanion Function({
      Value<String> id,
      Value<String> label,
      Value<String?> accountId,
      Value<String> paymentMethod,
      Value<String> linesJson,
      Value<int> sortOrder,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$QuickPresetsTableFilterComposer
    extends Composer<_$AppDatabase, $QuickPresetsTable> {
  $$QuickPresetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linesJson => $composableBuilder(
    column: $table.linesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuickPresetsTableOrderingComposer
    extends Composer<_$AppDatabase, $QuickPresetsTable> {
  $$QuickPresetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linesJson => $composableBuilder(
    column: $table.linesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuickPresetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuickPresetsTable> {
  $$QuickPresetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linesJson =>
      $composableBuilder(column: $table.linesJson, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$QuickPresetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuickPresetsTable,
          QuickPresetRow,
          $$QuickPresetsTableFilterComposer,
          $$QuickPresetsTableOrderingComposer,
          $$QuickPresetsTableAnnotationComposer,
          $$QuickPresetsTableCreateCompanionBuilder,
          $$QuickPresetsTableUpdateCompanionBuilder,
          (
            QuickPresetRow,
            BaseReferences<_$AppDatabase, $QuickPresetsTable, QuickPresetRow>,
          ),
          QuickPresetRow,
          PrefetchHooks Function()
        > {
  $$QuickPresetsTableTableManager(_$AppDatabase db, $QuickPresetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuickPresetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuickPresetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuickPresetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String?> accountId = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String> linesJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuickPresetsCompanion(
                id: id,
                label: label,
                accountId: accountId,
                paymentMethod: paymentMethod,
                linesJson: linesJson,
                sortOrder: sortOrder,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String label,
                Value<String?> accountId = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                required String linesJson,
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => QuickPresetsCompanion.insert(
                id: id,
                label: label,
                accountId: accountId,
                paymentMethod: paymentMethod,
                linesJson: linesJson,
                sortOrder: sortOrder,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuickPresetsTable, QuickPresetRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $QuickPresetsTable,
                    QuickPresetRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuickPresetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuickPresetsTable,
      QuickPresetRow,
      $$QuickPresetsTableFilterComposer,
      $$QuickPresetsTableOrderingComposer,
      $$QuickPresetsTableAnnotationComposer,
      $$QuickPresetsTableCreateCompanionBuilder,
      $$QuickPresetsTableUpdateCompanionBuilder,
      (
        QuickPresetRow,
        BaseReferences<_$AppDatabase, $QuickPresetsTable, QuickPresetRow>,
      ),
      QuickPresetRow,
      PrefetchHooks Function()
    >;
typedef $$DeviceIdentitiesTableCreateCompanionBuilder =
    DeviceIdentitiesCompanion Function({
      required String id,
      required String deviceId,
      required String deviceName,
      required String memberId,
      required String ed25519PrivateKeyB64,
      required String ed25519PublicKeyB64,
      Value<int> rowid,
    });
typedef $$DeviceIdentitiesTableUpdateCompanionBuilder =
    DeviceIdentitiesCompanion Function({
      Value<String> id,
      Value<String> deviceId,
      Value<String> deviceName,
      Value<String> memberId,
      Value<String> ed25519PrivateKeyB64,
      Value<String> ed25519PublicKeyB64,
      Value<int> rowid,
    });

class $$DeviceIdentitiesTableFilterComposer
    extends Composer<_$AppDatabase, $DeviceIdentitiesTable> {
  $$DeviceIdentitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ed25519PrivateKeyB64 => $composableBuilder(
    column: $table.ed25519PrivateKeyB64,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ed25519PublicKeyB64 => $composableBuilder(
    column: $table.ed25519PublicKeyB64,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DeviceIdentitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $DeviceIdentitiesTable> {
  $$DeviceIdentitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ed25519PrivateKeyB64 => $composableBuilder(
    column: $table.ed25519PrivateKeyB64,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ed25519PublicKeyB64 => $composableBuilder(
    column: $table.ed25519PublicKeyB64,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DeviceIdentitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeviceIdentitiesTable> {
  $$DeviceIdentitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<String> get ed25519PrivateKeyB64 => $composableBuilder(
    column: $table.ed25519PrivateKeyB64,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ed25519PublicKeyB64 => $composableBuilder(
    column: $table.ed25519PublicKeyB64,
    builder: (column) => column,
  );
}

class $$DeviceIdentitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeviceIdentitiesTable,
          DeviceIdentityRow,
          $$DeviceIdentitiesTableFilterComposer,
          $$DeviceIdentitiesTableOrderingComposer,
          $$DeviceIdentitiesTableAnnotationComposer,
          $$DeviceIdentitiesTableCreateCompanionBuilder,
          $$DeviceIdentitiesTableUpdateCompanionBuilder,
          (
            DeviceIdentityRow,
            BaseReferences<
              _$AppDatabase,
              $DeviceIdentitiesTable,
              DeviceIdentityRow
            >,
          ),
          DeviceIdentityRow,
          PrefetchHooks Function()
        > {
  $$DeviceIdentitiesTableTableManager(
    _$AppDatabase db,
    $DeviceIdentitiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeviceIdentitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeviceIdentitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeviceIdentitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> deviceName = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<String> ed25519PrivateKeyB64 = const Value.absent(),
                Value<String> ed25519PublicKeyB64 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceIdentitiesCompanion(
                id: id,
                deviceId: deviceId,
                deviceName: deviceName,
                memberId: memberId,
                ed25519PrivateKeyB64: ed25519PrivateKeyB64,
                ed25519PublicKeyB64: ed25519PublicKeyB64,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deviceId,
                required String deviceName,
                required String memberId,
                required String ed25519PrivateKeyB64,
                required String ed25519PublicKeyB64,
                Value<int> rowid = const Value.absent(),
              }) => DeviceIdentitiesCompanion.insert(
                id: id,
                deviceId: deviceId,
                deviceName: deviceName,
                memberId: memberId,
                ed25519PrivateKeyB64: ed25519PrivateKeyB64,
                ed25519PublicKeyB64: ed25519PublicKeyB64,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeviceIdentitiesTable, DeviceIdentityRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DeviceIdentitiesTable,
                    DeviceIdentityRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DeviceIdentitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeviceIdentitiesTable,
      DeviceIdentityRow,
      $$DeviceIdentitiesTableFilterComposer,
      $$DeviceIdentitiesTableOrderingComposer,
      $$DeviceIdentitiesTableAnnotationComposer,
      $$DeviceIdentitiesTableCreateCompanionBuilder,
      $$DeviceIdentitiesTableUpdateCompanionBuilder,
      (
        DeviceIdentityRow,
        BaseReferences<
          _$AppDatabase,
          $DeviceIdentitiesTable,
          DeviceIdentityRow
        >,
      ),
      DeviceIdentityRow,
      PrefetchHooks Function()
    >;
typedef $$PairedDevicesTableCreateCompanionBuilder =
    PairedDevicesCompanion Function({
      required String deviceId,
      required String deviceName,
      required String memberId,
      required String publicKeyB64,
      required String sharedSecretB64,
      Value<String?> lastIp,
      Value<int?> lastPort,
      Value<String?> lastSyncedAtIso,
      Value<String> lastKnownPeerVectorJson,
      Value<int> rowid,
    });
typedef $$PairedDevicesTableUpdateCompanionBuilder =
    PairedDevicesCompanion Function({
      Value<String> deviceId,
      Value<String> deviceName,
      Value<String> memberId,
      Value<String> publicKeyB64,
      Value<String> sharedSecretB64,
      Value<String?> lastIp,
      Value<int?> lastPort,
      Value<String?> lastSyncedAtIso,
      Value<String> lastKnownPeerVectorJson,
      Value<int> rowid,
    });

class $$PairedDevicesTableFilterComposer
    extends Composer<_$AppDatabase, $PairedDevicesTable> {
  $$PairedDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publicKeyB64 => $composableBuilder(
    column: $table.publicKeyB64,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sharedSecretB64 => $composableBuilder(
    column: $table.sharedSecretB64,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastIp => $composableBuilder(
    column: $table.lastIp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPort => $composableBuilder(
    column: $table.lastPort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastSyncedAtIso => $composableBuilder(
    column: $table.lastSyncedAtIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastKnownPeerVectorJson => $composableBuilder(
    column: $table.lastKnownPeerVectorJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PairedDevicesTableOrderingComposer
    extends Composer<_$AppDatabase, $PairedDevicesTable> {
  $$PairedDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publicKeyB64 => $composableBuilder(
    column: $table.publicKeyB64,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sharedSecretB64 => $composableBuilder(
    column: $table.sharedSecretB64,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastIp => $composableBuilder(
    column: $table.lastIp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPort => $composableBuilder(
    column: $table.lastPort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastSyncedAtIso => $composableBuilder(
    column: $table.lastSyncedAtIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastKnownPeerVectorJson => $composableBuilder(
    column: $table.lastKnownPeerVectorJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PairedDevicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PairedDevicesTable> {
  $$PairedDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<String> get publicKeyB64 => $composableBuilder(
    column: $table.publicKeyB64,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sharedSecretB64 => $composableBuilder(
    column: $table.sharedSecretB64,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastIp =>
      $composableBuilder(column: $table.lastIp, builder: (column) => column);

  GeneratedColumn<int> get lastPort =>
      $composableBuilder(column: $table.lastPort, builder: (column) => column);

  GeneratedColumn<String> get lastSyncedAtIso => $composableBuilder(
    column: $table.lastSyncedAtIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastKnownPeerVectorJson => $composableBuilder(
    column: $table.lastKnownPeerVectorJson,
    builder: (column) => column,
  );
}

class $$PairedDevicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PairedDevicesTable,
          PairedDeviceRow,
          $$PairedDevicesTableFilterComposer,
          $$PairedDevicesTableOrderingComposer,
          $$PairedDevicesTableAnnotationComposer,
          $$PairedDevicesTableCreateCompanionBuilder,
          $$PairedDevicesTableUpdateCompanionBuilder,
          (
            PairedDeviceRow,
            BaseReferences<_$AppDatabase, $PairedDevicesTable, PairedDeviceRow>,
          ),
          PairedDeviceRow,
          PrefetchHooks Function()
        > {
  $$PairedDevicesTableTableManager(_$AppDatabase db, $PairedDevicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PairedDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PairedDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PairedDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> deviceId = const Value.absent(),
                Value<String> deviceName = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<String> publicKeyB64 = const Value.absent(),
                Value<String> sharedSecretB64 = const Value.absent(),
                Value<String?> lastIp = const Value.absent(),
                Value<int?> lastPort = const Value.absent(),
                Value<String?> lastSyncedAtIso = const Value.absent(),
                Value<String> lastKnownPeerVectorJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PairedDevicesCompanion(
                deviceId: deviceId,
                deviceName: deviceName,
                memberId: memberId,
                publicKeyB64: publicKeyB64,
                sharedSecretB64: sharedSecretB64,
                lastIp: lastIp,
                lastPort: lastPort,
                lastSyncedAtIso: lastSyncedAtIso,
                lastKnownPeerVectorJson: lastKnownPeerVectorJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String deviceId,
                required String deviceName,
                required String memberId,
                required String publicKeyB64,
                required String sharedSecretB64,
                Value<String?> lastIp = const Value.absent(),
                Value<int?> lastPort = const Value.absent(),
                Value<String?> lastSyncedAtIso = const Value.absent(),
                Value<String> lastKnownPeerVectorJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PairedDevicesCompanion.insert(
                deviceId: deviceId,
                deviceName: deviceName,
                memberId: memberId,
                publicKeyB64: publicKeyB64,
                sharedSecretB64: sharedSecretB64,
                lastIp: lastIp,
                lastPort: lastPort,
                lastSyncedAtIso: lastSyncedAtIso,
                lastKnownPeerVectorJson: lastKnownPeerVectorJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PairedDevicesTable, PairedDeviceRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PairedDevicesTable,
                    PairedDeviceRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PairedDevicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PairedDevicesTable,
      PairedDeviceRow,
      $$PairedDevicesTableFilterComposer,
      $$PairedDevicesTableOrderingComposer,
      $$PairedDevicesTableAnnotationComposer,
      $$PairedDevicesTableCreateCompanionBuilder,
      $$PairedDevicesTableUpdateCompanionBuilder,
      (
        PairedDeviceRow,
        BaseReferences<_$AppDatabase, $PairedDevicesTable, PairedDeviceRow>,
      ),
      PairedDeviceRow,
      PrefetchHooks Function()
    >;
typedef $$SyncOplogTableCreateCompanionBuilder = SyncOplogCompanion Function({
  required String id,
  required String originDeviceId,
  required int originSeq,
  required String hlc,
  required String senderMemberId,
  required String changeGroupId,
  required String tableNameCol,
  required String rowId,
  required String fieldName,
  required String valueJson,
  Value<int> rowid,
});
typedef $$SyncOplogTableUpdateCompanionBuilder = SyncOplogCompanion Function({
  Value<String> id,
  Value<String> originDeviceId,
  Value<int> originSeq,
  Value<String> hlc,
  Value<String> senderMemberId,
  Value<String> changeGroupId,
  Value<String> tableNameCol,
  Value<String> rowId,
  Value<String> fieldName,
  Value<String> valueJson,
  Value<int> rowid,
});

class $$SyncOplogTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOplogTable> {
  $$SyncOplogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originDeviceId => $composableBuilder(
    column: $table.originDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get originSeq => $composableBuilder(
    column: $table.originSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get senderMemberId => $composableBuilder(
    column: $table.senderMemberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeGroupId => $composableBuilder(
    column: $table.changeGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tableNameCol => $composableBuilder(
    column: $table.tableNameCol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncOplogTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOplogTable> {
  $$SyncOplogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originDeviceId => $composableBuilder(
    column: $table.originDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get originSeq => $composableBuilder(
    column: $table.originSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get senderMemberId => $composableBuilder(
    column: $table.senderMemberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeGroupId => $composableBuilder(
    column: $table.changeGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tableNameCol => $composableBuilder(
    column: $table.tableNameCol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncOplogTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOplogTable> {
  $$SyncOplogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get originDeviceId => $composableBuilder(
    column: $table.originDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get originSeq =>
      $composableBuilder(column: $table.originSeq, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get senderMemberId => $composableBuilder(
    column: $table.senderMemberId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get changeGroupId => $composableBuilder(
    column: $table.changeGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tableNameCol => $composableBuilder(
    column: $table.tableNameCol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<String> get fieldName =>
      $composableBuilder(column: $table.fieldName, builder: (column) => column);

  GeneratedColumn<String> get valueJson =>
      $composableBuilder(column: $table.valueJson, builder: (column) => column);
}

class $$SyncOplogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncOplogTable,
          SyncOplogRow,
          $$SyncOplogTableFilterComposer,
          $$SyncOplogTableOrderingComposer,
          $$SyncOplogTableAnnotationComposer,
          $$SyncOplogTableCreateCompanionBuilder,
          $$SyncOplogTableUpdateCompanionBuilder,
          (
            SyncOplogRow,
            BaseReferences<_$AppDatabase, $SyncOplogTable, SyncOplogRow>,
          ),
          SyncOplogRow,
          PrefetchHooks Function()
        > {
  $$SyncOplogTableTableManager(_$AppDatabase db, $SyncOplogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOplogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOplogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOplogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> originDeviceId = const Value.absent(),
                Value<int> originSeq = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> senderMemberId = const Value.absent(),
                Value<String> changeGroupId = const Value.absent(),
                Value<String> tableNameCol = const Value.absent(),
                Value<String> rowId = const Value.absent(),
                Value<String> fieldName = const Value.absent(),
                Value<String> valueJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncOplogCompanion(
                id: id,
                originDeviceId: originDeviceId,
                originSeq: originSeq,
                hlc: hlc,
                senderMemberId: senderMemberId,
                changeGroupId: changeGroupId,
                tableNameCol: tableNameCol,
                rowId: rowId,
                fieldName: fieldName,
                valueJson: valueJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String originDeviceId,
                required int originSeq,
                required String hlc,
                required String senderMemberId,
                required String changeGroupId,
                required String tableNameCol,
                required String rowId,
                required String fieldName,
                required String valueJson,
                Value<int> rowid = const Value.absent(),
              }) => SyncOplogCompanion.insert(
                id: id,
                originDeviceId: originDeviceId,
                originSeq: originSeq,
                hlc: hlc,
                senderMemberId: senderMemberId,
                changeGroupId: changeGroupId,
                tableNameCol: tableNameCol,
                rowId: rowId,
                fieldName: fieldName,
                valueJson: valueJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncOplogTable, SyncOplogRow>(table),
                  BaseReferences<_$AppDatabase, $SyncOplogTable, SyncOplogRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncOplogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncOplogTable,
      SyncOplogRow,
      $$SyncOplogTableFilterComposer,
      $$SyncOplogTableOrderingComposer,
      $$SyncOplogTableAnnotationComposer,
      $$SyncOplogTableCreateCompanionBuilder,
      $$SyncOplogTableUpdateCompanionBuilder,
      (
        SyncOplogRow,
        BaseReferences<_$AppDatabase, $SyncOplogTable, SyncOplogRow>,
      ),
      SyncOplogRow,
      PrefetchHooks Function()
    >;
typedef $$SyncFieldClocksTableCreateCompanionBuilder =
    SyncFieldClocksCompanion Function({
      required String tableNameCol,
      required String rowId,
      required String fieldName,
      required String hlc,
      required String valueJson,
      Value<int> rowid,
    });
typedef $$SyncFieldClocksTableUpdateCompanionBuilder =
    SyncFieldClocksCompanion Function({
      Value<String> tableNameCol,
      Value<String> rowId,
      Value<String> fieldName,
      Value<String> hlc,
      Value<String> valueJson,
      Value<int> rowid,
    });

class $$SyncFieldClocksTableFilterComposer
    extends Composer<_$AppDatabase, $SyncFieldClocksTable> {
  $$SyncFieldClocksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tableNameCol => $composableBuilder(
    column: $table.tableNameCol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncFieldClocksTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncFieldClocksTable> {
  $$SyncFieldClocksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tableNameCol => $composableBuilder(
    column: $table.tableNameCol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncFieldClocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncFieldClocksTable> {
  $$SyncFieldClocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tableNameCol => $composableBuilder(
    column: $table.tableNameCol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<String> get fieldName =>
      $composableBuilder(column: $table.fieldName, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get valueJson =>
      $composableBuilder(column: $table.valueJson, builder: (column) => column);
}

class $$SyncFieldClocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncFieldClocksTable,
          SyncFieldClockRow,
          $$SyncFieldClocksTableFilterComposer,
          $$SyncFieldClocksTableOrderingComposer,
          $$SyncFieldClocksTableAnnotationComposer,
          $$SyncFieldClocksTableCreateCompanionBuilder,
          $$SyncFieldClocksTableUpdateCompanionBuilder,
          (
            SyncFieldClockRow,
            BaseReferences<
              _$AppDatabase,
              $SyncFieldClocksTable,
              SyncFieldClockRow
            >,
          ),
          SyncFieldClockRow,
          PrefetchHooks Function()
        > {
  $$SyncFieldClocksTableTableManager(
    _$AppDatabase db,
    $SyncFieldClocksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncFieldClocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncFieldClocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncFieldClocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> tableNameCol = const Value.absent(),
                Value<String> rowId = const Value.absent(),
                Value<String> fieldName = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> valueJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncFieldClocksCompanion(
                tableNameCol: tableNameCol,
                rowId: rowId,
                fieldName: fieldName,
                hlc: hlc,
                valueJson: valueJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tableNameCol,
                required String rowId,
                required String fieldName,
                required String hlc,
                required String valueJson,
                Value<int> rowid = const Value.absent(),
              }) => SyncFieldClocksCompanion.insert(
                tableNameCol: tableNameCol,
                rowId: rowId,
                fieldName: fieldName,
                hlc: hlc,
                valueJson: valueJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncFieldClocksTable, SyncFieldClockRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncFieldClocksTable,
                    SyncFieldClockRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncFieldClocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncFieldClocksTable,
      SyncFieldClockRow,
      $$SyncFieldClocksTableFilterComposer,
      $$SyncFieldClocksTableOrderingComposer,
      $$SyncFieldClocksTableAnnotationComposer,
      $$SyncFieldClocksTableCreateCompanionBuilder,
      $$SyncFieldClocksTableUpdateCompanionBuilder,
      (
        SyncFieldClockRow,
        BaseReferences<_$AppDatabase, $SyncFieldClocksTable, SyncFieldClockRow>,
      ),
      SyncFieldClockRow,
      PrefetchHooks Function()
    >;
typedef $$SyncWatermarksTableCreateCompanionBuilder =
    SyncWatermarksCompanion Function({
      required String originDeviceId,
      required int highestOriginSeq,
      Value<int> rowid,
    });
typedef $$SyncWatermarksTableUpdateCompanionBuilder =
    SyncWatermarksCompanion Function({
      Value<String> originDeviceId,
      Value<int> highestOriginSeq,
      Value<int> rowid,
    });

class $$SyncWatermarksTableFilterComposer
    extends Composer<_$AppDatabase, $SyncWatermarksTable> {
  $$SyncWatermarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get originDeviceId => $composableBuilder(
    column: $table.originDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get highestOriginSeq => $composableBuilder(
    column: $table.highestOriginSeq,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncWatermarksTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncWatermarksTable> {
  $$SyncWatermarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get originDeviceId => $composableBuilder(
    column: $table.originDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get highestOriginSeq => $composableBuilder(
    column: $table.highestOriginSeq,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncWatermarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncWatermarksTable> {
  $$SyncWatermarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get originDeviceId => $composableBuilder(
    column: $table.originDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get highestOriginSeq => $composableBuilder(
    column: $table.highestOriginSeq,
    builder: (column) => column,
  );
}

class $$SyncWatermarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncWatermarksTable,
          SyncWatermarkRow,
          $$SyncWatermarksTableFilterComposer,
          $$SyncWatermarksTableOrderingComposer,
          $$SyncWatermarksTableAnnotationComposer,
          $$SyncWatermarksTableCreateCompanionBuilder,
          $$SyncWatermarksTableUpdateCompanionBuilder,
          (
            SyncWatermarkRow,
            BaseReferences<
              _$AppDatabase,
              $SyncWatermarksTable,
              SyncWatermarkRow
            >,
          ),
          SyncWatermarkRow,
          PrefetchHooks Function()
        > {
  $$SyncWatermarksTableTableManager(
    _$AppDatabase db,
    $SyncWatermarksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncWatermarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncWatermarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncWatermarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> originDeviceId = const Value.absent(),
                Value<int> highestOriginSeq = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncWatermarksCompanion(
                originDeviceId: originDeviceId,
                highestOriginSeq: highestOriginSeq,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String originDeviceId,
                required int highestOriginSeq,
                Value<int> rowid = const Value.absent(),
              }) => SyncWatermarksCompanion.insert(
                originDeviceId: originDeviceId,
                highestOriginSeq: highestOriginSeq,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncWatermarksTable, SyncWatermarkRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncWatermarksTable,
                    SyncWatermarkRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncWatermarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncWatermarksTable,
      SyncWatermarkRow,
      $$SyncWatermarksTableFilterComposer,
      $$SyncWatermarksTableOrderingComposer,
      $$SyncWatermarksTableAnnotationComposer,
      $$SyncWatermarksTableCreateCompanionBuilder,
      $$SyncWatermarksTableUpdateCompanionBuilder,
      (
        SyncWatermarkRow,
        BaseReferences<_$AppDatabase, $SyncWatermarksTable, SyncWatermarkRow>,
      ),
      SyncWatermarkRow,
      PrefetchHooks Function()
    >;
typedef $$SyncConflictsTableCreateCompanionBuilder =
    SyncConflictsCompanion Function({
      required String id,
      required String changeGroupId,
      required String ruleCode,
      required String description,
      required String payloadJson,
      required String createdAtIso,
      Value<bool> resolved,
      Value<int> rowid,
    });
typedef $$SyncConflictsTableUpdateCompanionBuilder =
    SyncConflictsCompanion Function({
      Value<String> id,
      Value<String> changeGroupId,
      Value<String> ruleCode,
      Value<String> description,
      Value<String> payloadJson,
      Value<String> createdAtIso,
      Value<bool> resolved,
      Value<int> rowid,
    });

class $$SyncConflictsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncConflictsTable> {
  $$SyncConflictsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeGroupId => $composableBuilder(
    column: $table.changeGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleCode => $composableBuilder(
    column: $table.ruleCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAtIso => $composableBuilder(
    column: $table.createdAtIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get resolved => $composableBuilder(
    column: $table.resolved,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncConflictsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncConflictsTable> {
  $$SyncConflictsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeGroupId => $composableBuilder(
    column: $table.changeGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleCode => $composableBuilder(
    column: $table.ruleCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAtIso => $composableBuilder(
    column: $table.createdAtIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get resolved => $composableBuilder(
    column: $table.resolved,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncConflictsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncConflictsTable> {
  $$SyncConflictsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get changeGroupId => $composableBuilder(
    column: $table.changeGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ruleCode =>
      $composableBuilder(column: $table.ruleCode, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAtIso => $composableBuilder(
    column: $table.createdAtIso,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get resolved =>
      $composableBuilder(column: $table.resolved, builder: (column) => column);
}

class $$SyncConflictsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncConflictsTable,
          SyncConflictRow,
          $$SyncConflictsTableFilterComposer,
          $$SyncConflictsTableOrderingComposer,
          $$SyncConflictsTableAnnotationComposer,
          $$SyncConflictsTableCreateCompanionBuilder,
          $$SyncConflictsTableUpdateCompanionBuilder,
          (
            SyncConflictRow,
            BaseReferences<_$AppDatabase, $SyncConflictsTable, SyncConflictRow>,
          ),
          SyncConflictRow,
          PrefetchHooks Function()
        > {
  $$SyncConflictsTableTableManager(_$AppDatabase db, $SyncConflictsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncConflictsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncConflictsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncConflictsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> changeGroupId = const Value.absent(),
                Value<String> ruleCode = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> createdAtIso = const Value.absent(),
                Value<bool> resolved = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncConflictsCompanion(
                id: id,
                changeGroupId: changeGroupId,
                ruleCode: ruleCode,
                description: description,
                payloadJson: payloadJson,
                createdAtIso: createdAtIso,
                resolved: resolved,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String changeGroupId,
                required String ruleCode,
                required String description,
                required String payloadJson,
                required String createdAtIso,
                Value<bool> resolved = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncConflictsCompanion.insert(
                id: id,
                changeGroupId: changeGroupId,
                ruleCode: ruleCode,
                description: description,
                payloadJson: payloadJson,
                createdAtIso: createdAtIso,
                resolved: resolved,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncConflictsTable, SyncConflictRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncConflictsTable,
                    SyncConflictRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncConflictsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncConflictsTable,
      SyncConflictRow,
      $$SyncConflictsTableFilterComposer,
      $$SyncConflictsTableOrderingComposer,
      $$SyncConflictsTableAnnotationComposer,
      $$SyncConflictsTableCreateCompanionBuilder,
      $$SyncConflictsTableUpdateCompanionBuilder,
      (
        SyncConflictRow,
        BaseReferences<_$AppDatabase, $SyncConflictsTable, SyncConflictRow>,
      ),
      SyncConflictRow,
      PrefetchHooks Function()
    >;
typedef $$PropertiesTableCreateCompanionBuilder = PropertiesCompanion Function({
  required String id,
  required String name,
  Value<String> address,
  Value<String> notes,
  Value<bool> isDeleted,
  required String updatedAtHlc,
  Value<int> rowid,
});
typedef $$PropertiesTableUpdateCompanionBuilder = PropertiesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> address,
  Value<String> notes,
  Value<bool> isDeleted,
  Value<String> updatedAtHlc,
  Value<int> rowid,
});

class $$PropertiesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PropertiesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PropertiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$PropertiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertiesTable,
          PropertyRow,
          $$PropertiesTableFilterComposer,
          $$PropertiesTableOrderingComposer,
          $$PropertiesTableAnnotationComposer,
          $$PropertiesTableCreateCompanionBuilder,
          $$PropertiesTableUpdateCompanionBuilder,
          (
            PropertyRow,
            BaseReferences<_$AppDatabase, $PropertiesTable, PropertyRow>,
          ),
          PropertyRow,
          PrefetchHooks Function()
        > {
  $$PropertiesTableTableManager(_$AppDatabase db, $PropertiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion(
                id: id,
                name: name,
                address: address,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> address = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion.insert(
                id: id,
                name: name,
                address: address,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertiesTable, PropertyRow>(table),
                  BaseReferences<_$AppDatabase, $PropertiesTable, PropertyRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PropertiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertiesTable,
      PropertyRow,
      $$PropertiesTableFilterComposer,
      $$PropertiesTableOrderingComposer,
      $$PropertiesTableAnnotationComposer,
      $$PropertiesTableCreateCompanionBuilder,
      $$PropertiesTableUpdateCompanionBuilder,
      (
        PropertyRow,
        BaseReferences<_$AppDatabase, $PropertiesTable, PropertyRow>,
      ),
      PropertyRow,
      PrefetchHooks Function()
    >;
typedef $$UnitsTableCreateCompanionBuilder = UnitsCompanion Function({
  required String id,
  required String propertyId,
  required String label,
  Value<String> notes,
  Value<bool> isDeleted,
  required String updatedAtHlc,
  Value<int> rowid,
});
typedef $$UnitsTableUpdateCompanionBuilder = UnitsCompanion Function({
  Value<String> id,
  Value<String> propertyId,
  Value<String> label,
  Value<String> notes,
  Value<bool> isDeleted,
  Value<String> updatedAtHlc,
  Value<int> rowid,
});

class $$UnitsTableFilterComposer extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UnitsTableOrderingComposer
    extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UnitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get propertyId => $composableBuilder(
    column: $table.propertyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$UnitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UnitsTable,
          UnitRow,
          $$UnitsTableFilterComposer,
          $$UnitsTableOrderingComposer,
          $$UnitsTableAnnotationComposer,
          $$UnitsTableCreateCompanionBuilder,
          $$UnitsTableUpdateCompanionBuilder,
          (UnitRow, BaseReferences<_$AppDatabase, $UnitsTable, UnitRow>),
          UnitRow,
          PrefetchHooks Function()
        > {
  $$UnitsTableTableManager(_$AppDatabase db, $UnitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UnitsCompanion(
                id: id,
                propertyId: propertyId,
                label: label,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required String label,
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => UnitsCompanion.insert(
                id: id,
                propertyId: propertyId,
                label: label,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UnitsTable, UnitRow>(table),
                  BaseReferences<_$AppDatabase, $UnitsTable, UnitRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UnitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UnitsTable,
      UnitRow,
      $$UnitsTableFilterComposer,
      $$UnitsTableOrderingComposer,
      $$UnitsTableAnnotationComposer,
      $$UnitsTableCreateCompanionBuilder,
      $$UnitsTableUpdateCompanionBuilder,
      (UnitRow, BaseReferences<_$AppDatabase, $UnitsTable, UnitRow>),
      UnitRow,
      PrefetchHooks Function()
    >;
typedef $$TenantsTableCreateCompanionBuilder = TenantsCompanion Function({
  required String id,
  required String name,
  Value<String> phone,
  Value<String> notes,
  Value<bool> isDeleted,
  required String updatedAtHlc,
  Value<int> rowid,
});
typedef $$TenantsTableUpdateCompanionBuilder = TenantsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> phone,
  Value<String> notes,
  Value<bool> isDeleted,
  Value<String> updatedAtHlc,
  Value<int> rowid,
});

class $$TenantsTableFilterComposer
    extends Composer<_$AppDatabase, $TenantsTable> {
  $$TenantsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TenantsTableOrderingComposer
    extends Composer<_$AppDatabase, $TenantsTable> {
  $$TenantsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TenantsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TenantsTable> {
  $$TenantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$TenantsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TenantsTable,
          TenantRow,
          $$TenantsTableFilterComposer,
          $$TenantsTableOrderingComposer,
          $$TenantsTableAnnotationComposer,
          $$TenantsTableCreateCompanionBuilder,
          $$TenantsTableUpdateCompanionBuilder,
          (TenantRow, BaseReferences<_$AppDatabase, $TenantsTable, TenantRow>),
          TenantRow,
          PrefetchHooks Function()
        > {
  $$TenantsTableTableManager(_$AppDatabase db, $TenantsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TenantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TenantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TenantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TenantsCompanion(
                id: id,
                name: name,
                phone: phone,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> phone = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => TenantsCompanion.insert(
                id: id,
                name: name,
                phone: phone,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TenantsTable, TenantRow>(table),
                  BaseReferences<_$AppDatabase, $TenantsTable, TenantRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TenantsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TenantsTable,
      TenantRow,
      $$TenantsTableFilterComposer,
      $$TenantsTableOrderingComposer,
      $$TenantsTableAnnotationComposer,
      $$TenantsTableCreateCompanionBuilder,
      $$TenantsTableUpdateCompanionBuilder,
      (TenantRow, BaseReferences<_$AppDatabase, $TenantsTable, TenantRow>),
      TenantRow,
      PrefetchHooks Function()
    >;
typedef $$LeasesTableCreateCompanionBuilder = LeasesCompanion Function({
  required String id,
  required String unitId,
  required String tenantId,
  required int rentPaise,
  Value<int> dueDay,
  required String startDateIso,
  Value<String?> endDateIso,
  Value<int> depositAgreedPaise,
  Value<String> status,
  Value<bool> isDeleted,
  required String updatedAtHlc,
  Value<int> rowid,
});
typedef $$LeasesTableUpdateCompanionBuilder = LeasesCompanion Function({
  Value<String> id,
  Value<String> unitId,
  Value<String> tenantId,
  Value<int> rentPaise,
  Value<int> dueDay,
  Value<String> startDateIso,
  Value<String?> endDateIso,
  Value<int> depositAgreedPaise,
  Value<String> status,
  Value<bool> isDeleted,
  Value<String> updatedAtHlc,
  Value<int> rowid,
});

class $$LeasesTableFilterComposer
    extends Composer<_$AppDatabase, $LeasesTable> {
  $$LeasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitId => $composableBuilder(
    column: $table.unitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rentPaise => $composableBuilder(
    column: $table.rentPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get depositAgreedPaise => $composableBuilder(
    column: $table.depositAgreedPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LeasesTableOrderingComposer
    extends Composer<_$AppDatabase, $LeasesTable> {
  $$LeasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitId => $composableBuilder(
    column: $table.unitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rentPaise => $composableBuilder(
    column: $table.rentPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get depositAgreedPaise => $composableBuilder(
    column: $table.depositAgreedPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LeasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LeasesTable> {
  $$LeasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get unitId =>
      $composableBuilder(column: $table.unitId, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<int> get rentPaise =>
      $composableBuilder(column: $table.rentPaise, builder: (column) => column);

  GeneratedColumn<int> get dueDay =>
      $composableBuilder(column: $table.dueDay, builder: (column) => column);

  GeneratedColumn<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<int> get depositAgreedPaise => $composableBuilder(
    column: $table.depositAgreedPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$LeasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LeasesTable,
          LeaseRow,
          $$LeasesTableFilterComposer,
          $$LeasesTableOrderingComposer,
          $$LeasesTableAnnotationComposer,
          $$LeasesTableCreateCompanionBuilder,
          $$LeasesTableUpdateCompanionBuilder,
          (LeaseRow, BaseReferences<_$AppDatabase, $LeasesTable, LeaseRow>),
          LeaseRow,
          PrefetchHooks Function()
        > {
  $$LeasesTableTableManager(_$AppDatabase db, $LeasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LeasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LeasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LeasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> unitId = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<int> rentPaise = const Value.absent(),
                Value<int> dueDay = const Value.absent(),
                Value<String> startDateIso = const Value.absent(),
                Value<String?> endDateIso = const Value.absent(),
                Value<int> depositAgreedPaise = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LeasesCompanion(
                id: id,
                unitId: unitId,
                tenantId: tenantId,
                rentPaise: rentPaise,
                dueDay: dueDay,
                startDateIso: startDateIso,
                endDateIso: endDateIso,
                depositAgreedPaise: depositAgreedPaise,
                status: status,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String unitId,
                required String tenantId,
                required int rentPaise,
                Value<int> dueDay = const Value.absent(),
                required String startDateIso,
                Value<String?> endDateIso = const Value.absent(),
                Value<int> depositAgreedPaise = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => LeasesCompanion.insert(
                id: id,
                unitId: unitId,
                tenantId: tenantId,
                rentPaise: rentPaise,
                dueDay: dueDay,
                startDateIso: startDateIso,
                endDateIso: endDateIso,
                depositAgreedPaise: depositAgreedPaise,
                status: status,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LeasesTable, LeaseRow>(table),
                  BaseReferences<_$AppDatabase, $LeasesTable, LeaseRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LeasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LeasesTable,
      LeaseRow,
      $$LeasesTableFilterComposer,
      $$LeasesTableOrderingComposer,
      $$LeasesTableAnnotationComposer,
      $$LeasesTableCreateCompanionBuilder,
      $$LeasesTableUpdateCompanionBuilder,
      (LeaseRow, BaseReferences<_$AppDatabase, $LeasesTable, LeaseRow>),
      LeaseRow,
      PrefetchHooks Function()
    >;
typedef $$RentChargesTableCreateCompanionBuilder =
    RentChargesCompanion Function({
      required String id,
      required String leaseId,
      required String monthKey,
      required String dueDateIso,
      required int amountPaise,
      required String status,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$RentChargesTableUpdateCompanionBuilder =
    RentChargesCompanion Function({
      Value<String> id,
      Value<String> leaseId,
      Value<String> monthKey,
      Value<String> dueDateIso,
      Value<int> amountPaise,
      Value<String> status,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$RentChargesTableFilterComposer
    extends Composer<_$AppDatabase, $RentChargesTable> {
  $$RentChargesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaseId => $composableBuilder(
    column: $table.leaseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monthKey => $composableBuilder(
    column: $table.monthKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RentChargesTableOrderingComposer
    extends Composer<_$AppDatabase, $RentChargesTable> {
  $$RentChargesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaseId => $composableBuilder(
    column: $table.leaseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monthKey => $composableBuilder(
    column: $table.monthKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RentChargesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RentChargesTable> {
  $$RentChargesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get leaseId =>
      $composableBuilder(column: $table.leaseId, builder: (column) => column);

  GeneratedColumn<String> get monthKey =>
      $composableBuilder(column: $table.monthKey, builder: (column) => column);

  GeneratedColumn<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$RentChargesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RentChargesTable,
          RentChargeRow,
          $$RentChargesTableFilterComposer,
          $$RentChargesTableOrderingComposer,
          $$RentChargesTableAnnotationComposer,
          $$RentChargesTableCreateCompanionBuilder,
          $$RentChargesTableUpdateCompanionBuilder,
          (
            RentChargeRow,
            BaseReferences<_$AppDatabase, $RentChargesTable, RentChargeRow>,
          ),
          RentChargeRow,
          PrefetchHooks Function()
        > {
  $$RentChargesTableTableManager(_$AppDatabase db, $RentChargesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RentChargesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RentChargesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RentChargesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> leaseId = const Value.absent(),
                Value<String> monthKey = const Value.absent(),
                Value<String> dueDateIso = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RentChargesCompanion(
                id: id,
                leaseId: leaseId,
                monthKey: monthKey,
                dueDateIso: dueDateIso,
                amountPaise: amountPaise,
                status: status,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String leaseId,
                required String monthKey,
                required String dueDateIso,
                required int amountPaise,
                required String status,
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => RentChargesCompanion.insert(
                id: id,
                leaseId: leaseId,
                monthKey: monthKey,
                dueDateIso: dueDateIso,
                amountPaise: amountPaise,
                status: status,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RentChargesTable, RentChargeRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RentChargesTable,
                    RentChargeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RentChargesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RentChargesTable,
      RentChargeRow,
      $$RentChargesTableFilterComposer,
      $$RentChargesTableOrderingComposer,
      $$RentChargesTableAnnotationComposer,
      $$RentChargesTableCreateCompanionBuilder,
      $$RentChargesTableUpdateCompanionBuilder,
      (
        RentChargeRow,
        BaseReferences<_$AppDatabase, $RentChargesTable, RentChargeRow>,
      ),
      RentChargeRow,
      PrefetchHooks Function()
    >;
typedef $$RentPaymentsTableCreateCompanionBuilder =
    RentPaymentsCompanion Function({
      required String id,
      required String leaseId,
      required String tenantId,
      required int amountPaise,
      required String dateIso,
      required String accountId,
      Value<String> paymentMethod,
      Value<String> note,
      Value<String?> linkedFinanceTxnId,
      Value<bool> isVoid,
      Value<bool> isDeleted,
      required String createdByMemberId,
      required String updatedByMemberId,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$RentPaymentsTableUpdateCompanionBuilder =
    RentPaymentsCompanion Function({
      Value<String> id,
      Value<String> leaseId,
      Value<String> tenantId,
      Value<int> amountPaise,
      Value<String> dateIso,
      Value<String> accountId,
      Value<String> paymentMethod,
      Value<String> note,
      Value<String?> linkedFinanceTxnId,
      Value<bool> isVoid,
      Value<bool> isDeleted,
      Value<String> createdByMemberId,
      Value<String> updatedByMemberId,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$RentPaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $RentPaymentsTable> {
  $$RentPaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaseId => $composableBuilder(
    column: $table.leaseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedFinanceTxnId => $composableBuilder(
    column: $table.linkedFinanceTxnId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVoid => $composableBuilder(
    column: $table.isVoid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RentPaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $RentPaymentsTable> {
  $$RentPaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaseId => $composableBuilder(
    column: $table.leaseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedFinanceTxnId => $composableBuilder(
    column: $table.linkedFinanceTxnId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVoid => $composableBuilder(
    column: $table.isVoid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RentPaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RentPaymentsTable> {
  $$RentPaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get leaseId =>
      $composableBuilder(column: $table.leaseId, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get linkedFinanceTxnId => $composableBuilder(
    column: $table.linkedFinanceTxnId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVoid =>
      $composableBuilder(column: $table.isVoid, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdByMemberId => $composableBuilder(
    column: $table.createdByMemberId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedByMemberId => $composableBuilder(
    column: $table.updatedByMemberId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$RentPaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RentPaymentsTable,
          RentPaymentRow,
          $$RentPaymentsTableFilterComposer,
          $$RentPaymentsTableOrderingComposer,
          $$RentPaymentsTableAnnotationComposer,
          $$RentPaymentsTableCreateCompanionBuilder,
          $$RentPaymentsTableUpdateCompanionBuilder,
          (
            RentPaymentRow,
            BaseReferences<_$AppDatabase, $RentPaymentsTable, RentPaymentRow>,
          ),
          RentPaymentRow,
          PrefetchHooks Function()
        > {
  $$RentPaymentsTableTableManager(_$AppDatabase db, $RentPaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RentPaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RentPaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RentPaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> leaseId = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String?> linkedFinanceTxnId = const Value.absent(),
                Value<bool> isVoid = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdByMemberId = const Value.absent(),
                Value<String> updatedByMemberId = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RentPaymentsCompanion(
                id: id,
                leaseId: leaseId,
                tenantId: tenantId,
                amountPaise: amountPaise,
                dateIso: dateIso,
                accountId: accountId,
                paymentMethod: paymentMethod,
                note: note,
                linkedFinanceTxnId: linkedFinanceTxnId,
                isVoid: isVoid,
                isDeleted: isDeleted,
                createdByMemberId: createdByMemberId,
                updatedByMemberId: updatedByMemberId,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String leaseId,
                required String tenantId,
                required int amountPaise,
                required String dateIso,
                required String accountId,
                Value<String> paymentMethod = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String?> linkedFinanceTxnId = const Value.absent(),
                Value<bool> isVoid = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String createdByMemberId,
                required String updatedByMemberId,
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => RentPaymentsCompanion.insert(
                id: id,
                leaseId: leaseId,
                tenantId: tenantId,
                amountPaise: amountPaise,
                dateIso: dateIso,
                accountId: accountId,
                paymentMethod: paymentMethod,
                note: note,
                linkedFinanceTxnId: linkedFinanceTxnId,
                isVoid: isVoid,
                isDeleted: isDeleted,
                createdByMemberId: createdByMemberId,
                updatedByMemberId: updatedByMemberId,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RentPaymentsTable, RentPaymentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RentPaymentsTable,
                    RentPaymentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RentPaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RentPaymentsTable,
      RentPaymentRow,
      $$RentPaymentsTableFilterComposer,
      $$RentPaymentsTableOrderingComposer,
      $$RentPaymentsTableAnnotationComposer,
      $$RentPaymentsTableCreateCompanionBuilder,
      $$RentPaymentsTableUpdateCompanionBuilder,
      (
        RentPaymentRow,
        BaseReferences<_$AppDatabase, $RentPaymentsTable, RentPaymentRow>,
      ),
      RentPaymentRow,
      PrefetchHooks Function()
    >;
typedef $$RentAllocationsTableCreateCompanionBuilder =
    RentAllocationsCompanion Function({
      required String id,
      required String paymentId,
      required String chargeId,
      required int allocatedPaise,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$RentAllocationsTableUpdateCompanionBuilder =
    RentAllocationsCompanion Function({
      Value<String> id,
      Value<String> paymentId,
      Value<String> chargeId,
      Value<int> allocatedPaise,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$RentAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $RentAllocationsTable> {
  $$RentAllocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentId => $composableBuilder(
    column: $table.paymentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chargeId => $composableBuilder(
    column: $table.chargeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get allocatedPaise => $composableBuilder(
    column: $table.allocatedPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RentAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $RentAllocationsTable> {
  $$RentAllocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentId => $composableBuilder(
    column: $table.paymentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chargeId => $composableBuilder(
    column: $table.chargeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get allocatedPaise => $composableBuilder(
    column: $table.allocatedPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RentAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RentAllocationsTable> {
  $$RentAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get paymentId =>
      $composableBuilder(column: $table.paymentId, builder: (column) => column);

  GeneratedColumn<String> get chargeId =>
      $composableBuilder(column: $table.chargeId, builder: (column) => column);

  GeneratedColumn<int> get allocatedPaise => $composableBuilder(
    column: $table.allocatedPaise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$RentAllocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RentAllocationsTable,
          RentAllocationRow,
          $$RentAllocationsTableFilterComposer,
          $$RentAllocationsTableOrderingComposer,
          $$RentAllocationsTableAnnotationComposer,
          $$RentAllocationsTableCreateCompanionBuilder,
          $$RentAllocationsTableUpdateCompanionBuilder,
          (
            RentAllocationRow,
            BaseReferences<
              _$AppDatabase,
              $RentAllocationsTable,
              RentAllocationRow
            >,
          ),
          RentAllocationRow,
          PrefetchHooks Function()
        > {
  $$RentAllocationsTableTableManager(
    _$AppDatabase db,
    $RentAllocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RentAllocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RentAllocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RentAllocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> paymentId = const Value.absent(),
                Value<String> chargeId = const Value.absent(),
                Value<int> allocatedPaise = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RentAllocationsCompanion(
                id: id,
                paymentId: paymentId,
                chargeId: chargeId,
                allocatedPaise: allocatedPaise,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String paymentId,
                required String chargeId,
                required int allocatedPaise,
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => RentAllocationsCompanion.insert(
                id: id,
                paymentId: paymentId,
                chargeId: chargeId,
                allocatedPaise: allocatedPaise,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RentAllocationsTable, RentAllocationRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RentAllocationsTable,
                    RentAllocationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RentAllocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RentAllocationsTable,
      RentAllocationRow,
      $$RentAllocationsTableFilterComposer,
      $$RentAllocationsTableOrderingComposer,
      $$RentAllocationsTableAnnotationComposer,
      $$RentAllocationsTableCreateCompanionBuilder,
      $$RentAllocationsTableUpdateCompanionBuilder,
      (
        RentAllocationRow,
        BaseReferences<_$AppDatabase, $RentAllocationsTable, RentAllocationRow>,
      ),
      RentAllocationRow,
      PrefetchHooks Function()
    >;
typedef $$DepositEntriesTableCreateCompanionBuilder =
    DepositEntriesCompanion Function({
      required String id,
      required String leaseId,
      required String entryType,
      required int amountPaise,
      required String dateIso,
      Value<String?> accountId,
      Value<String?> linkedFinanceTxnId,
      Value<String> note,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$DepositEntriesTableUpdateCompanionBuilder =
    DepositEntriesCompanion Function({
      Value<String> id,
      Value<String> leaseId,
      Value<String> entryType,
      Value<int> amountPaise,
      Value<String> dateIso,
      Value<String?> accountId,
      Value<String?> linkedFinanceTxnId,
      Value<String> note,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$DepositEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DepositEntriesTable> {
  $$DepositEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaseId => $composableBuilder(
    column: $table.leaseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedFinanceTxnId => $composableBuilder(
    column: $table.linkedFinanceTxnId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DepositEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DepositEntriesTable> {
  $$DepositEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaseId => $composableBuilder(
    column: $table.leaseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedFinanceTxnId => $composableBuilder(
    column: $table.linkedFinanceTxnId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DepositEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepositEntriesTable> {
  $$DepositEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get leaseId =>
      $composableBuilder(column: $table.leaseId, builder: (column) => column);

  GeneratedColumn<String> get entryType =>
      $composableBuilder(column: $table.entryType, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get linkedFinanceTxnId => $composableBuilder(
    column: $table.linkedFinanceTxnId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$DepositEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DepositEntriesTable,
          DepositEntryRow,
          $$DepositEntriesTableFilterComposer,
          $$DepositEntriesTableOrderingComposer,
          $$DepositEntriesTableAnnotationComposer,
          $$DepositEntriesTableCreateCompanionBuilder,
          $$DepositEntriesTableUpdateCompanionBuilder,
          (
            DepositEntryRow,
            BaseReferences<
              _$AppDatabase,
              $DepositEntriesTable,
              DepositEntryRow
            >,
          ),
          DepositEntryRow,
          PrefetchHooks Function()
        > {
  $$DepositEntriesTableTableManager(
    _$AppDatabase db,
    $DepositEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepositEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepositEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepositEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> leaseId = const Value.absent(),
                Value<String> entryType = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<String?> accountId = const Value.absent(),
                Value<String?> linkedFinanceTxnId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DepositEntriesCompanion(
                id: id,
                leaseId: leaseId,
                entryType: entryType,
                amountPaise: amountPaise,
                dateIso: dateIso,
                accountId: accountId,
                linkedFinanceTxnId: linkedFinanceTxnId,
                note: note,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String leaseId,
                required String entryType,
                required int amountPaise,
                required String dateIso,
                Value<String?> accountId = const Value.absent(),
                Value<String?> linkedFinanceTxnId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => DepositEntriesCompanion.insert(
                id: id,
                leaseId: leaseId,
                entryType: entryType,
                amountPaise: amountPaise,
                dateIso: dateIso,
                accountId: accountId,
                linkedFinanceTxnId: linkedFinanceTxnId,
                note: note,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DepositEntriesTable, DepositEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DepositEntriesTable,
                    DepositEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DepositEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DepositEntriesTable,
      DepositEntryRow,
      $$DepositEntriesTableFilterComposer,
      $$DepositEntriesTableOrderingComposer,
      $$DepositEntriesTableAnnotationComposer,
      $$DepositEntriesTableCreateCompanionBuilder,
      $$DepositEntriesTableUpdateCompanionBuilder,
      (
        DepositEntryRow,
        BaseReferences<_$AppDatabase, $DepositEntriesTable, DepositEntryRow>,
      ),
      DepositEntryRow,
      PrefetchHooks Function()
    >;
typedef $$BudgetAllocationsTableCreateCompanionBuilder =
    BudgetAllocationsCompanion Function({
      required String id,
      required String monthKey,
      required String categoryId,
      required int assignedPaise,
      Value<bool> carryNegative,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$BudgetAllocationsTableUpdateCompanionBuilder =
    BudgetAllocationsCompanion Function({
      Value<String> id,
      Value<String> monthKey,
      Value<String> categoryId,
      Value<int> assignedPaise,
      Value<bool> carryNegative,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$BudgetAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $BudgetAllocationsTable> {
  $$BudgetAllocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monthKey => $composableBuilder(
    column: $table.monthKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get assignedPaise => $composableBuilder(
    column: $table.assignedPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get carryNegative => $composableBuilder(
    column: $table.carryNegative,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BudgetAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $BudgetAllocationsTable> {
  $$BudgetAllocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monthKey => $composableBuilder(
    column: $table.monthKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get assignedPaise => $composableBuilder(
    column: $table.assignedPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get carryNegative => $composableBuilder(
    column: $table.carryNegative,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BudgetAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BudgetAllocationsTable> {
  $$BudgetAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get monthKey =>
      $composableBuilder(column: $table.monthKey, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get assignedPaise => $composableBuilder(
    column: $table.assignedPaise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get carryNegative => $composableBuilder(
    column: $table.carryNegative,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$BudgetAllocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BudgetAllocationsTable,
          BudgetAllocationRow,
          $$BudgetAllocationsTableFilterComposer,
          $$BudgetAllocationsTableOrderingComposer,
          $$BudgetAllocationsTableAnnotationComposer,
          $$BudgetAllocationsTableCreateCompanionBuilder,
          $$BudgetAllocationsTableUpdateCompanionBuilder,
          (
            BudgetAllocationRow,
            BaseReferences<
              _$AppDatabase,
              $BudgetAllocationsTable,
              BudgetAllocationRow
            >,
          ),
          BudgetAllocationRow,
          PrefetchHooks Function()
        > {
  $$BudgetAllocationsTableTableManager(
    _$AppDatabase db,
    $BudgetAllocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetAllocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetAllocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetAllocationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> monthKey = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<int> assignedPaise = const Value.absent(),
                Value<bool> carryNegative = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetAllocationsCompanion(
                id: id,
                monthKey: monthKey,
                categoryId: categoryId,
                assignedPaise: assignedPaise,
                carryNegative: carryNegative,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String monthKey,
                required String categoryId,
                required int assignedPaise,
                Value<bool> carryNegative = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => BudgetAllocationsCompanion.insert(
                id: id,
                monthKey: monthKey,
                categoryId: categoryId,
                assignedPaise: assignedPaise,
                carryNegative: carryNegative,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BudgetAllocationsTable, BudgetAllocationRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $BudgetAllocationsTable,
                    BudgetAllocationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BudgetAllocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BudgetAllocationsTable,
      BudgetAllocationRow,
      $$BudgetAllocationsTableFilterComposer,
      $$BudgetAllocationsTableOrderingComposer,
      $$BudgetAllocationsTableAnnotationComposer,
      $$BudgetAllocationsTableCreateCompanionBuilder,
      $$BudgetAllocationsTableUpdateCompanionBuilder,
      (
        BudgetAllocationRow,
        BaseReferences<
          _$AppDatabase,
          $BudgetAllocationsTable,
          BudgetAllocationRow
        >,
      ),
      BudgetAllocationRow,
      PrefetchHooks Function()
    >;
typedef $$RecurringSchedulesTableCreateCompanionBuilder =
    RecurringSchedulesCompanion Function({
      required String id,
      required String title,
      required String type,
      required String accountId,
      Value<String?> toAccountId,
      Value<String?> categoryId,
      required int amountPaise,
      required String frequency,
      Value<int> intervalN,
      Value<int> anchorDay,
      required String startDateIso,
      Value<String?> endDateIso,
      Value<bool> isActive,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$RecurringSchedulesTableUpdateCompanionBuilder =
    RecurringSchedulesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> type,
      Value<String> accountId,
      Value<String?> toAccountId,
      Value<String?> categoryId,
      Value<int> amountPaise,
      Value<String> frequency,
      Value<int> intervalN,
      Value<int> anchorDay,
      Value<String> startDateIso,
      Value<String?> endDateIso,
      Value<bool> isActive,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$RecurringSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $RecurringSchedulesTable> {
  $$RecurringSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toAccountId => $composableBuilder(
    column: $table.toAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalN => $composableBuilder(
    column: $table.intervalN,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anchorDay => $composableBuilder(
    column: $table.anchorDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecurringSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurringSchedulesTable> {
  $$RecurringSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toAccountId => $composableBuilder(
    column: $table.toAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalN => $composableBuilder(
    column: $table.intervalN,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anchorDay => $composableBuilder(
    column: $table.anchorDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecurringSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurringSchedulesTable> {
  $$RecurringSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get toAccountId => $composableBuilder(
    column: $table.toAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get intervalN =>
      $composableBuilder(column: $table.intervalN, builder: (column) => column);

  GeneratedColumn<int> get anchorDay =>
      $composableBuilder(column: $table.anchorDay, builder: (column) => column);

  GeneratedColumn<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$RecurringSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecurringSchedulesTable,
          RecurringScheduleRow,
          $$RecurringSchedulesTableFilterComposer,
          $$RecurringSchedulesTableOrderingComposer,
          $$RecurringSchedulesTableAnnotationComposer,
          $$RecurringSchedulesTableCreateCompanionBuilder,
          $$RecurringSchedulesTableUpdateCompanionBuilder,
          (
            RecurringScheduleRow,
            BaseReferences<
              _$AppDatabase,
              $RecurringSchedulesTable,
              RecurringScheduleRow
            >,
          ),
          RecurringScheduleRow,
          PrefetchHooks Function()
        > {
  $$RecurringSchedulesTableTableManager(
    _$AppDatabase db,
    $RecurringSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurringSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecurringSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecurringSchedulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<String?> toAccountId = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int> intervalN = const Value.absent(),
                Value<int> anchorDay = const Value.absent(),
                Value<String> startDateIso = const Value.absent(),
                Value<String?> endDateIso = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecurringSchedulesCompanion(
                id: id,
                title: title,
                type: type,
                accountId: accountId,
                toAccountId: toAccountId,
                categoryId: categoryId,
                amountPaise: amountPaise,
                frequency: frequency,
                intervalN: intervalN,
                anchorDay: anchorDay,
                startDateIso: startDateIso,
                endDateIso: endDateIso,
                isActive: isActive,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String type,
                required String accountId,
                Value<String?> toAccountId = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                required int amountPaise,
                required String frequency,
                Value<int> intervalN = const Value.absent(),
                Value<int> anchorDay = const Value.absent(),
                required String startDateIso,
                Value<String?> endDateIso = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => RecurringSchedulesCompanion.insert(
                id: id,
                title: title,
                type: type,
                accountId: accountId,
                toAccountId: toAccountId,
                categoryId: categoryId,
                amountPaise: amountPaise,
                frequency: frequency,
                intervalN: intervalN,
                anchorDay: anchorDay,
                startDateIso: startDateIso,
                endDateIso: endDateIso,
                isActive: isActive,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecurringSchedulesTable, RecurringScheduleRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $RecurringSchedulesTable,
                    RecurringScheduleRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecurringSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecurringSchedulesTable,
      RecurringScheduleRow,
      $$RecurringSchedulesTableFilterComposer,
      $$RecurringSchedulesTableOrderingComposer,
      $$RecurringSchedulesTableAnnotationComposer,
      $$RecurringSchedulesTableCreateCompanionBuilder,
      $$RecurringSchedulesTableUpdateCompanionBuilder,
      (
        RecurringScheduleRow,
        BaseReferences<
          _$AppDatabase,
          $RecurringSchedulesTable,
          RecurringScheduleRow
        >,
      ),
      RecurringScheduleRow,
      PrefetchHooks Function()
    >;
typedef $$RecurringOccurrencesTableCreateCompanionBuilder =
    RecurringOccurrencesCompanion Function({
      required String id,
      required String scheduleId,
      required String dueDateIso,
      Value<String> status,
      Value<String?> transactionId,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$RecurringOccurrencesTableUpdateCompanionBuilder =
    RecurringOccurrencesCompanion Function({
      Value<String> id,
      Value<String> scheduleId,
      Value<String> dueDateIso,
      Value<String> status,
      Value<String?> transactionId,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$RecurringOccurrencesTableFilterComposer
    extends Composer<_$AppDatabase, $RecurringOccurrencesTable> {
  $$RecurringOccurrencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionId => $composableBuilder(
    column: $table.transactionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecurringOccurrencesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurringOccurrencesTable> {
  $$RecurringOccurrencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionId => $composableBuilder(
    column: $table.transactionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecurringOccurrencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurringOccurrencesTable> {
  $$RecurringOccurrencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get transactionId => $composableBuilder(
    column: $table.transactionId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$RecurringOccurrencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecurringOccurrencesTable,
          RecurringOccurrenceRow,
          $$RecurringOccurrencesTableFilterComposer,
          $$RecurringOccurrencesTableOrderingComposer,
          $$RecurringOccurrencesTableAnnotationComposer,
          $$RecurringOccurrencesTableCreateCompanionBuilder,
          $$RecurringOccurrencesTableUpdateCompanionBuilder,
          (
            RecurringOccurrenceRow,
            BaseReferences<
              _$AppDatabase,
              $RecurringOccurrencesTable,
              RecurringOccurrenceRow
            >,
          ),
          RecurringOccurrenceRow,
          PrefetchHooks Function()
        > {
  $$RecurringOccurrencesTableTableManager(
    _$AppDatabase db,
    $RecurringOccurrencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurringOccurrencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecurringOccurrencesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RecurringOccurrencesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scheduleId = const Value.absent(),
                Value<String> dueDateIso = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> transactionId = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecurringOccurrencesCompanion(
                id: id,
                scheduleId: scheduleId,
                dueDateIso: dueDateIso,
                status: status,
                transactionId: transactionId,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scheduleId,
                required String dueDateIso,
                Value<String> status = const Value.absent(),
                Value<String?> transactionId = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => RecurringOccurrencesCompanion.insert(
                id: id,
                scheduleId: scheduleId,
                dueDateIso: dueDateIso,
                status: status,
                transactionId: transactionId,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $RecurringOccurrencesTable,
                    RecurringOccurrenceRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RecurringOccurrencesTable,
                    RecurringOccurrenceRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecurringOccurrencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecurringOccurrencesTable,
      RecurringOccurrenceRow,
      $$RecurringOccurrencesTableFilterComposer,
      $$RecurringOccurrencesTableOrderingComposer,
      $$RecurringOccurrencesTableAnnotationComposer,
      $$RecurringOccurrencesTableCreateCompanionBuilder,
      $$RecurringOccurrencesTableUpdateCompanionBuilder,
      (
        RecurringOccurrenceRow,
        BaseReferences<
          _$AppDatabase,
          $RecurringOccurrencesTable,
          RecurringOccurrenceRow
        >,
      ),
      RecurringOccurrenceRow,
      PrefetchHooks Function()
    >;
typedef $$LoansTableCreateCompanionBuilder = LoansCompanion Function({
  required String id,
  required String direction,
  required String counterparty,
  required int principalPaise,
  Value<int> interestRateBps,
  Value<String?> linkedAccountId,
  required String startDateIso,
  Value<String?> dueDateIso,
  Value<String> notes,
  Value<bool> isDeleted,
  required String updatedAtHlc,
  Value<int> rowid,
});
typedef $$LoansTableUpdateCompanionBuilder = LoansCompanion Function({
  Value<String> id,
  Value<String> direction,
  Value<String> counterparty,
  Value<int> principalPaise,
  Value<int> interestRateBps,
  Value<String?> linkedAccountId,
  Value<String> startDateIso,
  Value<String?> dueDateIso,
  Value<String> notes,
  Value<bool> isDeleted,
  Value<String> updatedAtHlc,
  Value<int> rowid,
});

class $$LoansTableFilterComposer extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get counterparty => $composableBuilder(
    column: $table.counterparty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get principalPaise => $composableBuilder(
    column: $table.principalPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interestRateBps => $composableBuilder(
    column: $table.interestRateBps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedAccountId => $composableBuilder(
    column: $table.linkedAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LoansTableOrderingComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get counterparty => $composableBuilder(
    column: $table.counterparty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get principalPaise => $composableBuilder(
    column: $table.principalPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interestRateBps => $composableBuilder(
    column: $table.interestRateBps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedAccountId => $composableBuilder(
    column: $table.linkedAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LoansTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get counterparty => $composableBuilder(
    column: $table.counterparty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get principalPaise => $composableBuilder(
    column: $table.principalPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get interestRateBps => $composableBuilder(
    column: $table.interestRateBps,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedAccountId => $composableBuilder(
    column: $table.linkedAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueDateIso => $composableBuilder(
    column: $table.dueDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$LoansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoansTable,
          LoanRow,
          $$LoansTableFilterComposer,
          $$LoansTableOrderingComposer,
          $$LoansTableAnnotationComposer,
          $$LoansTableCreateCompanionBuilder,
          $$LoansTableUpdateCompanionBuilder,
          (LoanRow, BaseReferences<_$AppDatabase, $LoansTable, LoanRow>),
          LoanRow,
          PrefetchHooks Function()
        > {
  $$LoansTableTableManager(_$AppDatabase db, $LoansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> direction = const Value.absent(),
                Value<String> counterparty = const Value.absent(),
                Value<int> principalPaise = const Value.absent(),
                Value<int> interestRateBps = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                Value<String> startDateIso = const Value.absent(),
                Value<String?> dueDateIso = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoansCompanion(
                id: id,
                direction: direction,
                counterparty: counterparty,
                principalPaise: principalPaise,
                interestRateBps: interestRateBps,
                linkedAccountId: linkedAccountId,
                startDateIso: startDateIso,
                dueDateIso: dueDateIso,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String direction,
                required String counterparty,
                required int principalPaise,
                Value<int> interestRateBps = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                required String startDateIso,
                Value<String?> dueDateIso = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => LoansCompanion.insert(
                id: id,
                direction: direction,
                counterparty: counterparty,
                principalPaise: principalPaise,
                interestRateBps: interestRateBps,
                linkedAccountId: linkedAccountId,
                startDateIso: startDateIso,
                dueDateIso: dueDateIso,
                notes: notes,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoansTable, LoanRow>(table),
                  BaseReferences<_$AppDatabase, $LoansTable, LoanRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LoansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoansTable,
      LoanRow,
      $$LoansTableFilterComposer,
      $$LoansTableOrderingComposer,
      $$LoansTableAnnotationComposer,
      $$LoansTableCreateCompanionBuilder,
      $$LoansTableUpdateCompanionBuilder,
      (LoanRow, BaseReferences<_$AppDatabase, $LoansTable, LoanRow>),
      LoanRow,
      PrefetchHooks Function()
    >;
typedef $$LoanRepaymentsTableCreateCompanionBuilder =
    LoanRepaymentsCompanion Function({
      required String id,
      required String loanId,
      required String dateIso,
      required int principalPaise,
      Value<int> interestPaise,
      required String accountId,
      Value<String?> principalTxnId,
      Value<String?> interestTxnId,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$LoanRepaymentsTableUpdateCompanionBuilder =
    LoanRepaymentsCompanion Function({
      Value<String> id,
      Value<String> loanId,
      Value<String> dateIso,
      Value<int> principalPaise,
      Value<int> interestPaise,
      Value<String> accountId,
      Value<String?> principalTxnId,
      Value<String?> interestTxnId,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$LoanRepaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $LoanRepaymentsTable> {
  $$LoanRepaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loanId => $composableBuilder(
    column: $table.loanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get principalPaise => $composableBuilder(
    column: $table.principalPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interestPaise => $composableBuilder(
    column: $table.interestPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get principalTxnId => $composableBuilder(
    column: $table.principalTxnId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interestTxnId => $composableBuilder(
    column: $table.interestTxnId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LoanRepaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoanRepaymentsTable> {
  $$LoanRepaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loanId => $composableBuilder(
    column: $table.loanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get principalPaise => $composableBuilder(
    column: $table.principalPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interestPaise => $composableBuilder(
    column: $table.interestPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get principalTxnId => $composableBuilder(
    column: $table.principalTxnId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interestTxnId => $composableBuilder(
    column: $table.interestTxnId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LoanRepaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoanRepaymentsTable> {
  $$LoanRepaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get loanId =>
      $composableBuilder(column: $table.loanId, builder: (column) => column);

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<int> get principalPaise => $composableBuilder(
    column: $table.principalPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get interestPaise => $composableBuilder(
    column: $table.interestPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get principalTxnId => $composableBuilder(
    column: $table.principalTxnId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get interestTxnId => $composableBuilder(
    column: $table.interestTxnId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$LoanRepaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoanRepaymentsTable,
          LoanRepaymentRow,
          $$LoanRepaymentsTableFilterComposer,
          $$LoanRepaymentsTableOrderingComposer,
          $$LoanRepaymentsTableAnnotationComposer,
          $$LoanRepaymentsTableCreateCompanionBuilder,
          $$LoanRepaymentsTableUpdateCompanionBuilder,
          (
            LoanRepaymentRow,
            BaseReferences<
              _$AppDatabase,
              $LoanRepaymentsTable,
              LoanRepaymentRow
            >,
          ),
          LoanRepaymentRow,
          PrefetchHooks Function()
        > {
  $$LoanRepaymentsTableTableManager(
    _$AppDatabase db,
    $LoanRepaymentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoanRepaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoanRepaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoanRepaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> loanId = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<int> principalPaise = const Value.absent(),
                Value<int> interestPaise = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<String?> principalTxnId = const Value.absent(),
                Value<String?> interestTxnId = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoanRepaymentsCompanion(
                id: id,
                loanId: loanId,
                dateIso: dateIso,
                principalPaise: principalPaise,
                interestPaise: interestPaise,
                accountId: accountId,
                principalTxnId: principalTxnId,
                interestTxnId: interestTxnId,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String loanId,
                required String dateIso,
                required int principalPaise,
                Value<int> interestPaise = const Value.absent(),
                required String accountId,
                Value<String?> principalTxnId = const Value.absent(),
                Value<String?> interestTxnId = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => LoanRepaymentsCompanion.insert(
                id: id,
                loanId: loanId,
                dateIso: dateIso,
                principalPaise: principalPaise,
                interestPaise: interestPaise,
                accountId: accountId,
                principalTxnId: principalTxnId,
                interestTxnId: interestTxnId,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoanRepaymentsTable, LoanRepaymentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LoanRepaymentsTable,
                    LoanRepaymentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LoanRepaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoanRepaymentsTable,
      LoanRepaymentRow,
      $$LoanRepaymentsTableFilterComposer,
      $$LoanRepaymentsTableOrderingComposer,
      $$LoanRepaymentsTableAnnotationComposer,
      $$LoanRepaymentsTableCreateCompanionBuilder,
      $$LoanRepaymentsTableUpdateCompanionBuilder,
      (
        LoanRepaymentRow,
        BaseReferences<_$AppDatabase, $LoanRepaymentsTable, LoanRepaymentRow>,
      ),
      LoanRepaymentRow,
      PrefetchHooks Function()
    >;
typedef $$SavingsGoalsTableCreateCompanionBuilder =
    SavingsGoalsCompanion Function({
      required String id,
      required String name,
      required int targetPaise,
      Value<int> savedPaise,
      Value<String?> linkedAccountId,
      Value<String?> targetDateIso,
      Value<String> note,
      Value<bool> isDeleted,
      required String updatedAtHlc,
      Value<int> rowid,
    });
typedef $$SavingsGoalsTableUpdateCompanionBuilder =
    SavingsGoalsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> targetPaise,
      Value<int> savedPaise,
      Value<String?> linkedAccountId,
      Value<String?> targetDateIso,
      Value<String> note,
      Value<bool> isDeleted,
      Value<String> updatedAtHlc,
      Value<int> rowid,
    });

class $$SavingsGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetPaise => $composableBuilder(
    column: $table.targetPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get savedPaise => $composableBuilder(
    column: $table.savedPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedAccountId => $composableBuilder(
    column: $table.linkedAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetDateIso => $composableBuilder(
    column: $table.targetDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavingsGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetPaise => $composableBuilder(
    column: $table.targetPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get savedPaise => $composableBuilder(
    column: $table.savedPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedAccountId => $composableBuilder(
    column: $table.linkedAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetDateIso => $composableBuilder(
    column: $table.targetDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavingsGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get targetPaise => $composableBuilder(
    column: $table.targetPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get savedPaise => $composableBuilder(
    column: $table.savedPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedAccountId => $composableBuilder(
    column: $table.linkedAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetDateIso => $composableBuilder(
    column: $table.targetDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get updatedAtHlc => $composableBuilder(
    column: $table.updatedAtHlc,
    builder: (column) => column,
  );
}

class $$SavingsGoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavingsGoalsTable,
          SavingsGoalRow,
          $$SavingsGoalsTableFilterComposer,
          $$SavingsGoalsTableOrderingComposer,
          $$SavingsGoalsTableAnnotationComposer,
          $$SavingsGoalsTableCreateCompanionBuilder,
          $$SavingsGoalsTableUpdateCompanionBuilder,
          (
            SavingsGoalRow,
            BaseReferences<_$AppDatabase, $SavingsGoalsTable, SavingsGoalRow>,
          ),
          SavingsGoalRow,
          PrefetchHooks Function()
        > {
  $$SavingsGoalsTableTableManager(_$AppDatabase db, $SavingsGoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavingsGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavingsGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavingsGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> targetPaise = const Value.absent(),
                Value<int> savedPaise = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                Value<String?> targetDateIso = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> updatedAtHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavingsGoalsCompanion(
                id: id,
                name: name,
                targetPaise: targetPaise,
                savedPaise: savedPaise,
                linkedAccountId: linkedAccountId,
                targetDateIso: targetDateIso,
                note: note,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int targetPaise,
                Value<int> savedPaise = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                Value<String?> targetDateIso = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String updatedAtHlc,
                Value<int> rowid = const Value.absent(),
              }) => SavingsGoalsCompanion.insert(
                id: id,
                name: name,
                targetPaise: targetPaise,
                savedPaise: savedPaise,
                linkedAccountId: linkedAccountId,
                targetDateIso: targetDateIso,
                note: note,
                isDeleted: isDeleted,
                updatedAtHlc: updatedAtHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavingsGoalsTable, SavingsGoalRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SavingsGoalsTable,
                    SavingsGoalRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavingsGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavingsGoalsTable,
      SavingsGoalRow,
      $$SavingsGoalsTableFilterComposer,
      $$SavingsGoalsTableOrderingComposer,
      $$SavingsGoalsTableAnnotationComposer,
      $$SavingsGoalsTableCreateCompanionBuilder,
      $$SavingsGoalsTableUpdateCompanionBuilder,
      (
        SavingsGoalRow,
        BaseReferences<_$AppDatabase, $SavingsGoalsTable, SavingsGoalRow>,
      ),
      SavingsGoalRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FamilyMembersTableTableManager get familyMembers =>
      $$FamilyMembersTableTableManager(_db, _db.familyMembers);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$TransactionSplitsTableTableManager get transactionSplits =>
      $$TransactionSplitsTableTableManager(_db, _db.transactionSplits);
  $$QuickPresetsTableTableManager get quickPresets =>
      $$QuickPresetsTableTableManager(_db, _db.quickPresets);
  $$DeviceIdentitiesTableTableManager get deviceIdentities =>
      $$DeviceIdentitiesTableTableManager(_db, _db.deviceIdentities);
  $$PairedDevicesTableTableManager get pairedDevices =>
      $$PairedDevicesTableTableManager(_db, _db.pairedDevices);
  $$SyncOplogTableTableManager get syncOplog =>
      $$SyncOplogTableTableManager(_db, _db.syncOplog);
  $$SyncFieldClocksTableTableManager get syncFieldClocks =>
      $$SyncFieldClocksTableTableManager(_db, _db.syncFieldClocks);
  $$SyncWatermarksTableTableManager get syncWatermarks =>
      $$SyncWatermarksTableTableManager(_db, _db.syncWatermarks);
  $$SyncConflictsTableTableManager get syncConflicts =>
      $$SyncConflictsTableTableManager(_db, _db.syncConflicts);
  $$PropertiesTableTableManager get properties =>
      $$PropertiesTableTableManager(_db, _db.properties);
  $$UnitsTableTableManager get units =>
      $$UnitsTableTableManager(_db, _db.units);
  $$TenantsTableTableManager get tenants =>
      $$TenantsTableTableManager(_db, _db.tenants);
  $$LeasesTableTableManager get leases =>
      $$LeasesTableTableManager(_db, _db.leases);
  $$RentChargesTableTableManager get rentCharges =>
      $$RentChargesTableTableManager(_db, _db.rentCharges);
  $$RentPaymentsTableTableManager get rentPayments =>
      $$RentPaymentsTableTableManager(_db, _db.rentPayments);
  $$RentAllocationsTableTableManager get rentAllocations =>
      $$RentAllocationsTableTableManager(_db, _db.rentAllocations);
  $$DepositEntriesTableTableManager get depositEntries =>
      $$DepositEntriesTableTableManager(_db, _db.depositEntries);
  $$BudgetAllocationsTableTableManager get budgetAllocations =>
      $$BudgetAllocationsTableTableManager(_db, _db.budgetAllocations);
  $$RecurringSchedulesTableTableManager get recurringSchedules =>
      $$RecurringSchedulesTableTableManager(_db, _db.recurringSchedules);
  $$RecurringOccurrencesTableTableManager get recurringOccurrences =>
      $$RecurringOccurrencesTableTableManager(_db, _db.recurringOccurrences);
  $$LoansTableTableManager get loans =>
      $$LoansTableTableManager(_db, _db.loans);
  $$LoanRepaymentsTableTableManager get loanRepayments =>
      $$LoanRepaymentsTableTableManager(_db, _db.loanRepayments);
  $$SavingsGoalsTableTableManager get savingsGoals =>
      $$SavingsGoalsTableTableManager(_db, _db.savingsGoals);
}
