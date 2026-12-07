import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/models/amount_expression/amount_expression.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_amount/transaction_amount.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_meta/transaction_meta.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_picker.dart';

class TransactionColumn extends StatelessWidget {
  const TransactionColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocBuilder<TransactionBloc, TransactionState>(
            buildWhen: (previous, current) =>
                previous.type != current.type ||
                previous.visibleCategories != current.visibleCategories ||
                previous.accounts != current.accounts ||
                previous.categoryId != current.categoryId ||
                previous.fromId != current.fromId ||
                previous.toId != current.toId,
            builder: (context, state) {
              return TransactionPicker(
                type: state.type,
                categories: state.visibleCategories,
                accounts: state.accounts,
                categoryId: state.categoryId,
                fromId: state.fromId,
                toId: state.toId,
                onCategory: (id) => context.read<TransactionBloc>().add(
                  TransactionCategorySelected(id),
                ),
                onFrom: (id) => context.read<TransactionBloc>().add(
                  TransactionTransferFromSelected(id),
                ),
                onTo: (id) => context.read<TransactionBloc>().add(
                  TransactionTransferToSelected(id),
                ),
              );
            },
          ),
        ),
        const Divider(height: 1, thickness: 1),
        BlocBuilder<TransactionBloc, TransactionState>(
          buildWhen: (previous, current) =>
              previous.note != current.note ||
              previous.type != current.type ||
              previous.accounts != current.accounts ||
              previous.accountId != current.accountId,
          builder: (context, state) {
            return TransactionMeta(
              note: state.note,
              type: state.type,
              accounts: state.accounts,
              accountId: state.accountId,
              onNote: (note) => context.read<TransactionBloc>().add(
                TransactionNoteChanged(note),
              ),
              onAccount: (id) => context.read<TransactionBloc>().add(
                TransactionAccountSelected(id),
              ),
            );
          },
        ),
        BlocSelector<TransactionBloc, TransactionState, AmountExpression>(
          selector: (state) => state.expression,
          builder: (context, expression) =>
              TransactionAmount(expression: expression),
        ),
        BlocSelector<TransactionBloc, TransactionState, AmountExpression>(
          selector: (state) => state.expression,
          builder: (context, expression) {
            return TransactionKeypad(
              expression: expression,
              onDigit: (digit) => context.read<TransactionBloc>().add(
                TransactionDigitPressed(digit),
              ),
              onDoubleZero: () => context.read<TransactionBloc>().add(
                const TransactionDoubleZeroPressed(),
              ),
              onDecimal: () => context.read<TransactionBloc>().add(
                const TransactionDecimalPressed(),
              ),
              onBackspace: () => context.read<TransactionBloc>().add(
                const TransactionBackspacePressed(),
              ),
              onClear: () => context.read<TransactionBloc>().add(
                const TransactionClearPressed(),
              ),
              onOperator: (operator) => context.read<TransactionBloc>().add(
                TransactionOperatorPressed(operator),
              ),
              onEquals: () => context.read<TransactionBloc>().add(
                const TransactionEqualsPressed(),
              ),
              onSubmit: () => context.read<TransactionBloc>().add(
                const TransactionSavePressed(),
              ),
            );
          },
        ),
      ],
    );
  }
}
