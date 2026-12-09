import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/categories/bloc/categories_bloc.dart';
import 'package:money_manager/pages/categories/widgets/category_list/categories_frame.dart';
import 'package:money_manager/pages/categories/widgets/category_list/category_list.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class CategoriesBody extends StatelessWidget {
  const CategoriesBody({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = CategoriesFrame.of(context).tabs;
    return BlocBuilder<CategoriesBloc, CategoriesState>(
      buildWhen: (previous, current) =>
          previous.categories != current.categories,
      builder: (context, state) {
        final categories = state.active;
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
                onReorder: (ids) => context.read<CategoriesBloc>().add(
                  CategoriesReorderPressed(ids),
                ),
              ),
          ],
        );
      },
    );
  }
}
