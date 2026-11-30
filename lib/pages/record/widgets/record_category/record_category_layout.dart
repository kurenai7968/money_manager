import 'package:money_manager/themes/app_themes.dart';

const recordCategoryColumns = 4;
const recordCategoryGap = AppSpacing.s;
const recordCategoryMaxCellWidth = 72.0;
const recordCategoryCellHeight = 112.0;

double recordCategoryGridWidth(double maxWidth) {
  const horizontalPadding = AppSpacing.l * 2;
  final available = maxWidth - horizontalPadding;
  final stretched = available <= recordCategoryGap * (recordCategoryColumns - 1)
      ? 0.0
      : (available - recordCategoryGap * (recordCategoryColumns - 1)) /
            recordCategoryColumns;
  final cellWidth = stretched < recordCategoryMaxCellWidth
      ? stretched
      : recordCategoryMaxCellWidth;
  final contentWidth =
      cellWidth * recordCategoryColumns +
      recordCategoryGap * (recordCategoryColumns - 1);
  final gridWidth = contentWidth + horizontalPadding;
  return gridWidth < maxWidth ? gridWidth : maxWidth;
}
