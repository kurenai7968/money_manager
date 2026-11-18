import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/themes/app_themes.dart';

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

class RecordCommitKey extends StatelessWidget {
  static const _height = 96.0;
  static const _maxWidth = 72.0;

  final bool calculating;
  final VoidCallback onEquals;
  final VoidCallback onSubmit;

  const RecordCommitKey({
    required this.calculating,
    required this.onEquals,
    required this.onSubmit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth < _maxWidth
            ? constraints.maxWidth
            : _maxWidth;
        return SizedBox(
          height: _height,
          width: double.infinity,
          child: Align(
            child: SizedBox(
              width: width,
              height: _height,
              child: Tooltip(
                message: calculating ? context.l10n.equals : context.l10n.save,
                child: FilledButton(
                  onPressed: calculating ? onEquals : onSubmit,
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.m),
                    ),
                  ),
                  child: calculating
                      ? Text(
                          '=',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: scheme.onPrimary),
                        )
                      : const Icon(Icons.check),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
