import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/pages/accounts/bloc/account_detail_bloc.dart';
import 'package:money_manager/pages/accounts/bloc/account_detail_event.dart';
import 'package:money_manager/pages/accounts/bloc/account_detail_state.dart';
import 'package:money_manager/pages/accounts/widgets/account_balance_header.dart';
import 'package:money_manager/pages/accounts/widgets/account_transfer_button.dart';
import 'package:money_manager/widgets/transaction_list.dart';

class AccountDetailBody extends StatelessWidget {
  final int accountId;

  const AccountDetailBody({required this.accountId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountDetailBloc, AccountDetailState>(
      buildWhen: (previous, current) =>
          previous.account != current.account ||
          previous.balance != current.balance ||
          previous.history != current.history ||
          previous.days != current.days ||
          previous.categories != current.categories ||
          previous.accounts != current.accounts,
      builder: (context, state) {
        final account = state.account;
        if (account == null) {
          return const SizedBox.shrink();
        }
        final locale = Localizations.localeOf(context).toString();
        void reload() {
          context.read<AccountDetailBloc>().add(
            const AccountDetailInitialized(),
          );
        }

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
                onReturned: reload,
              ),
            ),
            AccountTransferButton(accountId: account.id, onReturned: reload),
          ],
        );
      },
    );
  }
}
