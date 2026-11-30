import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/record/widgets/record_meta/record_note_dialog.dart';

class RecordNoteButton extends StatelessWidget {
  final String note;
  final ValueChanged<String> onNote;

  const RecordNoteButton({required this.note, required this.onNote, super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        onPressed: () => _edit(context),
        child: Text(
          note.isEmpty ? context.l10n.remark : note,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => RecordNoteDialog(initial: note),
    );
    if (result != null && context.mounted) {
      onNote(result.trim());
    }
  }
}
