import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/routes/app_routes.dart';
import 'package:money_manager/themes/account_book_palette.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class CategoryRow extends StatelessWidget {
  final CategoryModel category;
  final int index;

  const CategoryRow({required this.category, required this.index, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        final id = category.id;
        if (id != null) {
          context.push(AppRoutes.editCategory(id));
        }
      },
      leading: CircleAvatar(
        backgroundColor: context.accountBookColor(
          income: category.type == CategoryKind.income,
        ),
        child: Icon(
          AccountBookPalette.icon(category.icon),
          color: Theme.of(context).colorScheme.onPrimary,
        ),
      ),
      title: Text(category.labelFor(context.categoryLanguageCode)),
      trailing: ReorderableDragStartListener(
        index: index,
        child: Icon(
          Icons.drag_handle,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
