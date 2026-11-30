import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/categories/widgets/category_list/categories_frame.dart';
import 'package:money_manager/pages/categories/widgets/category_list/category_list.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class CategoriesBody extends StatelessWidget {
  final List<CategoryModel> categories;
  final void Function(CategoryKind kind, List<int> ids) onReorder;

  const CategoriesBody({
    required this.categories,
    required this.onReorder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = CategoriesFrame.of(context).tabs;
    return TabBarView(
      controller: tabs,
      children: [
        for (final kind in CategoryKind.values)
          CategoryList(
            key: ValueKey(kind),
            categories: [
              for (final category in categories)
                if (category.type == kind) category,
            ],
            onReorder: (ids) => onReorder(kind, ids),
          ),
      ],
    );
  }
}
