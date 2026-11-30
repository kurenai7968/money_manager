import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/account_type.dart';
import 'package:money_manager/pages/accounts/bloc/account_form_bloc.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_form_error_label.dart';
import 'package:money_manager/pages/accounts/widgets/account_form/account_type_label.dart';
import 'package:money_manager/pages/categories/widgets/icon_choice/icon_choice_grid.dart';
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
                label: Text(accountTypeLabel(context.l10n, value)),
                selected: type == value,
                onSelected: (_) => onType(value),
              ),
          ],
        ),
        if (error != AccountFormError.none) ...[
          const SizedBox(height: AppSpacing.m),
          Text(
            accountFormErrorLabel(context.l10n, error),
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: scheme.error),
          ),
        ],
      ],
    );
  }
}
