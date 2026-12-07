import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_category/transaction_category_mark.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionCategoryCell extends StatelessWidget {
  final CategoryModel category;
  final bool selected;
  final ValueChanged<int> onSelected;

  const TransactionCategoryCell({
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
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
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
            TransactionCategoryMark(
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
    );
  }
}
