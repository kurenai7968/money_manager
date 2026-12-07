import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/day_account_book.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_month_donut.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_month_totals.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_recent_list.dart';
import 'package:money_manager/themes/app_themes.dart';

class HomeSummaryView extends StatelessWidget {
  final double income;
  final double expense;
  final double balance;
  final List<DayAccountBook> days;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final Locale locale;
  final EdgeInsets listPadding;
  final VoidCallback onTransactionReturned;

  const HomeSummaryView({
    required this.income,
    required this.expense,
    required this.balance,
    required this.days,
    required this.categories,
    required this.accounts,
    required this.locale,
    required this.listPadding,
    required this.onTransactionReturned,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeMonthTotals(income: income, expense: expense, locale: locale),
        const SizedBox(height: AppSpacing.xl),
        HomeMonthDonut(
          income: income,
          expense: expense,
          label: context.l10n.monthBalance,
          amount: formatAmount(balance, locale: locale),
        ),
        Expanded(
          child: HomeRecentList(
            days: days,
            categories: categories,
            accounts: accounts,
            locale: locale,
            listPadding: listPadding,
            onTransactionReturned: onTransactionReturned,
          ),
        ),
      ],
    );
  }
}
