import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_amount/transaction_amount.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_keypad/transaction_keypad.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_meta/transaction_meta.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_picker.dart';

class TransactionColumn extends StatelessWidget {
  const TransactionColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Expanded(child: TransactionPicker()),
        Divider(height: 1, thickness: 1),
        TransactionMeta(),
        TransactionAmount(),
        TransactionKeypad(),
      ],
    );
  }
}
