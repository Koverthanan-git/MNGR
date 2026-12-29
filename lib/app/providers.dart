import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/auth/role.dart';
import '../core/database/app_database.dart';
import '../core/security/app_lock_service.dart';
import '../core/security/backup_service.dart';
import '../core/sync/hlc.dart';
import '../core/sync/mdns_discovery.dart';
import '../core/sync/sync_engine.dart';
import '../core/sync/sync_models.dart';
import '../core/sync/sync_transport.dart';
import '../modules/finance/data/finance_phase4_repository.dart';
import '../modules/finance/data/finance_repository.dart';
import '../modules/finance/data/rental_finance_gateway_impl.dart';
import '../modules/finance/domain/balance_engine.dart';
import '../modules/finance/domain/models.dart';
import '../modules/finance/domain/statement_parser.dart';
import '../modules/rental/contracts/rental_finance_gateway.dart';
import '../modules/rental/data/rental_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('appDatabaseProvider must be overridden at startup');
});

final appLockServiceProvider = Provider<AppLockService>((ref) {
  throw UnimplementedError('appLockServiceProvider must be overridden at startup');
});

final hlcClockProvider = Provider<HlcClock>((ref) {
  return HlcClock(deviceId: 'local_device');
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  return SyncEngine(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(hlcClockProvider),
  );
});

final syncTransportProvider = Provider<SyncTransport>((ref) {
  final transport = SyncTransport(engine: ref.watch(syncEngineProvider));
  ref.onDispose(() => transport.stopServer());
  return transport;
});

final mdnsDiscoveryProvider = Provider<MdnsSyncDiscovery>((ref) {
  final mdns = MdnsSyncDiscovery();
  ref.onDispose(() {
    mdns.stopDiscovery();
    mdns.stopAdvertising();
  });
  return mdns;
});

final financeRepositoryProvider = Provider<FinanceRepository>((ref) {
  return FinanceRepository(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(hlcClockProvider),
    syncEngine: ref.watch(syncEngineProvider),
  );
});

final financePhase4RepositoryProvider = Provider<FinancePhase4Repository>((ref) {
  return FinancePhase4Repository(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(hlcClockProvider),
    financeRepo: ref.watch(financeRepositoryProvider),
  );
});

final rentalFinanceGatewayProvider = Provider<RentalFinanceGateway>((ref) {
  return RentalFinanceGatewayImpl(ref.watch(financeRepositoryProvider));
});

final rentalRepositoryProvider = Provider<RentalRepository>((ref) {
  final financeRepo = ref.watch(financeRepositoryProvider);
  final rentalRepo = RentalRepository(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(hlcClockProvider),
    financeGateway: ref.watch(rentalFinanceGatewayProvider),
  );
  financeRepo.setLinkedTxnChangedCallback((txn) async {
    final now = DateTime.now();
    final todayIso =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    await rentalRepo.syncFromLinkedFinanceTransaction(
      financeTxnId: txn.id,
      amountPaise: txn.amountPaise,
      dateIso: txn.dateIso,
      accountId: txn.accountId,
      paymentMethod: txn.paymentMethod.storageValue,
      note: txn.note,
      isVoid: txn.status == TransactionStatus.voided,
      isDeleted: txn.isDeleted,
      todayIso: todayIso,
    );
  });
  return rentalRepo;
});

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(db: ref.watch(appDatabaseProvider));
});

class AppUnlockedNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void lock() => state = false;
  void unlock() => state = true;
}

final appUnlockedProvider = NotifierProvider<AppUnlockedNotifier, bool>(
  AppUnlockedNotifier.new,
);

class HomeBookSnapshot {
  const HomeBookSnapshot({
    required this.activeMember,
    required this.members,
    required this.accounts,
    required this.categories,
    required this.transactions,
    required this.trashTransactions,
    required this.presets,
    required this.netWorth,
    required this.defaultsByType,
    required this.pinEnabled,
    required this.biometricEnabled,
    required this.autoLockMinutes,
    required this.lockOnBackground,
    required this.pendingSyncCount,
    required this.lastSyncIso,
    required this.pairedDevices,
    required this.syncConflicts,
    required this.rentalEnabled,
    required this.localeCode,
  });

  final FamilyMember activeMember;
  final List<FamilyMember> members;
  final List<AccountRecord> accounts;
  final List<CategoryRecord> categories;
  final List<TransactionRecord> transactions;
  final List<TransactionRecord> trashTransactions;
  final List<QuickPresetRecord> presets;
  final NetWorthSummary netWorth;
  final Map<TransactionType, ({String? accountId, String? categoryId})> defaultsByType;
  final bool pinEnabled;
  final bool biometricEnabled;
  final int autoLockMinutes;
  final bool lockOnBackground;
  final int pendingSyncCount;
  final String? lastSyncIso;
  final List<PairedDeviceRecord> pairedDevices;
  final List<SyncConflictRecord> syncConflicts;
  final bool rentalEnabled;
  final String localeCode;

  AccountRecord? accountById(String id) {
    for (final a in accounts) {
      if (a.id == id) return a;
    }
    return null;
  }

  CategoryRecord? categoryById(String id) {
    for (final c in categories) {
      if (c.id == id) return c;
    }
    return null;
  }
}

class HomeBookController extends AsyncNotifier<HomeBookSnapshot> {
  @override
  Future<HomeBookSnapshot> build() => _load();

  Future<HomeBookSnapshot> _load() async {
    final repo = ref.read(financeRepositoryProvider);
    final lock = ref.read(appLockServiceProvider);

    final activeMember = await repo.getActiveMember();
    final members = await repo.getFamilyMembers();
    final accounts = await repo.getAccounts();
    final categories = await repo.getCategories();
    final allTxns = await repo.getTransactions(includeDeleted: true);
    final activeTxns = allTxns.where((t) => !t.isDeleted).toList(growable: false);
    final trashTxns = allTxns.where((t) => t.isDeleted).toList(growable: false);
    final presets = await repo.getPresets();
    final netWorth = BalanceEngine.computeNetWorth(accounts, activeTxns);

    final defaults = <TransactionType, ({String? accountId, String? categoryId})>{
      for (final type in TransactionType.values) type: await repo.getRememberedDefaults(type),
    };

    final syncEngine = ref.read(syncEngineProvider);
    final pendingSyncCount = await syncEngine.getPendingChangesCount();
    final lastSyncIso = await syncEngine.getLatestSyncIso();
    final pairedDevices = await syncEngine.listPairedDevices();
    final syncConflicts = await syncEngine.listConflicts();
    final rentalEnabled = (await repo.getSetting('rental_enabled')) == 'true';
    final localeCode = (await repo.getSetting('app_locale')) ?? 'en';

    return HomeBookSnapshot(
      activeMember: activeMember,
      members: members,
      accounts: accounts,
      categories: categories,
      transactions: activeTxns,
      trashTransactions: trashTxns,
      presets: presets,
      netWorth: netWorth,
      defaultsByType: defaults,
      pinEnabled: await lock.isPinEnabled(),
      biometricEnabled: await lock.isBiometricEnabled(),
      autoLockMinutes: await lock.getAutoLockMinutes(),
      lockOnBackground: await lock.isLockOnBackgroundEnabled(),
      pendingSyncCount: pendingSyncCount,
      lastSyncIso: lastSyncIso,
      pairedDevices: pairedDevices,
      syncConflicts: syncConflicts,
      rentalEnabled: rentalEnabled,
      localeCode: localeCode,
    );
  }

  Future<void> refresh() async {
    state = AsyncData(await _load());
  }

  Future<void> setActiveMember(String memberId) async {
    await ref.read(financeRepositoryProvider).setActiveMember(memberId);
    await refresh();
  }

  Future<void> saveFamilyMember({
    String? id,
    required String name,
    required FamilyRole role,
  }) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).saveFamilyMember(
          actor: snap.activeMember,
          id: id,
          name: name,
          role: role,
        );
    await refresh();
  }

  Future<void> saveAccount({
    String? id,
    required String name,
    required AccountType type,
    required int openingBalancePaise,
    bool isOffBudget = false,
  }) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).saveAccount(
          actor: snap.activeMember,
          id: id,
          name: name,
          type: type,
          openingBalancePaise: openingBalancePaise,
          isOffBudget: isOffBudget,
        );
    await refresh();
  }

  Future<void> saveTransaction({
    String? id,
    required TransactionType type,
    required String accountId,
    String? toAccountId,
    String? categoryId,
    required int amountPaise,
    required String dateIso,
    required String payee,
    required PaymentMethod paymentMethod,
    required String note,
    TransactionStatus status = TransactionStatus.none,
    List<({String categoryId, int amountPaise, String note})> splits = const [],
  }) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).saveTransaction(
          actor: snap.activeMember,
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
          splits: splits,
        );
    await refresh();
  }

  Future<void> executePreset(QuickPresetRecord preset, String accountId, String dateIso) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).executeQuickPreset(
          actor: snap.activeMember,
          preset: preset,
          fallbackAccountId: accountId,
          dateIso: dateIso,
        );
    await refresh();
  }

  Future<void> duplicateTransaction(TransactionRecord source, String dateIso) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).duplicateTransaction(
          actor: snap.activeMember,
          source: source,
          newDateIso: dateIso,
        );
    await refresh();
  }

  Future<void> softDeleteTransaction(String id) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).softDeleteTransaction(
          actor: snap.activeMember,
          transactionId: id,
        );
    await refresh();
  }

  Future<void> restoreTransaction(String id) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).restoreTransaction(
          actor: snap.activeMember,
          transactionId: id,
        );
    await refresh();
  }

  Future<void> setTransactionStatus(
    String id,
    TransactionStatus status, {
    bool destinationSide = false,
  }) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).setTransactionStatus(
          actor: snap.activeMember,
          transactionId: id,
          status: status,
          destinationSide: destinationSide,
        );
    await refresh();
  }

  Future<TransactionRecord?> reconcileAccount({
    required String accountId,
    required int statementBalancePaise,
    required String dateIso,
    required bool createAdjustment,
  }) async {
    final snap = state.value!;
    final adj = await ref.read(financeRepositoryProvider).reconcileAccount(
          actor: snap.activeMember,
          accountId: accountId,
          statementBalancePaise: statementBalancePaise,
          dateIso: dateIso,
          createAdjustmentIfNeeded: createAdjustment,
        );
    await refresh();
    return adj;
  }

  Future<void> savePreset({
    String? id,
    required String label,
    String? accountId,
    PaymentMethod paymentMethod = PaymentMethod.cash,
    required List<PresetSplitLine> lines,
  }) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).savePreset(
          actor: snap.activeMember,
          id: id,
          label: label,
          accountId: accountId,
          paymentMethod: paymentMethod,
          lines: lines,
        );
    await refresh();
  }

  Future<void> deletePreset(String presetId) async {
    final snap = state.value!;
    await ref.read(financeRepositoryProvider).deletePreset(
          actor: snap.activeMember,
          presetId: presetId,
        );
    await refresh();
  }

  Future<({int importedCount, Map<String, int> openingAdjustmentsPaise})> importTransactions({
    required List<StatementDraftRow> rows,
    required bool preserveCurrentBalances,
  }) async {
    final snap = state.value!;
    final result = await ref.read(financeRepositoryProvider).importTransactions(
          actor: snap.activeMember,
          rows: rows,
          preserveCurrentBalances: preserveCurrentBalances,
        );
    await refresh();
    return result;
  }
}

final homeBookControllerProvider = AsyncNotifierProvider<HomeBookController, HomeBookSnapshot>(
  HomeBookController.new,
);
