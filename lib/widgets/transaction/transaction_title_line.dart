import 'package:material_ui/material_ui.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionTitleLine extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;

  const TransactionTitleLine({
    required this.title,
    required this.amount,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium;
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        const SizedBox(width: AppSpacing.s),
        Text(amount, maxLines: 1, style: style?.copyWith(color: color)),
      ],
    );
  }
}
