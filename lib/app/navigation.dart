import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../modules/finance/ui/accounts_screen.dart';
import '../modules/finance/ui/budgets_screen.dart';
import '../modules/finance/ui/overview_screen.dart';
import '../modules/finance/ui/planning_screen.dart';
import '../modules/finance/ui/transactions_screen.dart';
import '../modules/finance/ui/trash_screen.dart';
import '../modules/rental/ui/rental_screen.dart';
import 'providers.dart';
import 'settings_screen.dart';
import 'sync_screen.dart';

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 720;
    final rentalEnabled = ref.watch(homeBookControllerProvider).value?.rentalEnabled ?? false;

    final tabs = <({String label, IconData icon, Widget screen})>[
      (label: l10n.navOverview, icon: Icons.dashboard_outlined, screen: const OverviewScreen()),
      (label: l10n.navAccounts, icon: Icons.account_balance_outlined, screen: const AccountsScreen()),
      (label: l10n.navTransactions, icon: Icons.receipt_long_outlined, screen: const TransactionsScreen()),
      (label: 'Budgets', icon: Icons.pie_chart_outline, screen: const BudgetsScreen()),
      (label: 'Planning', icon: Icons.event_repeat, screen: const PlanningScreen()),
      if (rentalEnabled)
        (label: 'Rental', icon: Icons.home_work_outlined, screen: const RentalScreen()),
      (label: 'Sync', icon: Icons.sync, screen: const SyncScreen()),
      (label: l10n.navTrash, icon: Icons.delete_outline, screen: const TrashScreen()),
      (label: l10n.navSettings, icon: Icons.settings_outlined, screen: const SettingsScreen()),
    ];

    final idx = _selectedIndex >= tabs.length ? tabs.length - 1 : _selectedIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        toolbarHeight: 48,
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: idx,
                  labelType: NavigationRailLabelType.all,
                  onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                  destinations: [
                    for (final d in tabs)
                      NavigationRailDestination(
                        icon: Icon(d.icon),
                        label: Text(d.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: tabs[idx].screen),
              ],
            )
          : tabs[idx].screen,
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              height: 60,
              selectedIndex: idx,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: [
                for (final d in tabs) NavigationDestination(icon: Icon(d.icon), label: d.label),
              ],
            ),
    );
  }
}
