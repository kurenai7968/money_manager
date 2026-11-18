import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/record/widgets/record_amount.dart';
import 'package:money_manager/pages/record/widgets/record_keypad_bar.dart';
import 'package:money_manager/pages/record/widgets/record_meta.dart';
import 'package:money_manager/pages/record/widgets/record_picker.dart';

class RecordBody extends StatelessWidget {
  const RecordBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      top: false,
      child: Column(
        children: [
          Expanded(child: RecordPicker()),
          RecordErrorText(),
          RecordAmount(),
          RecordMeta(),
          RecordKeypadBar(),
        ],
      ),
    );
  }
}
