import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad_key.dart';

class TransactionKeypadDigits extends StatelessWidget {
  const TransactionKeypadDigits({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final row in _rows)
          Row(
            children: [
              for (final digit in row)
                Expanded(
                  child: TransactionKeypadKey(
                    label: digit,
                    onPressed: () => context.read<TransactionBloc>().add(
                      TransactionDigitPressed(digit),
                    ),
                  ),
                ),
            ],
          ),
        Row(
          children: [
            Expanded(
              child: TransactionKeypadKey(
                label: '0',
                onPressed: () => context.read<TransactionBloc>().add(
                  const TransactionDigitPressed('0'),
                ),
              ),
            ),
            Expanded(
              child: TransactionKeypadKey(
                label: '.',
                onPressed: () => context.read<TransactionBloc>().add(
                  const TransactionDecimalPressed(),
                ),
              ),
            ),
            Expanded(
              child: TransactionKeypadKey(
                label: '00',
                onPressed: () => context.read<TransactionBloc>().add(
                  const TransactionDoubleZeroPressed(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

const _rows = [
  ['1', '2', '3'],
  ['4', '5', '6'],
  ['7', '8', '9'],
];
