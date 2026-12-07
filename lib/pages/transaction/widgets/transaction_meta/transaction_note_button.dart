import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_meta/transaction_note_dialog.dart';

class TransactionNoteButton extends StatelessWidget {
  final String note;
  final ValueChanged<String> onNote;

  const TransactionNoteButton({
    required this.note,
    required this.onNote,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = note.isEmpty ? scheme.onSurfaceVariant : scheme.onSurface;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        onPressed: () => _edit(context),
        style: TextButton.styleFrom(
          foregroundColor: color,
          minimumSize: const Size(0, 36),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: EdgeInsets.zero,
          alignment: AlignmentDirectional.centerStart,
        ),
        child: Text(
          note.isEmpty ? context.l10n.remark : note,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: color),
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => TransactionNoteDialog(initial: note),
    );
    if (result != null && context.mounted) {
      onNote(result.trim());
    }
  }
}
