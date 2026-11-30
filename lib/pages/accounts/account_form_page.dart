import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/accounts/bloc/account_form_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_form_app_bar.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_form_body.dart';
import 'package:money_manager/core/extensions/category_language_code.dart';

class AccountFormPage extends StatelessWidget {
  final int? accountId;

  const AccountFormPage({this.accountId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
      selector: (state) => state.appSetting,
      builder: (context, appSetting) {
        final locale = context.formatLocale(appSetting);
        final languageCode = categoryLanguageCodeFor(locale);
        return BlocProvider(
          create: (context) =>
              AccountFormBloc(
                accounts: context.read(),
                accountBook: context.read(),
              )..add(
                AccountFormInitialized(
                  accountId: accountId,
                  languageCode: languageCode,
                  locale: locale,
                ),
              ),
          child: BlocListener<AccountFormBloc, AccountFormState>(
            listenWhen: (previous, current) => current.saved && !previous.saved,
            listener: (context, state) => context.pop(),
            child: BlocBuilder<AccountFormBloc, AccountFormState>(
              buildWhen: (previous, current) =>
                  previous.prepared != current.prepared ||
                  previous.name != current.name ||
                  previous.icon != current.icon ||
                  previous.type != current.type ||
                  previous.error != current.error ||
                  previous.canDelete != current.canDelete,
              builder: (context, state) {
                return Scaffold(
                  appBar: AccountFormAppBar(editing: accountId != null),
                  body: AccountFormBody(
                    accountId: accountId,
                    state: state,
                    onIcon: (icon) => context.read<AccountFormBloc>().add(
                      AccountFormIconSelected(icon),
                    ),
                    onType: (type) => context.read<AccountFormBloc>().add(
                      AccountFormTypeSelected(type),
                    ),
                    onSave: (name) => context.read<AccountFormBloc>().add(
                      AccountFormSavePressed(
                        name: name,
                        languageCode: languageCode,
                      ),
                    ),
                    onDelete: () => context.read<AccountFormBloc>().add(
                      const AccountFormArchivePressed(),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
