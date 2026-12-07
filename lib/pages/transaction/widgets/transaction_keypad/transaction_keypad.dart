import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/models/amount_expression/amount_expression.dart';
import 'package:money_manager/pages/transaction/models/amount_expression/amount_operator.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_commit_key.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad_key.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionKeypad extends StatelessWidget {
  final AmountExpression expression;
  final ValueChanged<String> onDigit;
  final VoidCallback onDoubleZero;
  final VoidCallback onDecimal;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final ValueChanged<AmountOperator> onOperator;
  final VoidCallback onEquals;
  final VoidCallback onSubmit;

  const TransactionKeypad({
    required this.expression,
    required this.onDigit,
    required this.onDoubleZero,
    required this.onDecimal,
    required this.onBackspace,
    required this.onClear,
    required this.onOperator,
    required this.onEquals,
    required this.onSubmit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pending = scheme.primary;
    final quiet = scheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s,
        AppSpacing.s,
        AppSpacing.s,
        AppSpacing.l,
      ),
      child: Column(
        children: [
          Row(
            children: [
              for (final (label, operator) in _operators)
                Expanded(
                  child: TransactionKeypadKey(
                    label: label,
                    color: expression.operator == operator ? pending : quiet,
                    onPressed: () => onOperator(operator),
                  ),
                ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    for (final row in _digits)
                      Row(
                        children: [
                          for (final digit in row)
                            Expanded(
                              child: TransactionKeypadKey(
                                label: digit,
                                onPressed: () => onDigit(digit),
                              ),
                            ),
                        ],
                      ),
                    Row(
                      children: [
                        Expanded(
                          child: TransactionKeypadKey(
                            label: '0',
                            onPressed: () => onDigit('0'),
                          ),
                        ),
                        Expanded(
                          child: TransactionKeypadKey(
                            label: '.',
                            onPressed: onDecimal,
                          ),
                        ),
                        Expanded(
                          child: TransactionKeypadKey(
                            label: '00',
                            onPressed: onDoubleZero,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    TransactionKeypadKey(
                      label: 'C',
                      color: quiet,
                      onPressed: onClear,
                    ),
                    TransactionKeypadKey(
                      label: '←',
                      color: quiet,
                      onPressed: onBackspace,
                    ),
                    TransactionCommitKey(
                      calculating: expression.hasOperator,
                      onEquals: onEquals,
                      onSubmit: onSubmit,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

const _operators = [
  ('+', AmountOperator.add),
  ('−', AmountOperator.subtract),
  ('×', AmountOperator.multiply),
  ('÷', AmountOperator.divide),
];

const _digits = [
  ['1', '2', '3'],
  ['4', '5', '6'],
  ['7', '8', '9'],
];
