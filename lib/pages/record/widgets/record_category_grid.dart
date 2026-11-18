import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/record/widgets/record_category_cell.dart';
import 'package:money_manager/themes/app_themes.dart';

const _columns = 4;
const _gap = AppSpacing.s;
const _maxCellWidth = 72.0;
const _cellHeight = 112.0;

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
            width: _gridWidth(constraints.maxWidth),
            height: constraints.maxHeight,
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.l,
                AppSpacing.m,
                AppSpacing.l,
                AppSpacing.m,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _columns,
                mainAxisSpacing: _gap,
                crossAxisSpacing: _gap,
                mainAxisExtent: _cellHeight,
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

double _gridWidth(double maxWidth) {
  const horizontalPadding = AppSpacing.l * 2;
  final available = maxWidth - horizontalPadding;
  final stretched = available <= _gap * (_columns - 1)
      ? 0.0
      : (available - _gap * (_columns - 1)) / _columns;
  final cellWidth = stretched < _maxCellWidth ? stretched : _maxCellWidth;
  final contentWidth = cellWidth * _columns + _gap * (_columns - 1);
  final gridWidth = contentWidth + horizontalPadding;
  return gridWidth < maxWidth ? gridWidth : maxWidth;
}
