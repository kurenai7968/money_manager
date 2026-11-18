import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/accounts/bloc/accounts_bloc.dart';
import 'package:money_manager/pages/accounts/bloc/accounts_event.dart';
import 'package:money_manager/pages/accounts/bloc/accounts_state.dart';
import 'package:money_manager/pages/accounts/widgets/account_group.dart';
import 'package:money_manager/pages/accounts/widgets/accounts_net_worth.dart';

class AccountsBody extends StatelessWidget {
  const AccountsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountsBloc, AccountsState>(
      listener: (context, state) {
        if (state.error == AccountsError.archiveBlocked) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(context.l10n.archiveBlocked)),
            );
        }
      },
      builder: (context, overview) {
        if (overview.assets.isEmpty && overview.liabilities.isEmpty) {
          return Center(child: Text(context.l10n.emptyAccounts));
        }
        final locale = Localizations.localeOf(context).toString();
        void reorder(List<int> ids) {
          context.read<AccountsBloc>().add(AccountsReorderPressed(ids));
        }

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: AccountsNetWorth(
                netWorth: overview.netWorth,
                locale: locale,
              ),
            ),
            if (overview.assets.isNotEmpty)
              AccountGroup(
                key: const ValueKey('assets'),
                title: context.l10n.assets,
                lines: overview.assets,
                onReorder: reorder,
              ),
            if (overview.liabilities.isNotEmpty)
              AccountGroup(
                key: const ValueKey('liabilities'),
                title: context.l10n.liabilities,
                lines: overview.liabilities,
                onReorder: reorder,
              ),
          ],
        );
      },
    );
  }
}
