import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../auth/role.dart';
import '../sync/hlc.dart';
import '../sync/sync_tables.dart';
import '../../modules/finance/data/finance_phase4_tables.dart';
import '../../modules/finance/data/finance_tables.dart';
import '../../modules/finance/domain/seeds.dart';
import '../../modules/rental/data/rental_tables.dart';
import 'core_tables.dart';

part 'app_database.g.dart';

class CipherUnavailableException implements Exception {
  const CipherUnavailableException(this.message);
  final String message;

  @override
  String toString() => 'CipherUnavailableException: $message';
}

@DriftDatabase(
  tables: [
    FamilyMembers,
    AppSettings,
    Accounts,
    Categories,
    Transactions,
    TransactionSplits,
    QuickPresets,
    DeviceIdentities,
    PairedDevices,
    SyncOplog,
    SyncFieldClocks,
    SyncWatermarks,
    SyncConflicts,
    Properties,
    Units,
    Tenants,
    Leases,
    RentCharges,
    RentPayments,
    RentAllocations,
    DepositEntries,
    BudgetAllocations,
    RecurringSchedules,
    RecurringOccurrences,
    Loans,
    LoanRepayments,
    SavingsGoals,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  factory AppDatabase.inMemory() {
    return AppDatabase(NativeDatabase.memory());
  }

  /// Opens an encrypted SQLite3MultipleCiphers database file.
  /// Verifies cipher support explicitly so the app never silently runs unencrypted.
  factory AppDatabase.openEncrypted({
    required File file,
    required String encryptionKeyHex,
  }) {
    final executor = NativeDatabase.createInBackground(
      file,
      setup: (rawDb) {
        final cipherCheck = rawDb.select('PRAGMA cipher;');
        final cipherVersionCheck = rawDb.select('PRAGMA cipher_version;');
        final hasCipher = (cipherCheck.isNotEmpty &&
                (cipherCheck.first.values.first?.toString().isNotEmpty ?? false)) ||
            (cipherVersionCheck.isNotEmpty &&
                (cipherVersionCheck.first.values.first?.toString().isNotEmpty ?? false));
        if (!hasCipher) {
          throw const CipherUnavailableException(
            'SQLite encryption extension is not active; refusing to open unencrypted database.',
          );
        }
        final escapedHex = encryptionKeyHex.replaceAll("'", "''");
        rawDb.execute("PRAGMA hexkey = '$escapedHex';");
        // Verify key works immediately when opening an existing DB.
        rawDb.select('SELECT count(*) FROM sqlite_master;');
      },
    );
    return AppDatabase(executor);
  }

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await seedDefaults();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(deviceIdentities);
            await m.createTable(pairedDevices);
            await m.createTable(syncOplog);
            await m.createTable(syncFieldClocks);
            await m.createTable(syncWatermarks);
            await m.createTable(syncConflicts);
          }
          if (from < 3) {
            await m.createTable(properties);
            await m.createTable(units);
            await m.createTable(tenants);
            await m.createTable(leases);
            await m.createTable(rentCharges);
            await m.createTable(rentPayments);
            await m.createTable(rentAllocations);
            await m.createTable(depositEntries);
          }
          if (from < 4) {
            await m.createTable(budgetAllocations);
            await m.createTable(recurringSchedules);
            await m.createTable(recurringOccurrences);
            await m.createTable(loans);
            await m.createTable(loanRepayments);
            await m.createTable(savingsGoals);
          }
        },
      );

  Future<void> seedDefaults({String deviceId = 'local'}) async {
    final clock = HlcClock(deviceId: deviceId);
    final hlc = clock.tick().encode();

    final existingMembers = await select(familyMembers).get();
    if (existingMembers.isEmpty) {
      await into(familyMembers).insert(
        FamilyMembersCompanion.insert(
          id: 'member_owner',
          name: 'Owner',
          role: FamilyRole.owner.storageValue,
          updatedAtHlc: hlc,
        ),
      );
      await into(appSettings).insertOnConflictUpdate(
        AppSettingsCompanion.insert(key: 'active_member_id', value: 'member_owner'),
      );
      await into(appSettings).insertOnConflictUpdate(
        AppSettingsCompanion.insert(key: 'rental_enabled', value: 'false'),
      );
    }

    final existingCategories = await select(categories).get();
    if (existingCategories.isEmpty) {
      await batch((b) {
        b.insertAll(
          categories,
          FinanceSeeds.defaultCategories(hlc).map(
            (c) => CategoriesCompanion.insert(
              id: c.id,
              name: c.name,
              kind: c.kind.storageValue,
              isSystem: Value(c.isSystem),
              carryNegativeDefault: Value(c.carryNegativeDefault),
              sortOrder: Value(c.sortOrder),
              isDeleted: Value(c.isDeleted),
              updatedAtHlc: c.updatedAtHlc,
            ),
          ),
        );
      });
    }

    final existingPresets = await select(quickPresets).get();
    if (existingPresets.isEmpty) {
      await batch((b) {
        b.insertAll(
          quickPresets,
          FinanceSeeds.defaultPresets(hlc).map(
            (p) => QuickPresetsCompanion.insert(
              id: p.id,
              label: p.label,
              accountId: Value(p.accountId),
              paymentMethod: Value(p.paymentMethod.storageValue),
              linesJson: jsonEncode(p.lines.map((l) => l.toJson()).toList()),
              sortOrder: Value(p.sortOrder),
              isDeleted: Value(p.isDeleted),
              updatedAtHlc: p.updatedAtHlc,
            ),
          ),
        );
      });
    }
  }
}
