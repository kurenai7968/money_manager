import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/day_account_book.dart';
import 'package:money_manager/pages/accounts/widgets/account_detail/account_balance_header.dart';
import 'package:money_manager/pages/accounts/widgets/account_detail/account_transfer_button.dart';
import 'package:money_manager/widgets/transaction/transaction_list.dart';
import 'package:money_manager/models/account_book_kinds/account_type.dart';

class AccountDetailBody extends StatelessWidget {
  final AccountModel? account;
  final double balance;
  final List<DayAccountBook> days;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final Locale locale;
  final VoidCallback onReturned;

  const AccountDetailBody({
    required this.account,
    required this.balance,
    required this.days,
    required this.categories,
    required this.accounts,
    required this.locale,
    required this.onReturned,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final account = this.account;
    if (account == null) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AccountBalanceHeader(
          credit: account.type == AccountType.credit,
          balance: balance,
          locale: locale,
        ),
        Expanded(
          child: TransactionList(
            days: days,
            categories: categories,
            accounts: accounts,
            locale: locale,
            onReturned: onReturned,
          ),
        ),
        AccountTransferButton(accountId: account.id, onReturned: onReturned),
      ],
    );
  }
}
