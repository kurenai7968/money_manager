import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_commit_key.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad_key.dart';

class TransactionKeypadSide extends StatelessWidget {
  const TransactionKeypadSide({super.key});

  @override
  Widget build(BuildContext context) {
    final quiet = Theme.of(context).colorScheme.onSurfaceVariant;
    return BlocSelector<TransactionBloc, TransactionState, bool>(
      selector: (state) => state.expression.hasOperator,
      builder: (context, calculating) {
        return Column(
          children: [
            TransactionKeypadKey(
              label: 'C',
              color: quiet,
              onPressed: () => context.read<TransactionBloc>().add(
                const TransactionClearPressed(),
              ),
            ),
            TransactionKeypadKey(
              label: '←',
              color: quiet,
              onPressed: () => context.read<TransactionBloc>().add(
                const TransactionBackspacePressed(),
              ),
            ),
            TransactionCommitKey(
              calculating: calculating,
              onEquals: () => context.read<TransactionBloc>().add(
                const TransactionEqualsPressed(),
              ),
              onSubmit: () => context.read<TransactionBloc>().add(
                const TransactionSavePressed(),
              ),
            ),
          ],
        );
      },
    );
  }
}
