import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_app_bar.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_close_listener.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_column.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_error_listener.dart';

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
      child: const TransactionCloseListener(
        child: ScaffoldMessenger(
          child: Scaffold(
            appBar: TransactionAppBar(),
            body: TransactionErrorListener(
              child: SafeArea(top: false, child: TransactionColumn()),
            ),
          ),
        ),
      ),
    );
  }
}
