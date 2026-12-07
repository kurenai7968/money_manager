import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/routes/app_routes.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';

class AccountTransferButton extends StatelessWidget {
  final int? accountId;
  final VoidCallback onReturned;

  const AccountTransferButton({
    required this.accountId,
    required this.onReturned,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.l),
      child: SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: () => _open(context),
          child: Text(context.l10n.transfer),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context) async {
    await context.push(
      AppRoutes.transactionLocation(
        type: TransactionType.transfer.name,
        from: accountId,
      ),
    );
    if (!context.mounted) {
      return;
    }
    onReturned();
  }
}
