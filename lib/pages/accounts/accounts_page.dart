import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/accounts/bloc/accounts_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/accounts_app_bar.dart';
import 'package:money_manager/pages/accounts/widgets/account_list/accounts_body.dart';

class AccountsPage extends StatelessWidget {
  const AccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AccountsBloc(accounts: context.read(), accountBook: context.read())
            ..add(const AccountsInitialized()),
      child: BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
        selector: (state) => state.appSetting,
        builder: (context, appSetting) {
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
            builder: (context, state) {
              return Scaffold(
                appBar: AccountsAppBar(
                  onReturned: () => context.read<AccountsBloc>().add(
                    const AccountsInitialized(),
                  ),
                ),
                body: AccountsBody(
                  assets: state.assets,
                  liabilities: state.liabilities,
                  netWorth: state.netWorth,
                  locale: context.formatLocale(appSetting),
                  onReorder: (ids) => context.read<AccountsBloc>().add(
                    AccountsReorderPressed(ids),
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
