import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionAccountSheet extends StatelessWidget {
  final List<AccountModel> accounts;
  final int? selectedId;

  const TransactionAccountSheet({
    required this.accounts,
    this.selectedId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: Text(
              context.l10n.chooseAccount,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (final account in accounts)
            ListTile(
              title: Text(account.labelFor(context.categoryLanguageCode)),
              trailing: account.id == selectedId
                  ? Icon(
                      Icons.check,
                      color: Theme.of(context).colorScheme.primary,
                    )
                  : null,
              onTap: () {
                final id = account.id;
                if (id != null) {
                  Navigator.pop(context, id);
                }
              },
            ),
        ],
      ),
    );
  }
}
