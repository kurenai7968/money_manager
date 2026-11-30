import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/database/sqlite/app_database.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/repositories/category_repository.dart';

import '../support/test_stores.dart';

import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/core/errors/last_item_exception.dart';

void main() {
  test('saves language names without a default name', () async {
    await openTestDatabase();
    final repository = CategoryRepositoryImpl(database: AppDatabase.instance);
    const food = CategoryModel(
      id: 1,
      languageEn: 'Food',
      languageZh: '飲食',
      languageZhCn: '饮食',
      icon: 'food',
      type: CategoryKind.expense,
      sortOrder: 0,
    );

    await repository.save(food);
    final loaded = await repository.getAll();

    expect(loaded.single, food);
  });

  test('saving a name clears the default language fields', () async {
    await openTestDatabase();
    final repository = CategoryRepositoryImpl(database: AppDatabase.instance);
    const food = CategoryModel(
      id: 1,
      languageEn: 'Food',
      languageZh: '飲食',
      languageZhCn: '饮食',
      icon: 'food',
      type: CategoryKind.expense,
      sortOrder: 0,
    );
    const renamed = CategoryModel(
      id: 1,
      name: 'Groceries',
      icon: 'shopping',
      type: CategoryKind.expense,
      sortOrder: 0,
    );

    await repository.save(food);
    await repository.save(renamed);
    final loaded = await repository.getAll();

    expect(loaded.single, renamed);
    expect(loaded.single.labelFor('zh'), 'Groceries');
    expect(loaded.single.labelFor('zh_CN'), 'Groceries');
  });

  const transit = CategoryModel(
    id: 2,
    name: 'Transit',
    icon: 'transit',
    type: CategoryKind.expense,
    sortOrder: 1,
  );

  test('does not delete the last category', () async {
    await openTestDatabase();
    final repository = CategoryRepositoryImpl(database: AppDatabase.instance);
    const food = CategoryModel(
      id: 1,
      name: 'Food',
      icon: 'food',
      type: CategoryKind.expense,
      sortOrder: 0,
    );
    await repository.save(food);

    await expectLater(repository.delete(1), throwsA(isA<LastItemException>()));
    await expectLater(
      repository.save(food.copyWith(isActive: false)),
      throwsA(isA<LastItemException>()),
    );

    expect((await repository.getAll()).single.isActive, isTrue);
  });

  test('deletes a category when another remains', () async {
    await openTestDatabase();
    final repository = CategoryRepositoryImpl(database: AppDatabase.instance);
    await repository.save(
      const CategoryModel(
        id: 1,
        name: 'Food',
        icon: 'food',
        type: CategoryKind.expense,
        sortOrder: 0,
      ),
    );
    await repository.save(transit);

    await repository.delete(1);

    expect((await repository.getAll()).single.id, 2);
  });

  test('deactivates a category when another remains', () async {
    await openTestDatabase();
    final repository = CategoryRepositoryImpl(database: AppDatabase.instance);
    const food = CategoryModel(
      id: 1,
      name: 'Food',
      icon: 'food',
      type: CategoryKind.expense,
      sortOrder: 0,
    );
    await repository.save(food);
    await repository.save(transit);

    await repository.save(food.copyWith(isActive: false));

    final loaded = await repository.getAll();
    expect(
      loaded.singleWhere((category) => category.id == 1).isActive,
      isFalse,
    );
    expect(loaded.singleWhere((category) => category.id == 2).isActive, isTrue);
  });
}
