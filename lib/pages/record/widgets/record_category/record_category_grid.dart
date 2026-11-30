import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/record/widgets/record_category/record_category_cell.dart';
import 'package:money_manager/pages/record/widgets/record_category/record_category_layout.dart';
import 'package:money_manager/themes/app_themes.dart';

class RecordCategoryGrid extends StatelessWidget {
  final List<CategoryModel> categories;
  final int? selectedId;
  final ValueChanged<int> onSelected;

  @visibleForTesting
  static int debugBuildCount = 0;

  const RecordCategoryGrid({
    required this.categories,
    required this.selectedId,
    required this.onSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    debugBuildCount++;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Align(
          alignment: AlignmentDirectional.topCenter,
          child: SizedBox(
            width: recordCategoryGridWidth(constraints.maxWidth),
            height: constraints.maxHeight,
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.l,
                AppSpacing.m,
                AppSpacing.l,
                AppSpacing.m,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: recordCategoryColumns,
                mainAxisSpacing: recordCategoryGap,
                crossAxisSpacing: recordCategoryGap,
                mainAxisExtent: recordCategoryCellHeight,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return RecordCategoryCell(
                  category: category,
                  selected: category.id == selectedId,
                  onSelected: onSelected,
                );
              },
            ),
          ),
        );
      },
    );
  }
}
