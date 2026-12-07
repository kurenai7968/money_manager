import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_amount/transaction_amount.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_category/transaction_category_cell.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_category/transaction_category_grid.dart';
import 'package:money_manager/widgets/app_tab_bar.dart';
import 'package:table_calendar/table_calendar.dart';

import '../support/pump_app.dart';

void main() {
  useAppTestBinding();

  testWidgets('Expense records the selected category and can be edited', (
    tester,
  ) async {
    await pumpAccountBook(tester);

    await openTransaction(tester);
    expect(selectedCategory('Food'), findsOneWidget);
    expect(find.text('Cash'), findsOneWidget);
    expectAccountBeforeNoteAndAmount(tester, 'Cash', 'Note', '0');

    await tester.tap(find.text('Food'));
    await tester.pump();
    expect(selectedCategory('Food'), findsOneWidget);

    await tester.tap(find.text('Transit'));
    await tester.pump();
    expect(selectedCategory('Food'), findsNothing);
    expect(selectedCategory('Transit'), findsOneWidget);

    await tester.tap(find.text('Food'));
    await tester.pump();
    expect(selectedCategory('Food'), findsOneWidget);

    await tester.tap(find.text('Note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Lunch');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsOneWidget);

    await tapKey(tester, '1');
    await tapKey(tester, '8');
    expect(find.text('18'), findsOneWidget);
    await commit(tester);
    expect(find.text('Lunch'), findsOneWidget);
    expect(find.text('-18'), findsWidgets);
    await reopenApp(tester);

    expect(find.text('Lunch'), findsOneWidget);
    expect(find.text('-18'), findsWidgets);
    await openAccounts(tester);
    expect(find.text('-18'), findsWidgets);

    await openTab(tester, 'Home');
    await tester.ensureVisible(find.text('Lunch'));
    await tester.tap(find.text('Lunch'));
    await tester.pumpAndSettle();
    expect(selectedCategory('Food'), findsOneWidget);
    expect(find.text('18'), findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);

    await tester.tap(find.text('Transit'));
    await tester.pump();
    await tapKey(tester, '←');
    await tapKey(tester, '←');
    await tapKey(tester, '7');
    await commit(tester);
    expect(find.text('-7'), findsWidgets);
    await reopenApp(tester);

    expect(find.text('-7'), findsWidgets);
    await tester.ensureVisible(find.text('Lunch'));
    await tester.tap(find.text('Lunch'));
    await tester.pumpAndSettle();
    expect(selectedCategory('Transit'), findsOneWidget);
    expect(selectedCategory('Food'), findsNothing);
    expect(find.text('7'), findsWidgets);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this transaction?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Delete'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('No transactions this month'), findsOneWidget);
    await reopenApp(tester);
    expect(find.text('No transactions this month'), findsOneWidget);
    expect(find.text('Lunch'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Income uses an income category and increases the account', (
    tester,
  ) async {
    await pumpAccountBook(tester);
    await openTransaction(tester);

    await tester.tap(find.text('Income'));
    await tester.pump();
    expect(find.text('Food'), findsNothing);
    expect(find.text('Salary'), findsOneWidget);
    expect(selectedCategory('Salary'), findsOneWidget);

    await tester.tap(find.text('Salary'));
    await tester.pump();
    expect(selectedCategory('Salary'), findsOneWidget);
    await tapKey(tester, '4');
    await tapKey(tester, '0');
    await commit(tester);
    expect(find.text('Salary'), findsOneWidget);
    expect(find.text('+40'), findsOneWidget);
    await reopenApp(tester);

    expect(find.text('Salary'), findsOneWidget);
    expect(find.text('+40'), findsOneWidget);
    await openAccounts(tester);
    expect(find.text('40'), findsWidgets);
  });

  testWidgets('Transfer moves the amount between two accounts', (tester) async {
    await pumpAccountBook(tester);
    await openTab(tester, 'Accounts');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Bank');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await openTab(tester, 'Home');
    await openTransaction(tester);
    await tester.tap(find.text('Transfer'));
    await tester.pump();
    expect(find.text('Food'), findsNothing);
    expect(find.text('From'), findsOneWidget);
    expect(find.text('Cash'), findsOneWidget);
    expect(find.text('Choose account'), findsOneWidget);

    await tapKey(tester, '5');
    await commit(tester);
    expect(find.text('Choose two different accounts'), findsOneWidget);
    await tapKey(tester, 'C');

    await tester.tap(find.text('Choose account'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check), findsOneWidget);
    await tester.tap(find.text('Bank'));
    await tester.pumpAndSettle();
    expect(find.text('Bank'), findsOneWidget);

    await tester.tap(find.text('To'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check), findsNWidgets(2));
    await tester.tap(find.text('Bank').last);
    await tester.pumpAndSettle();

    await tapKey(tester, '2');
    await tapKey(tester, '0');
    await commit(tester);
    await reopenApp(tester);
    expect(find.text('Transfer'), findsWidgets);
    expect(find.text('20'), findsOneWidget);

    await openAccounts(tester);
    expect(find.text('-20'), findsOneWidget);
    expect(find.text('20'), findsWidgets);
  });

  testWidgets('Check explains a missing amount', (tester) async {
    await pumpAccountBook(tester, size: const Size(320, 568));
    await openTransaction(tester);

    await commit(tester);
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Enter an amount greater than zero'), findsOneWidget);

    await tapKey(tester, '9');
    await tapKey(tester, '9');
    await tapKey(tester, '9');
    await tapKey(tester, '9');
    await tapKey(tester, '9');
    await tapKey(tester, '9');
    expect(find.text('999,999'), findsOneWidget);

    await commit(tester);
    await reopenApp(tester);
    expect(find.text('Choose a category'), findsNothing);
    expect(find.text('Food'), findsWidgets);
    expect(find.text('-999,999'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Traditional Chinese transaction page names the selected category',
    (tester) async {
      await pumpAccountBook(tester, locale: const Locale('zh'));
      await tester.tap(find.byTooltip('記一筆'));
      await tester.pumpAndSettle();

      expect(find.text('飲食'), findsOneWidget);
      expect(find.text('現金'), findsOneWidget);
      expect(selectedCategory('飲食'), findsOneWidget);

      await tester.tap(find.text('飲食'));
      await tester.pump();
      expect(selectedCategory('飲食'), findsOneWidget);

      await tester.tap(find.widgetWithText(TextButton, '8'));
      await tester.pump();
      await tester.tap(find.byTooltip('儲存'));
      await tester.pumpAndSettle();
      await reopenApp(tester);

      expect(find.text('飲食'), findsWidgets);
      expect(find.text('-8'), findsWidgets);
    },
  );

  testWidgets('Equals finishes a calculation before save', (tester) async {
    await pumpAccountBook(tester);
    await openTransaction(tester);

    await tapKey(tester, '8');
    await tapKey(tester, '+');
    expect(find.byTooltip('Save'), findsNothing);
    expect(find.byTooltip('Equals'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);

    await tapKey(tester, '2');
    await tester.tap(find.byTooltip('Equals'));
    await tester.pump();
    expect(find.text('10'), findsOneWidget);
    expect(find.byTooltip('Save'), findsOneWidget);

    await commit(tester);
    await reopenApp(tester);
    expect(find.text('-10'), findsWidgets);
  });

  testWidgets('Divide by zero keeps the equals key', (tester) async {
    await pumpAccountBook(tester);
    await openTransaction(tester);
    await tapKey(tester, '8');
    await tapKey(tester, '÷');
    await tapKey(tester, '0');
    await tester.tap(find.byTooltip('Equals'));
    await tester.pump();
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Enter an amount greater than zero'), findsOneWidget);
    expect(find.byTooltip('Save'), findsNothing);
  });

  testWidgets('Commit key is taller than wide and category gaps match', (
    tester,
  ) async {
    await pumpAccountBook(tester);
    await openTransaction(tester);

    final button = tester.getSize(find.byType(FilledButton));
    expect(button.height, greaterThan(button.width));

    double centerOf(IconData icon) {
      return tester.getCenter(find.byIcon(icon)).dx;
    }

    final food = centerOf(Icons.restaurant_outlined);
    final transit = centerOf(Icons.directions_transit_outlined);
    final housing = centerOf(Icons.home_outlined);
    final shopping = centerOf(Icons.shopping_bag_outlined);
    final gaps = [transit - food, housing - transit, shopping - housing];
    expect(gaps[0], closeTo(gaps[1], 0.5));
    expect(gaps[1], closeTo(gaps[2], 0.5));
    final first = tester.getRect(find.byType(TransactionCategoryCell).first);
    final fourth = tester.getRect(find.byType(TransactionCategoryCell).at(3));
    expect(first.left, 8);
    expect(fourth.right, 382);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Keypad presses leave the category grid in place', (
    tester,
  ) async {
    await pumpAccountBook(tester);
    await openTransaction(tester);
    final builds = TransactionCategoryGrid.debugBuildCount;
    await tapKey(tester, '1');
    await tapKey(tester, '8');
    expect(find.text('18'), findsOneWidget);
    expect(TransactionCategoryGrid.debugBuildCount, builds);
  });

  testWidgets('Transaction page lays out at a larger text scale', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpAccountBook(tester, size: const Size(360, 640));
    await openTransaction(tester);
    expect(selectedCategory('Food'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Transaction page lays out in dark mode at double text scale', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await pumpAccountBook(tester, size: const Size(320, 568));
    await openTransaction(tester);
    expect(selectedCategory('Food'), findsOneWidget);
    expect(find.byTooltip('Save'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Transaction date picker uses TableCalendar', (tester) async {
    await pumpAccountBook(tester);
    await openTransaction(tester);
    final now = DateTime.now();
    await tester.tap(find.text(DateFormat.MMMd('en').format(now)));
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate((widget) => widget is TableCalendar),
      findsOneWidget,
    );
    expect(find.text('Done'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);

    final other = now.day == 10 ? 11 : 10;
    await tester.tap(
      find.descendant(
        of: find.byWidgetPredicate((widget) => widget is TableCalendar),
        matching: find.text('$other'),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(
      find.text(DateFormat.MMMd('en').format(now.withDay(other))),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('returning to account detail reloads that account', (
    tester,
  ) async {
    await pumpAccountBook(tester);
    await openTransaction(tester);
    await tapKey(tester, '6');
    await commit(tester);

    await openAccounts(tester);
    await tester.tap(find.text('Cash'));
    await tester.pumpAndSettle();
    expect(find.text('-6'), findsWidgets);

    await tester.tap(find.text('Food'));
    await tester.pumpAndSettle();
    await tapKey(tester, '←');
    await tapKey(tester, '9');
    await commit(tester);

    expect(find.text('-9'), findsWidgets);
    expect(find.text('-6'), findsNothing);
  });
}

void expectAccountBeforeNoteAndAmount(
  WidgetTester tester,
  String account,
  String note,
  String amount,
) {
  final accountRect = tester.getRect(
    find.widgetWithText(OutlinedButton, account),
  );
  final labelRect = tester.getRect(find.text(account));
  final noteRect = tester.getRect(find.text(note));
  final amountRect = tester.getRect(
    find.descendant(
      of: find.byType(TransactionAmount),
      matching: find.text(amount),
    ),
  );
  expect(accountRect.width - labelRect.width, lessThan(40));
  expect(noteRect.left - accountRect.right, inInclusiveRange(8, 20));
  expect((accountRect.center.dy - noteRect.center.dy).abs(), lessThan(8));
  expect(amountRect.top, greaterThan(accountRect.bottom - 1));
  expect(amountRect.right, greaterThan(noteRect.right));
}

Finder selectedCategory(String label) {
  return find.byWidgetPredicate((widget) {
    return widget is Semantics &&
        widget.properties.label == label &&
        widget.properties.selected == true;
  });
}

Future<void> pumpAccountBook(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  Size size = const Size(390, 844),
}) async {
  tester.platformDispatcher.localeTestValue = locale;
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocaleTestValue);
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));

  await pumpApp(tester);
  await tester.pumpAndSettle();
}

Future<void> openTransaction(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Transaction'));
  await tester.pumpAndSettle();
}

Future<void> openTab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(of: find.byType(AppTabBar), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

Future<void> openAccounts(WidgetTester tester) async {
  await openTab(tester, 'Accounts');
}

Future<void> tapKey(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(TextButton, label));
  await tester.pump();
}

Future<void> commit(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Save'));
  await tester.pumpAndSettle();
}
