import 'package:money_manager/database/sqlite/sql_executor.dart';
import 'package:money_manager/database/sqlite/tables/account_table.dart';
import 'package:money_manager/database/sqlite/tables/category_table.dart';
import 'package:money_manager/entities/account_entity.dart';
import 'package:money_manager/entities/category_entity.dart';
import 'package:money_manager/models/account_defaults.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_defaults.dart';
import 'package:money_manager/models/category_model.dart';

Future<void> seedAccountBook({required SqlExecutor database}) async {
  if (await _isEmpty(database, AccountTable.tableName)) {
    await database.insert(
      AccountTable.tableName,
      _accountRow(defaultAccount()),
    );
  }
  if (await _isEmpty(database, CategoryTable.tableName)) {
    for (final category in defaultCategories()) {
      await database.insert(CategoryTable.tableName, _categoryRow(category));
    }
  }
}

Future<bool> _isEmpty(SqlExecutor database, String table) async {
  final count = await database.count('SELECT COUNT(*) FROM $table');
  return count == 0;
}

Map<String, dynamic> _accountRow(AccountModel account) {
  return AccountEntity(
    name: account.name,
    languageEn: account.languageEn,
    languageZh: account.languageZh,
    languageZhCn: account.languageZhCn,
    type: account.type.name,
    icon: account.icon,
    sortOrder: account.sortOrder,
    isDelete: account.isDelete,
  ).toJson();
}

Map<String, dynamic> _categoryRow(CategoryModel category) {
  return CategoryEntity(
    name: category.name,
    languageEn: category.languageEn,
    languageZh: category.languageZh,
    languageZhCn: category.languageZhCn,
    icon: category.icon,
    type: category.type.name,
    sortOrder: category.sortOrder,
    isDelete: category.isDelete,
  ).toJson();
}
