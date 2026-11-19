import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/routes/app_routes.dart';
import 'package:money_manager/widgets/base_app_bar.dart';

class AccountsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onReturned;

  const AccountsAppBar({required this.onReturned, super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return BaseAppBar(
      title: Text(context.l10n.accounts),
      actions: [
        TextButton(
          onPressed: () async {
            await context.push(AppRoutes.accountNew.path);
            if (!context.mounted) {
              return;
            }
            onReturned();
          },
          child: Text(context.l10n.add),
        ),
      ],
    );
  }
}
