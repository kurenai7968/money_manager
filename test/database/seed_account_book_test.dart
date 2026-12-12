import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/database/sqlite/app_database.dart';
import 'package:money_manager/database/sqlite/seed_account_book.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_defaults.dart';
import 'package:money_manager/repositories/account_repository.dart';
import 'package:money_manager/repositories/category_repository.dart';

import '../support/test_stores.dart';

import 'package:money_manager/models/account_book_kinds/account_type.dart';

void main() {
  test('seeds defaults once', () async {
    await openTestDatabase();
    final database = AppDatabase.instance;
    final accounts = AccountRepositoryImpl(database: database);
    final categories = CategoryRepositoryImpl(database: database);

    await seedAccountBook(database: database);
    expect((await accounts.getAll()).single.languageEn, 'Cash');
    expect(await categories.getAll(), hasLength(defaultCategories().length));

    await seedAccountBook(database: database);
    expect(await accounts.getAll(), hasLength(1));
    expect(await categories.getAll(), hasLength(defaultCategories().length));
  });

  test('seeds only the empty table', () async {
    await openTestDatabase();
    final database = AppDatabase.instance;
    final accounts = AccountRepositoryImpl(database: database);
    await accounts.save(
      const AccountModel(
        name: 'Bank',
        type: AccountType.bank,
        icon: 'other',
        sortOrder: 1,
      ),
    );

    await seedAccountBook(database: database);

    final loaded = await accounts.getAll();
    expect(loaded.single.name, 'Bank');
    expect(
      await CategoryRepositoryImpl(database: database).getAll(),
      hasLength(defaultCategories().length),
    );
  });
}
