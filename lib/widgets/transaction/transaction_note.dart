import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';

class TransactionNote extends StatelessWidget {
  final String note;
  final TextStyle? style;

  const TransactionNote({required this.note, required this.style, super.key});

  @override
  Widget build(BuildContext context) {
    final base = style;
    final matches = _noteTag.allMatches(note);
    if (base == null || matches.isEmpty) {
      return Text(
        note,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: base,
      );
    }
    final spans = <InlineSpan>[];
    var cursor = 0;
    for (final match in matches) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: note.substring(cursor, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(0),
          style: base.copyWith(color: context.accountBookColor(income: true)),
        ),
      );
      cursor = match.end;
    }
    if (cursor < note.length) {
      spans.add(TextSpan(text: note.substring(cursor)));
    }
    return Text.rich(
      TextSpan(style: base, children: spans),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

final _noteTag = RegExp(r'#[^\s#]+');
