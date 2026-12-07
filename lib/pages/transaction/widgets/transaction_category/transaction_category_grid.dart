import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_category/transaction_category_cell.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_category/transaction_category_layout.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionCategoryGrid extends StatelessWidget {
  final List<CategoryModel> categories;
  final int? selectedId;
  final ValueChanged<int> onSelected;

  @visibleForTesting
  static int debugBuildCount = 0;

  const TransactionCategoryGrid({
    required this.categories,
    required this.selectedId,
    required this.onSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    debugBuildCount++;
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s,
        AppSpacing.m,
        AppSpacing.s,
        AppSpacing.m,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: transactionCategoryColumns,
        mainAxisSpacing: transactionCategoryGap,
        crossAxisSpacing: transactionCategoryGap,
        mainAxisExtent: transactionCategoryCellHeight,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return TransactionCategoryCell(
          category: category,
          selected: category.id == selectedId,
          onSelected: onSelected,
        );
      },
    );
  }
}
