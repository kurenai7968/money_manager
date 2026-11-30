import 'package:material_ui/material_ui.dart';

class RecordKeypadKey extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color? color;

  const RecordKeypadKey({
    required this.label,
    required this.onPressed,
    this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 48,
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          label,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: color ?? scheme.onSurface),
        ),
      ),
    );
  }
}
