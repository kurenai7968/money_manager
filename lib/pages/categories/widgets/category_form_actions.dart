import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/themes/app_themes.dart';

class CategoryFormActions extends StatelessWidget {
  final bool canDelete;
  final VoidCallback onSave;
  final VoidCallback onDelete;

  const CategoryFormActions({
    required this.canDelete,
    required this.onSave,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: AppSpacing.xl),
        FilledButton(onPressed: onSave, child: Text(context.l10n.save)),
        if (canDelete)
          TextButton(onPressed: onDelete, child: Text(context.l10n.delete)),
      ],
    );
  }
}
