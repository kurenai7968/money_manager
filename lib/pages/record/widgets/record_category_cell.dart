import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/themes/account_book_palette.dart';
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
              _CategoryMark(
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

class _CategoryMark extends StatelessWidget {
  final String icon;
  final Color color;
  final bool selected;

  const _CategoryMark({
    required this.icon,
    required this.color,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? color : Colors.transparent,
                width: 2,
              ),
            ),
            child: CircleAvatar(
              backgroundColor: color,
              child: Icon(
                AccountBookPalette.icon(icon),
                color: scheme.onPrimary,
                size: 20,
              ),
            ),
          ),
          if (selected)
            Positioned(
              right: 0,
              bottom: 2,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: scheme.surface,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_circle, size: 16, color: color),
              ),
            ),
        ],
      ),
    );
  }
}
