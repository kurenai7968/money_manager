import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad_digits.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad_operators.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad_side.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionKeypad extends StatelessWidget {
  const TransactionKeypad({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s,
        AppSpacing.s,
        AppSpacing.s,
        AppSpacing.l,
      ),
      child: Column(
        children: [
          TransactionKeypadOperators(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: TransactionKeypadDigits()),
              Expanded(child: TransactionKeypadSide()),
            ],
          ),
        ],
      ),
    );
  }
}
