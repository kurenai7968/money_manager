import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/record/widgets/record_category/record_category_mark.dart';
import 'package:money_manager/themes/app_themes.dart';

class RecordCategoryCell extends StatelessWidget {
  final CategoryModel category;
  final bool selected;
  final ValueChanged<int> onSelected;

  const RecordCategoryCell({
    required this.category,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final label = category.labelFor(context.categoryLanguageCode);
    final color = context.accountBookColor(
      income: category.type == CategoryKind.income,
    );
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: selected ? color.withValues(alpha: 0.14) : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.m),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.m),
          onTap: () {
            final id = category.id;
            if (id != null) {
              onSelected(id);
            }
            Scrollable.ensureVisible(context);
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RecordCategoryMark(
                icon: category.icon,
                color: color,
                selected: selected,
              ),
              const SizedBox(height: AppSpacing.xs),
              Flexible(
                child: Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: selected ? color : scheme.onSurface,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
