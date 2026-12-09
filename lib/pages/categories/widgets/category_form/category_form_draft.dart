import 'package:material_ui/material_ui.dart';
import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/categories/bloc/categories_bloc.dart';
import 'package:money_manager/pages/categories/widgets/category_form/category_sort_order.dart';

class CategoryFormDraft {
  final int? categoryId;
  final name = TextEditingController();
  String? icon;
  CategoryKind type;
  var sortOrder = 0;
  var isDelete = false;
  var ready = false;
  var waiting = false;
  String? error;

  CategoryFormDraft({
    required this.categoryId,
    required CategoryKind initialKind,
  }) : type = initialKind;

  void dispose() {
    name.dispose();
  }

  void apply(
    CategoriesState state,
    String Function(CategoryModel category) labelFor,
  ) {
    if (ready) {
      return;
    }
    if (state.status != CategoriesStatus.success &&
        state.status != CategoriesStatus.failure) {
      return;
    }
    ready = true;
    final existing = state.categories.where(
      (category) => category.id == categoryId,
    );
    if (existing.isNotEmpty) {
      final category = existing.first;
      name.text = labelFor(category);
      icon = category.icon;
      type = category.type;
      sortOrder = category.sortOrder;
      isDelete = category.isDelete;
      return;
    }
    sortOrder = nextCategorySortOrder(state.categories, type);
  }

  void selectType(List<CategoryModel> categories, CategoryKind next) {
    type = next;
    sortOrder = nextCategorySortOrder(categories, next);
  }

  void selectIcon(String next) {
    icon = next;
  }

  CategoryModel? modelToSave(AppLocalizations l10n) {
    final text = name.text.trim();
    if (text.isEmpty) {
      error = l10n.nameRequired;
      return null;
    }
    final chosen = icon;
    if (chosen == null) {
      error = l10n.iconRequired;
      return null;
    }
    return CategoryModel(
      id: categoryId,
      name: text,
      icon: chosen,
      type: type,
      sortOrder: sortOrder,
      isDelete: isDelete,
    );
  }
}
