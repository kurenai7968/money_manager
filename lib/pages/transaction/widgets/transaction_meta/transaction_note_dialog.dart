import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';

class TransactionNoteDialog extends StatefulWidget {
  final String initial;

  const TransactionNoteDialog({required this.initial, super.key});

  @override
  State<TransactionNoteDialog> createState() => _TransactionNoteDialogState();
}

class _TransactionNoteDialogState extends State<TransactionNoteDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.remark),
      content: TextField(controller: _controller, autofocus: true),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(context.l10n.save),
        ),
      ],
    );
  }
}
