import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/day_account_book.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction/transaction_list.dart';

class HomeRecentList extends StatelessWidget {
  final List<DayAccountBook> days;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final Locale locale;
  final EdgeInsets listPadding;
  final VoidCallback onTransactionReturned;

  const HomeRecentList({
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
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.l,
            AppSpacing.xl,
            AppSpacing.l,
            AppSpacing.s,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              context.l10n.recent,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ),
        Expanded(
          child: days.isEmpty
              ? Center(child: Text(context.l10n.emptyMonth))
              : TransactionList(
                  days: days,
                  categories: categories,
                  accounts: accounts,
                  locale: locale,
                  padding: listPadding,
                  onReturned: onTransactionReturned,
                ),
        ),
      ],
    );
  }
}
