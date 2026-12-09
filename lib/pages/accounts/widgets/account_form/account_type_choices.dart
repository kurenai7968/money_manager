import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/account_type.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_type_label.dart';
import 'package:money_manager/themes/app_themes.dart';

class AccountTypeChoices extends StatelessWidget {
  final AccountType type;
  final ValueChanged<AccountType> onType;

  const AccountTypeChoices({
    required this.type,
    required this.onType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.s,
      children: [
        for (final value in AccountType.values)
          ChoiceChip(
            label: Text(accountTypeLabel(context.l10n, value)),
            selected: type == value,
            onSelected: (_) => onType(value),
          ),
      ],
    );
  }
}
