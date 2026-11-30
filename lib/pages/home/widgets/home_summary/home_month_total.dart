import 'package:material_ui/material_ui.dart';

class HomeMonthTotal extends StatelessWidget {
  final String label;
  final String amount;
  final Color color;
  final CrossAxisAlignment align;

  const HomeMonthTotal({
    required this.label,
    required this.amount,
    required this.color,
    required this.align,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(label, style: muted),
        Text(
          amount,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: color),
        ),
      ],
    );
  }
}
