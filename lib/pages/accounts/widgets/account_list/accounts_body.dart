import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/accounts/models/account_line.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/account_group.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/accounts_net_worth.dart';

class AccountsBody extends StatelessWidget {
  final List<AccountLine> assets;
  final List<AccountLine> liabilities;
  final double netWorth;
  final Locale locale;
  final ValueChanged<List<int>> onReorder;

  const AccountsBody({
    required this.assets,
    required this.liabilities,
    required this.netWorth,
    required this.locale,
    required this.onReorder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (assets.isEmpty && liabilities.isEmpty) {
      return Center(child: Text(context.l10n.emptyAccounts));
    }
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: AccountsNetWorth(netWorth: netWorth, locale: locale),
        ),
        if (assets.isNotEmpty)
          AccountGroup(
            key: const ValueKey('assets'),
            title: context.l10n.assets,
            lines: assets,
            locale: locale,
            onReorder: onReorder,
          ),
        if (liabilities.isNotEmpty)
          AccountGroup(
            key: const ValueKey('liabilities'),
            title: context.l10n.liabilities,
            lines: liabilities,
            locale: locale,
            onReorder: onReorder,
          ),
      ],
    );
  }
}
