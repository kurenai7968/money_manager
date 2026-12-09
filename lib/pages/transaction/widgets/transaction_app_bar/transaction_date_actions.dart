import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';

class TransactionDateActions extends StatelessWidget {
  final DateTime day;

  const TransactionDateActions({required this.day, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, day),
          child: Text(context.l10n.done),
        ),
      ],
    );
  }
}
