import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';

class TransactionCloseListener extends StatelessWidget {
  final Widget child;

  const TransactionCloseListener({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionBloc, TransactionState>(
      listenWhen: (previous, current) =>
          current.closePage && !previous.closePage,
      listener: (context, state) => context.pop(),
      child: child,
    );
  }
}
