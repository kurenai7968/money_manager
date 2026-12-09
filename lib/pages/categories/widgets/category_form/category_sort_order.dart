import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/models/category_model.dart';

int nextCategorySortOrder(List<CategoryModel> categories, CategoryKind type) {
  final orders = [
    for (final category in categories)
      if (category.type == type) category.sortOrder,
  ];
  if (orders.isEmpty) {
    return 0;
  }
  return orders.reduce((left, right) => left > right ? left : right) + 1;
}
