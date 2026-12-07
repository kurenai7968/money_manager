import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/routes/app_routes.dart';

class HomeTransactionButton extends StatelessWidget {
  static const listClearance = 88.0;

  final VoidCallback onReturned;

  const HomeTransactionButton({required this.onReturned, super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FloatingActionButton(
      tooltip: context.l10n.transaction,
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      onPressed: () async {
        await context.push(AppRoutes.transaction.path);
        if (!context.mounted) {
          return;
        }
        onReturned();
      },
      child: const Icon(Icons.add),
    );
  }
}
