import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/pages/accounts/bloc/account_form_bloc.dart';
import 'package:money_manager/pages/categories/widgets/icon_choice_grid.dart';
import 'package:money_manager/themes/app_themes.dart';

class AccountFormFields extends StatelessWidget {
  final TextEditingController name;
  final String icon;
  final AccountType type;
  final AccountFormError error;
  final ValueChanged<String> onIcon;
  final ValueChanged<AccountType> onType;

  const AccountFormFields({
    required this.name,
    required this.icon,
    required this.type,
    required this.error,
    required this.onIcon,
    required this.onType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(context.l10n.name, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.s),
        TextField(controller: name, textInputAction: TextInputAction.next),
        const SizedBox(height: AppSpacing.xl),
        Text(context.l10n.icon, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.s),
        IconChoiceGrid(
          selected: icon,
          color: scheme.primary,
          onSelected: onIcon,
        ),
        const SizedBox(height: AppSpacing.xl),
        Wrap(
          spacing: AppSpacing.s,
          runSpacing: AppSpacing.s,
          children: [
            for (final value in AccountType.values)
              ChoiceChip(
                label: Text(_typeLabel(context.l10n, value)),
                selected: type == value,
                onSelected: (_) => onType(value),
              ),
          ],
        ),
        if (error != AccountFormError.none) ...[
          const SizedBox(height: AppSpacing.m),
          Text(
            _errorLabel(context.l10n, error),
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: scheme.error),
          ),
        ],
      ],
    );
  }
}

String _typeLabel(AppLocalizations l10n, AccountType type) {
  return switch (type) {
    AccountType.cash => l10n.cash,
    AccountType.bank => l10n.bank,
    AccountType.savings => l10n.savings,
    AccountType.credit => l10n.credit,
  };
}

String _errorLabel(AppLocalizations l10n, AccountFormError error) {
  return switch (error) {
    AccountFormError.none => '',
    AccountFormError.nameRequired => l10n.nameRequired,
    AccountFormError.archiveBlocked => l10n.archiveBlocked,
    AccountFormError.lastRemaining => l10n.keepOne,
  };
}
