import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_amount/transaction_error_message.dart';

class TransactionErrorListener extends StatelessWidget {
  final Widget child;

  const TransactionErrorListener({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionBloc, TransactionState>(
      listenWhen: (previous, current) =>
          previous.error != current.error ||
          previous.failureCount != current.failureCount,
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        final message = transactionErrorMessage(context.l10n, state.error);
        if (message == null) {
          messenger.hideCurrentSnackBar();
          return;
        }
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(message)));
      },
      child: child,
    );
  }
}
