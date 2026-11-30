import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/accounts/bloc/account_detail_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_detail/account_detail_app_bar.dart';
import 'package:money_manager/pages/accounts/widgets/account_detail/account_detail_body.dart';

class AccountDetailPage extends StatelessWidget {
  final int accountId;

  const AccountDetailPage({required this.accountId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AccountDetailBloc(accountId: accountId, accountBook: context.read())
            ..add(const AccountDetailInitialized()),
      child: BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
        selector: (state) => state.appSetting,
        builder: (context, appSetting) {
          return BlocBuilder<AccountDetailBloc, AccountDetailState>(
            builder: (context, state) {
              return Scaffold(
                appBar: AccountDetailAppBar(
                  accountId: accountId,
                  account: state.account,
                ),
                body: AccountDetailBody(
                  account: state.account,
                  balance: state.balance,
                  days: state.days,
                  categories: state.categories,
                  accounts: state.accounts,
                  locale: context.formatLocale(appSetting),
                  onReturned: () => context.read<AccountDetailBloc>().add(
                    const AccountDetailInitialized(),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
