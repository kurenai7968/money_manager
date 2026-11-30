import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/categories/widgets/icon_choice/icon_choice_grid.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class CategoryFormFields extends StatelessWidget {
  final TextEditingController name;
  final bool editing;
  final CategoryKind type;
  final String? icon;
  final String? error;
  final ValueChanged<CategoryKind> onType;
  final ValueChanged<String> onIcon;

  const CategoryFormFields({
    required this.name,
    required this.editing,
    required this.type,
    required this.icon,
    required this.error,
    required this.onType,
    required this.onIcon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(context.l10n.name, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.s),
        TextField(controller: name),
        const SizedBox(height: AppSpacing.xl),
        if (!editing)
          SegmentedButton<CategoryKind>(
            segments: [
              ButtonSegment(
                value: CategoryKind.expense,
                label: Text(context.l10n.expense),
              ),
              ButtonSegment(
                value: CategoryKind.income,
                label: Text(context.l10n.income),
              ),
            ],
            selected: {type},
            onSelectionChanged: (value) => onType(value.first),
          ),
        const SizedBox(height: AppSpacing.xl),
        Text(context.l10n.icon, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.s),
        IconChoiceGrid(
          selected: icon,
          color: context.accountBookColor(income: type == CategoryKind.income),
          onSelected: onIcon,
        ),
        if (error != null) ...[
          const SizedBox(height: AppSpacing.m),
          Text(
            error!,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: Theme.of(context).colorScheme.error),
          ),
        ],
      ],
    );
  }
}
