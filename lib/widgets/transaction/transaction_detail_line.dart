import 'package:material_ui/material_ui.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction/transaction_note.dart';

class TransactionDetailLine extends StatelessWidget {
  final String note;
  final String accountLabel;
  final TextStyle? style;

  const TransactionDetailLine({
    required this.note,
    required this.accountLabel,
    required this.style,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: note.isEmpty
              ? const SizedBox.shrink()
              : TransactionNote(note: note, style: style),
        ),
        if (accountLabel.isNotEmpty) ...[
          const SizedBox(width: AppSpacing.s),
          Flexible(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                accountLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: style,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
