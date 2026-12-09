import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/models/amount_expression/amount_operator.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad_key.dart';

class TransactionKeypadOperators extends StatelessWidget {
  const TransactionKeypadOperators({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<TransactionBloc, TransactionState, AmountOperator?>(
      selector: (state) => state.expression.operator,
      builder: (context, selected) {
        final scheme = Theme.of(context).colorScheme;
        return Row(
          children: [
            for (final (label, operator) in _operators)
              Expanded(
                child: TransactionKeypadKey(
                  label: label,
                  color: selected == operator
                      ? scheme.primary
                      : scheme.onSurfaceVariant,
                  onPressed: () => context.read<TransactionBloc>().add(
                    TransactionOperatorPressed(operator),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

const _operators = [
  ('+', AmountOperator.add),
  ('−', AmountOperator.subtract),
  ('×', AmountOperator.multiply),
  ('÷', AmountOperator.divide),
];
