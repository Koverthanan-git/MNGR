import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:home_book/app/app.dart';
import 'package:home_book/app/providers.dart';
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/security/app_lock_service.dart';

class _TestUnlockedNotifier extends AppUnlockedNotifier {
  _TestUnlockedNotifier(this._initial);
  final bool _initial;

  @override
  bool build() => _initial;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  testWidgets('HomeBookApp creates account, executes Tea + Snack preset, and updates Net Worth',
      (tester) async {
    final db = AppDatabase.inMemory();
    final lock = AppLockService(
      secretStore: InMemorySecretStore(),
      pbkdf2Iterations: 1000,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          appLockServiceProvider.overrideWithValue(lock),
          appUnlockedProvider.overrideWith(() => _TestUnlockedNotifier(true)),
        ],
        child: const HomeBookApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Home Book'), findsOneWidget);
    expect(find.text('Create an account in the Accounts tab to log fast entries.'), findsOneWidget);

    // Go to Accounts tab and add SBI Bank with ₹10,000 opening balance
    await tester.tap(find.byIcon(Icons.account_balance_outlined));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Account'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Account Name'), 'SBI Bank');
    await tester.enterText(find.widgetWithText(TextField, 'Opening Balance'), '10000');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.textContaining('SBI Bank'), findsOneWidget);

    // Return to Overview, tap Tea + Snack ₹35.00, check Net Worth = ₹9,965.00
    await tester.tap(find.byIcon(Icons.dashboard_outlined));
    await tester.pumpAndSettle();
    expect(find.text('₹10,000.00'), findsAtLeastNWidgets(1));
    expect(find.text('Tea + Snack ₹35.00'), findsOneWidget);

    await tester.tap(find.text('Tea + Snack ₹35.00'));
    await tester.pumpAndSettle();
    expect(find.text('₹9,965.00'), findsAtLeastNWidgets(1));

    await db.close();
  });

  testWidgets('HomeBookApp shows LockScreen when PIN is set and unlocks on correct PIN',
      (tester) async {
    final db = AppDatabase.inMemory();
    final lock = AppLockService(
      secretStore: InMemorySecretStore(),
      pbkdf2Iterations: 1000,
    );
    await lock.setPin('1357');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          appLockServiceProvider.overrideWithValue(lock),
          appUnlockedProvider.overrideWith(() => _TestUnlockedNotifier(false)),
        ],
        child: const HomeBookApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Unlock Home Book'), findsAtLeastNWidgets(1));

    await tester.enterText(find.widgetWithText(TextField, 'Enter PIN'), '0000');
    await tester.tap(find.widgetWithText(FilledButton, 'Unlock Home Book'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Incorrect PIN'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Enter PIN'), '1357');
    await tester.tap(find.widgetWithText(FilledButton, 'Unlock Home Book'));
    await tester.pumpAndSettle();
    expect(find.text('Net Worth'), findsOneWidget);

    await db.close();
  });
}
