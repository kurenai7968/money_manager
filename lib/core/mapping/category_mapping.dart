import 'package:money_manager/entities/category_entity.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

extension CategoryEntityMapping on CategoryEntity {
  CategoryModel toModel() {
    return CategoryModel(
      id: id,
      name: name,
      languageEn: languageEn,
      languageZh: languageZh,
      languageZhCn: languageZhCn,
      icon: icon,
      type: CategoryKind.values.byName(type),
      sortOrder: sortOrder,
      isDelete: isDelete,
    );
  }
}

extension CategoryModelMapping on CategoryModel {
  CategoryEntity toEntity() {
    return CategoryEntity(
      id: id,
      name: name,
      languageEn: languageEn,
      languageZh: languageZh,
      languageZhCn: languageZhCn,
      icon: icon,
      type: type.name,
      sortOrder: sortOrder,
      isDelete: isDelete,
    );
  }
}
