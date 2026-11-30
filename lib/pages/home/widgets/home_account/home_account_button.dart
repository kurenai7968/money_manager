import 'package:material_ui/material_ui.dart';
import 'package:money_manager/themes/app_themes.dart';

class HomeAccountButton extends StatelessWidget {
  final String label;
  final String tooltip;
  final VoidCallback onPressed;

  const HomeAccountButton({
    required this.label,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          height: kToolbarHeight,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final showIcon = constraints.maxWidth >= 36;
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                  if (showIcon) ...[
                    const SizedBox(width: AppSpacing.xs),
                    const Icon(Icons.expand_more, size: 18),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
