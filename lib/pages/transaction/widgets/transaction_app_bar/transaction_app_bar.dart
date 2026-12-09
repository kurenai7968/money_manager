import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_date_button.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_delete_button.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_type_bar.dart';
import 'package:money_manager/widgets/base_app_bar.dart';

class TransactionAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TransactionAppBar({super.key});

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + TransactionTypeBar.height);

  @override
  Widget build(BuildContext context) {
    final setting = context.appSetting;
    final locale = context.formatLocale(setting);
    return BlocBuilder<TransactionBloc, TransactionState>(
      buildWhen: (previous, current) =>
          previous.date != current.date ||
          previous.transactionId != current.transactionId,
      builder: (context, state) {
        return BaseAppBar(
          title: TransactionDateButton(
            date: state.date,
            locale: locale,
            firstDayOfWeek: setting.firstDayOfWeek,
          ),
          actions: [
            if (state.transactionId != null) const TransactionDeleteButton(),
          ],
          bottom: const TransactionTypeBar(),
        );
      },
    );
  }
}
