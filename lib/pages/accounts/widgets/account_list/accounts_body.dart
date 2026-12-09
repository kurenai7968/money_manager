import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/accounts/bloc/accounts_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/account_group.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/accounts_net_worth.dart';

class AccountsBody extends StatelessWidget {
  const AccountsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsBloc, AccountsState>(
      buildWhen: (previous, current) =>
          previous.accounts != current.accounts ||
          previous.balances != current.balances ||
          previous.netWorth != current.netWorth,
      builder: (context, state) {
        final assets = state.assets;
        final liabilities = state.liabilities;
        if (assets.isEmpty && liabilities.isEmpty) {
          return Center(child: Text(context.l10n.emptyAccounts));
        }
        final locale = context.bookLocale;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: AccountsNetWorth(netWorth: state.netWorth, locale: locale),
            ),
            if (assets.isNotEmpty)
              AccountGroup(
                key: const ValueKey('assets'),
                title: context.l10n.assets,
                lines: assets,
                locale: locale,
                onReorder: (ids) => context.read<AccountsBloc>().add(
                  AccountsReorderPressed(ids),
                ),
              ),
            if (liabilities.isNotEmpty)
              AccountGroup(
                key: const ValueKey('liabilities'),
                title: context.l10n.liabilities,
                lines: liabilities,
                locale: locale,
                onReorder: (ids) => context.read<AccountsBloc>().add(
                  AccountsReorderPressed(ids),
                ),
              ),
          ],
        );
      },
    );
  }
}
