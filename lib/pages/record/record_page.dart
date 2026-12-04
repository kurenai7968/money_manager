import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/widgets/record_amount/record_error_message.dart';
import 'package:money_manager/pages/record/widgets/record_app_bar/record_bar.dart';
import 'package:money_manager/pages/record/widgets/record_column.dart';

class RecordPage extends StatelessWidget {
  final int? transactionId;
  final TransactionType? initialType;
  final int? initialAccountId;

  const RecordPage({
    this.transactionId,
    this.initialType,
    this.initialAccountId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RecordBloc(accountBook: context.read())
        ..add(
          RecordInitialized(
            transactionId: transactionId,
            initialType: initialType,
            initialAccountId: initialAccountId,
          ),
        ),
      child: BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
        selector: (state) => state.appSetting,
        builder: (context, appSetting) {
          final locale = context.formatLocale(appSetting);
          return BlocListener<RecordBloc, RecordState>(
            listenWhen: (previous, current) =>
                current.closePage && !previous.closePage,
            listener: (context, state) => context.pop(),
            child: ScaffoldMessenger(
              child: Scaffold(
                appBar: RecordBar(
                  locale: locale,
                  firstDayOfWeek: appSetting.firstDayOfWeek,
                ),
                body: BlocListener<RecordBloc, RecordState>(
                  listenWhen: (previous, current) =>
                      previous.error != current.error ||
                      previous.failureCount != current.failureCount,
                  listener: (context, state) {
                    final messenger = ScaffoldMessenger.of(context);
                    final message = recordErrorMessage(
                      context.l10n,
                      state.error,
                    );
                    if (message == null) {
                      messenger.hideCurrentSnackBar();
                      return;
                    }
                    messenger
                      ..hideCurrentSnackBar()
                      ..showSnackBar(SnackBar(content: Text(message)));
                  },
                  child: const SafeArea(top: false, child: RecordColumn()),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
