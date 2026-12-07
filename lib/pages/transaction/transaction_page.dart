import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_amount/transaction_error_message.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_bar.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_column.dart';

class TransactionPage extends StatelessWidget {
  final int? transactionId;
  final TransactionType? initialType;
  final int? initialAccountId;

  const TransactionPage({
    this.transactionId,
    this.initialType,
    this.initialAccountId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TransactionBloc(accountBook: context.read())
        ..add(
          TransactionInitialized(
            transactionId: transactionId,
            initialType: initialType,
            initialAccountId: initialAccountId,
          ),
        ),
      child: BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
        selector: (state) => state.appSetting,
        builder: (context, appSetting) {
          final locale = context.formatLocale(appSetting);
          return BlocListener<TransactionBloc, TransactionState>(
            listenWhen: (previous, current) =>
                current.closePage && !previous.closePage,
            listener: (context, state) => context.pop(),
            child: ScaffoldMessenger(
              child: Scaffold(
                appBar: TransactionBar(
                  locale: locale,
                  firstDayOfWeek: appSetting.firstDayOfWeek,
                ),
                body: BlocListener<TransactionBloc, TransactionState>(
                  listenWhen: (previous, current) =>
                      previous.error != current.error ||
                      previous.failureCount != current.failureCount,
                  listener: (context, state) {
                    final messenger = ScaffoldMessenger.of(context);
                    final message = transactionErrorMessage(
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
                  child: const SafeArea(top: false, child: TransactionColumn()),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
