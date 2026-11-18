import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/bloc/record_event.dart';
import 'package:money_manager/pages/record/bloc/record_state.dart';
import 'package:money_manager/pages/record/models/amount_expression.dart';
import 'package:money_manager/pages/record/widgets/record_keypad.dart';

class RecordKeypadBar extends StatelessWidget {
  const RecordKeypadBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<RecordBloc, RecordState, AmountExpression>(
      selector: (state) => state.expression,
      builder: (context, expression) {
        final bloc = context.read<RecordBloc>();
        return RecordKeypad(
          expression: expression,
          onDigit: (digit) => bloc.add(RecordDigitPressed(digit)),
          onDoubleZero: () => bloc.add(const RecordDoubleZeroPressed()),
          onDecimal: () => bloc.add(const RecordDecimalPressed()),
          onBackspace: () => bloc.add(const RecordBackspacePressed()),
          onClear: () => bloc.add(const RecordClearPressed()),
          onOperator: (operator) => bloc.add(RecordOperatorPressed(operator)),
          onEquals: () => bloc.add(const RecordEqualsPressed()),
          onSubmit: () => bloc.add(const RecordSavePressed()),
        );
      },
    );
  }
}
