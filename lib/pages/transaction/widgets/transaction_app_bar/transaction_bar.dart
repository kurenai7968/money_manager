import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_app_bar.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_type_bar.dart';

class TransactionBar extends StatelessWidget implements PreferredSizeWidget {
  final Locale locale;
  final FirstDayOfWeek firstDayOfWeek;

  const TransactionBar({
    required this.locale,
    required this.firstDayOfWeek,
    super.key,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + TransactionTypeBar.height);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionBloc, TransactionState>(
      buildWhen: (previous, current) =>
          previous.date != current.date ||
          previous.transactionId != current.transactionId ||
          previous.type != current.type,
      builder: (context, state) {
        return TransactionAppBar(
          date: state.date,
          transactionId: state.transactionId,
          type: state.type,
          locale: locale,
          firstDayOfWeek: firstDayOfWeek,
          onType: (type) => context.read<TransactionBloc>().add(
            TransactionTypeSelected(type),
          ),
          onDelete: () => context.read<TransactionBloc>().add(
            const TransactionDeletePressed(),
          ),
          onDate: (date) => context.read<TransactionBloc>().add(
            TransactionDateSelected(date),
          ),
        );
      },
    );
  }
}
