import 'package:money_manager/models/transaction_model.dart';

sealed class TransactionListEntry {}

class TransactionDayEntry extends TransactionListEntry {
  final DateTime day;
  final double expense;
  final bool first;
  final bool collapsed;

  TransactionDayEntry({
    required this.day,
    required this.expense,
    required this.first,
    required this.collapsed,
  });
}

class TransactionRowEntry extends TransactionListEntry {
  final TransactionModel transaction;
  final bool divider;

  TransactionRowEntry({required this.transaction, required this.divider});
}
