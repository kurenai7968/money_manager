import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_account/transaction_account_sheet.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_sheet.dart';

class TransactionTransferFields extends StatelessWidget {
  final List<AccountModel> accounts;
  final int? fromId;
  final int? toId;
  final ValueChanged<int> onFrom;
  final ValueChanged<int> onTo;

  const TransactionTransferFields({
    required this.accounts,
    required this.fromId,
    required this.toId,
    required this.onFrom,
    required this.onTo,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          title: Text(context.l10n.fromAccount),
          trailing: Text(
            _name(
              fromId,
              context.l10n.chooseAccount,
              context.categoryLanguageCode,
            ),
          ),
          onTap: () => _pick(context, onFrom, fromId),
        ),
        ListTile(
          title: Text(context.l10n.toAccount),
          trailing: Text(
            _name(
              toId,
              context.l10n.chooseAccount,
              context.categoryLanguageCode,
            ),
          ),
          onTap: () => _pick(context, onTo, toId),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: Text(
            context.l10n.netUnchanged,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  String _name(int? id, String fallback, String languageCode) {
    final match = accounts.where((account) => account.id == id);
    return match.isEmpty ? fallback : match.first.labelFor(languageCode);
  }

  Future<void> _pick(
    BuildContext context,
    ValueChanged<int> onSelected,
    int? selectedId,
  ) async {
    final selected = await showAccountBookSheet<int>(
      context: context,
      maxHeightFactor: 0.5,
      builder: (context) =>
          TransactionAccountSheet(accounts: accounts, selectedId: selectedId),
    );
    if (selected != null) {
      onSelected(selected);
    }
  }
}
