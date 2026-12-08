import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';
import 'package:money_manager/widgets/app_tab_bar.dart';

import 'support/pump_app.dart';

void main() {
  useAppTestBinding();

  testWidgets('Shell opens Home and reaches the other tabs', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    await pumpApp(tester);
    await tester.pumpAndSettle();

    final now = DateTime.now();
    final month = DateFormat('yyyy-MM').format(now.monthStart);
    expect(find.text(month), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.byTooltip('Calendar'), findsOneWidget);

    await tester.tap(find.byTooltip('Next month'));
    await tester.pump();
    final nextMonth = DateFormat('yyyy-MM').format(now.monthShifted(1));
    expect(find.text(nextMonth), findsOneWidget);

    await tester.tap(find.byTooltip('Calendar'));
    await tester.pump();
    expect(find.byTooltip('Summary'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(AppTabBar),
        matching: find.text('Analysis'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Analysis')),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(
        of: find.byType(AppTabBar),
        matching: find.text('Accounts'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Accounts')),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(
        of: find.byType(AppTabBar),
        matching: find.text('Settings'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Settings')),
      findsOneWidget,
    );
  });

  testWidgets('Transaction hides the tab bar', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    await pumpApp(tester);
    await tester.pumpAndSettle();

    final now = DateTime.now();
    await tester.tap(find.byTooltip('Next month'));
    await tester.pump();
    final nextMonth = DateFormat('yyyy-MM').format(now.monthShifted(1));
    expect(find.text(nextMonth), findsOneWidget);

    final button = find.byType(FloatingActionButton);
    expect(button, findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AppTabBar),
        matching: find.byIcon(Icons.add),
      ),
      findsNothing,
    );
    final fab = tester.getRect(button);
    final bar = tester.getRect(find.byType(AppTabBar));
    expect(fab.center.dx, greaterThan(bar.center.dx));
    expect(fab.bottom, lessThanOrEqualTo(bar.top));
    expect(bar.right - fab.right, lessThan(32));

    await tester.tap(find.byTooltip('Transaction'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsNothing);
    expect(find.byTooltip('Transaction'), findsNothing);
    expect(find.byType(BackButton), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
    expect(find.text(nextMonth), findsOneWidget);
  });

  testWidgets('Adding an account shows it in the list', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    await pumpApp(tester);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Accounts'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Wallet');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsNothing);
    expect(find.text('Wallet'), findsOneWidget);
  });

  testWidgets('the last account cannot be deleted', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    await pumpApp(tester);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Accounts'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cash'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    expect(find.text('Delete'), findsNothing);
    expect((await loadAccounts()).single.isDelete, isFalse);
  });

  testWidgets('deleting an account asks for confirmation', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    await pumpApp(tester);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Accounts'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Wallet');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Wallet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Delete'));
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this account?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(
      (await loadAccounts())
          .singleWhere((account) => account.name == 'Wallet')
          .isDelete,
      isFalse,
    );

    await tester.ensureVisible(find.text('Delete'));
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Delete'),
      ),
    );
    await tester.pumpAndSettle();

    final accounts = await loadAccounts();
    expect(
      accounts.singleWhere((account) => account.languageEn == 'Cash').isDelete,
      isFalse,
    );
    expect(
      accounts.singleWhere((account) => account.name == 'Wallet').isDelete,
      isTrue,
    );
  });
}
