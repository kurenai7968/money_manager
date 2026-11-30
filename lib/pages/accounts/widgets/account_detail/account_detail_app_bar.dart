import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/routes/app_routes.dart';
import 'package:money_manager/widgets/base_app_bar.dart';

class AccountDetailAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final int accountId;
  final AccountModel? account;

  const AccountDetailAppBar({
    required this.accountId,
    required this.account,
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final account = this.account;
    final title = account == null
        ? context.l10n.accounts
        : account.labelFor(context.categoryLanguageCode);
    return BaseAppBar(
      title: Text(title),
      actions: [
        if (account != null)
          TextButton(
            onPressed: () => context.push(AppRoutes.editAccount(accountId)),
            child: Text(context.l10n.edit),
          ),
      ],
    );
  }
}
