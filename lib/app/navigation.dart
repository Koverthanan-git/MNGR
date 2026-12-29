import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../modules/finance/ui/accounts_screen.dart';
import '../modules/finance/ui/overview_screen.dart';
import '../modules/finance/ui/transactions_screen.dart';
import '../modules/finance/ui/trash_screen.dart';
import 'settings_screen.dart';
import 'sync_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static const _screens = <Widget>[
    OverviewScreen(),
    AccountsScreen(),
    TransactionsScreen(),
    SyncScreen(),
    TrashScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 720;

    final destinations = <({String label, IconData icon})>[
      (label: l10n.navOverview, icon: Icons.dashboard_outlined),
      (label: l10n.navAccounts, icon: Icons.account_balance_outlined),
      (label: l10n.navTransactions, icon: Icons.receipt_long_outlined),
      (label: 'Sync', icon: Icons.sync),
      (label: l10n.navTrash, icon: Icons.delete_outline),
      (label: l10n.navSettings, icon: Icons.settings_outlined),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        toolbarHeight: 48,
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  labelType: NavigationRailLabelType.all,
                  onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                  destinations: [
                    for (final d in destinations)
                      NavigationRailDestination(
                        icon: Icon(d.icon),
                        label: Text(d.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _screens[_selectedIndex]),
              ],
            )
          : _screens[_selectedIndex],
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              height: 60,
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: [
                for (final d in destinations)
                  NavigationDestination(icon: Icon(d.icon), label: d.label),
              ],
            ),
    );
  }
}
