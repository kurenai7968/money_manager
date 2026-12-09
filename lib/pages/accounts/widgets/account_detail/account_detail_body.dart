import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/accounts/bloc/account_detail_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_detail/account_balance_header.dart';
import 'package:money_manager/pages/accounts/widgets/account_detail/account_transfer_button.dart';
import 'package:money_manager/widgets/transaction/transaction_list.dart';
import 'package:money_manager/models/account_book_kinds/account_type.dart';

class AccountDetailBody extends StatelessWidget {
  const AccountDetailBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountDetailBloc, AccountDetailState>(
      builder: (context, state) {
        final account = state.account;
        if (account == null) {
          return const SizedBox.shrink();
        }
        final locale = context.bookLocale;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AccountBalanceHeader(
              credit: account.type == AccountType.credit,
              balance: state.balance,
              locale: locale,
            ),
            Expanded(
              child: TransactionList(
                days: state.days,
                categories: state.categories,
                accounts: state.accounts,
                locale: locale,
                onReturned: () => _reload(context),
              ),
            ),
            AccountTransferButton(
              accountId: account.id,
              onReturned: () => _reload(context),
            ),
          ],
        );
      },
    );
  }

  void _reload(BuildContext context) {
    context.read<AccountDetailBloc>().add(const AccountDetailInitialized());
  }
}
