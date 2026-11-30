import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/categories/widgets/category_list/categories_frame.dart';
import 'package:money_manager/routes/app_routes.dart';
import 'package:money_manager/widgets/base_app_bar.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class CategoriesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CategoriesAppBar({super.key});

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    final frame = CategoriesFrame.of(context);
    return BaseAppBar(
      title: Text(context.l10n.categories),
      actions: [
        TextButton(
          onPressed: () => context.push(
            AppRoutes.categoryNew.path,
            extra: CategoryKind.values[frame.tabs.index],
          ),
          child: Text(context.l10n.add),
        ),
      ],
      bottom: TabBar(
        controller: frame.tabs,
        tabs: [
          for (final kind in CategoryKind.values)
            Tab(
              text: kind == CategoryKind.expense
                  ? context.l10n.expense
                  : context.l10n.income,
            ),
        ],
      ),
    );
  }
}
