import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/repositories/category_repository.dart';
import 'package:money_manager/core/errors/last_item_exception.dart';

class MemoryCategoryRepository implements CategoryRepository {
  final List<CategoryModel> categories = [];
  var _nextId = 1;

  @override
  Future<void> delete(int id) async {
    final index = categories.indexWhere((category) => category.id == id);
    if (index == -1) {
      return;
    }
    final active = categories.where((category) => !category.isDelete).length;
    final target = categories[index];
    if (categories.length <= 1 || (!target.isDelete && active <= 1)) {
      throw const LastItemException();
    }
    categories.removeAt(index);
  }

  @override
  Future<List<CategoryModel>> getAll() async {
    final copy = [...categories];
    copy.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return copy;
  }

  @override
  Future<void> reorder(List<int> ids) async {
    for (var index = 0; index < ids.length; index++) {
      final categoryIndex = categories.indexWhere(
        (category) => category.id == ids[index],
      );
      categories[categoryIndex] = categories[categoryIndex].copyWith(
        sortOrder: index,
      );
    }
  }

  @override
  Future<int> save(CategoryModel category) async {
    final currentId = category.id;
    if (currentId != null && category.isDelete) {
      final index = categories.indexWhere((item) => item.id == currentId);
      if (index != -1 && !categories[index].isDelete) {
        final active = categories.where((item) => !item.isDelete).length;
        if (active <= 1) {
          throw const LastItemException();
        }
      }
    }
    final id = category.id ?? _nextId++;
    if (id >= _nextId) {
      _nextId = id + 1;
    }
    final saved = category.copyWith(id: id);
    categories.removeWhere((item) => item.id == id);
    categories.add(saved);
    return id;
  }
}
