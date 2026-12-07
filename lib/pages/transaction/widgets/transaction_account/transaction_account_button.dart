import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_account/transaction_account_sheet.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_sheet.dart';

class TransactionAccountButton extends StatelessWidget {
  final List<AccountModel> accounts;
  final int? accountId;
  final ValueChanged<int> onAccount;

  const TransactionAccountButton({
    required this.accounts,
    required this.accountId,
    required this.onAccount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OutlinedButton(
      onPressed: accounts.isEmpty ? null : () => _pick(context),
      style: OutlinedButton.styleFrom(
        foregroundColor: scheme.onSurface,
        minimumSize: const Size(0, 36),
        maximumSize: const Size(double.infinity, 36),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
        side: BorderSide(color: scheme.outline),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.m),
        ),
        textStyle: Theme.of(context).textTheme.bodyLarge
            ?.copyWith(fontWeight: FontWeight.w500),
      ),
      child: Text(
        _label(context),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  String _label(BuildContext context) {
    for (final account in accounts) {
      if (account.id == accountId) {
        return account.labelFor(context.categoryLanguageCode);
      }
    }
    return context.l10n.chooseAccount;
  }

  Future<void> _pick(BuildContext context) async {
    final selected = await showAccountBookSheet<int>(
      context: context,
      maxHeightFactor: 0.5,
      builder: (context) {
        return TransactionAccountSheet(
          accounts: accounts,
          selectedId: accountId,
        );
      },
    );
    if (selected != null && context.mounted) {
      onAccount(selected);
    }
  }
}
