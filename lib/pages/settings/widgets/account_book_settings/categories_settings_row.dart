import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/routes/app_routes.dart';

class CategoriesSettingsRow extends StatelessWidget {
  const CategoriesSettingsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(context.l10n.categories),
      subtitle: Text(context.l10n.expenseAndIncome),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push(AppRoutes.categories.path),
    );
  }
}
