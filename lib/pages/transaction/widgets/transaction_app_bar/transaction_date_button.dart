import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_date_dialog.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_date_title.dart';

class TransactionDateButton extends StatelessWidget {
  final DateTime date;
  final Locale locale;
  final FirstDayOfWeek firstDayOfWeek;

  const TransactionDateButton({
    required this.date,
    required this.locale,
    required this.firstDayOfWeek,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => _pickDate(context),
      child: Text(
        transactionDateTitle(locale, date),
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDialog<DateTime>(
      context: context,
      builder: (context) {
        return TransactionDateDialog(
          initial: date,
          firstDayOfWeek: firstDayOfWeek,
          locale: locale,
        );
      },
    );
    if (picked != null && context.mounted) {
      context.read<TransactionBloc>().add(TransactionDateSelected(picked));
    }
  }
}
