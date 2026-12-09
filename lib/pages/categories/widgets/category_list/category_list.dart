import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/categories/widgets/category_list/category_row.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_reorder.dart';

class CategoryList extends StatefulWidget {
  final List<CategoryModel> categories;
  final ValueChanged<List<int>> onReorder;

  const CategoryList({
    required this.categories,
    required this.onReorder,
    super.key,
  });

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  late List<CategoryModel> _categories = widget.categories;

  @override
  void didUpdateWidget(CategoryList oldWidget) {
    super.didUpdateWidget(oldWidget);
    _categories = syncReorder(
      _categories,
      widget.categories,
      (category) => category.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      buildDefaultDragHandles: false,
      proxyDecorator: accountBookReorderProxy,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
      itemCount: _categories.length,
      onReorderItem: _reorder,
      itemBuilder: (context, index) {
        final category = _categories[index];
        return CategoryRow(
          key: ValueKey(category.id),
          category: category,
          index: index,
        );
      },
    );
  }

  void _reorder(int oldIndex, int newIndex) {
    if (oldIndex < 0 ||
        oldIndex >= _categories.length ||
        oldIndex == newIndex) {
      return;
    }
    final updated = [..._categories];
    final moved = updated.removeAt(oldIndex);
    var target = newIndex;
    if (target < 0) {
      target = 0;
    } else if (target > updated.length) {
      target = updated.length;
    }
    updated.insert(target, moved);
    setState(() => _categories = updated);
    widget.onReorder([
      for (final category in updated)
        if (category.id != null) category.id!,
    ]);
  }
}
