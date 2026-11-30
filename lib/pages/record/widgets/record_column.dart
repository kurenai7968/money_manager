import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/models/amount_expression/amount_expression.dart';
import 'package:money_manager/pages/record/widgets/record_amount/record_amount.dart';
import 'package:money_manager/pages/record/widgets/record_amount/record_error_text.dart';
import 'package:money_manager/pages/record/widgets/record_keypad/record_keypad.dart';
import 'package:money_manager/pages/record/widgets/record_meta/record_meta.dart';
import 'package:money_manager/pages/record/widgets/record_picker.dart';

class RecordColumn extends StatelessWidget {
  const RecordColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocBuilder<RecordBloc, RecordState>(
            buildWhen: (previous, current) =>
                previous.type != current.type ||
                previous.visibleCategories != current.visibleCategories ||
                previous.accounts != current.accounts ||
                previous.categoryId != current.categoryId ||
                previous.fromId != current.fromId ||
                previous.toId != current.toId,
            builder: (context, state) {
              return RecordPicker(
                type: state.type,
                categories: state.visibleCategories,
                accounts: state.accounts,
                categoryId: state.categoryId,
                fromId: state.fromId,
                toId: state.toId,
                onCategory: (id) =>
                    context.read<RecordBloc>().add(RecordCategorySelected(id)),
                onFrom: (id) => context.read<RecordBloc>().add(
                  RecordTransferFromSelected(id),
                ),
                onTo: (id) => context.read<RecordBloc>().add(
                  RecordTransferToSelected(id),
                ),
              );
            },
          ),
        ),
        BlocSelector<RecordBloc, RecordState, RecordError>(
          selector: (state) => state.error,
          builder: (context, error) => RecordErrorText(error: error),
        ),
        BlocSelector<RecordBloc, RecordState, AmountExpression>(
          selector: (state) => state.expression,
          builder: (context, expression) =>
              RecordAmount(expression: expression),
        ),
        BlocBuilder<RecordBloc, RecordState>(
          buildWhen: (previous, current) =>
              previous.note != current.note ||
              previous.type != current.type ||
              previous.accounts != current.accounts ||
              previous.accountId != current.accountId,
          builder: (context, state) {
            return RecordMeta(
              note: state.note,
              type: state.type,
              accounts: state.accounts,
              accountId: state.accountId,
              onNote: (note) =>
                  context.read<RecordBloc>().add(RecordNoteChanged(note)),
              onAccount: (id) =>
                  context.read<RecordBloc>().add(RecordAccountSelected(id)),
            );
          },
        ),
        BlocSelector<RecordBloc, RecordState, AmountExpression>(
          selector: (state) => state.expression,
          builder: (context, expression) {
            return RecordKeypad(
              expression: expression,
              onDigit: (digit) =>
                  context.read<RecordBloc>().add(RecordDigitPressed(digit)),
              onDoubleZero: () => context.read<RecordBloc>().add(
                const RecordDoubleZeroPressed(),
              ),
              onDecimal: () =>
                  context.read<RecordBloc>().add(const RecordDecimalPressed()),
              onBackspace: () => context.read<RecordBloc>().add(
                const RecordBackspacePressed(),
              ),
              onClear: () =>
                  context.read<RecordBloc>().add(const RecordClearPressed()),
              onOperator: (operator) => context.read<RecordBloc>().add(
                RecordOperatorPressed(operator),
              ),
              onEquals: () =>
                  context.read<RecordBloc>().add(const RecordEqualsPressed()),
              onSubmit: () =>
                  context.read<RecordBloc>().add(const RecordSavePressed()),
            );
          },
        ),
      ],
    );
  }
}
