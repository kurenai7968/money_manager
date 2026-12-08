import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/categories/bloc/categories_bloc.dart';

import '../support/memory_category_repository.dart';
import '../support/memory_transaction_repository.dart';

import 'package:money_manager/models/account_book_kinds/category_kind.dart';

void main() {
  late MemoryCategoryRepository repository;

  setUp(() {
    repository = MemoryCategoryRepository();
  });

  const food = CategoryModel(
    id: 1,
    name: 'Food',
    icon: 'food',
    type: CategoryKind.expense,
    sortOrder: 0,
  );

  const transit = CategoryModel(
    id: 2,
    name: 'Transit',
    icon: 'transit',
    type: CategoryKind.expense,
    sortOrder: 1,
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'loads an empty store without inserting categories',
    build: () => CategoriesBloc(repository),
    act: (bloc) => bloc.add(const CategoriesInitialized()),
    verify: (bloc) {
      expect(bloc.state.categories, isEmpty);
      expect(repository.categories, isEmpty);
    },
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'loads existing categories',
    build: () => CategoriesBloc(repository),
    setUp: () {
      repository.categories.add(food);
    },
    act: (bloc) => bloc.add(const CategoriesInitialized()),
    verify: (bloc) {
      expect(bloc.state.categories.map((category) => category.id), [1]);
    },
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'saves a category that only has language names',
    build: () => CategoriesBloc(repository),
    act: (bloc) => bloc.add(
      const CategorySavePressed(
        CategoryModel(
          id: 1,
          languageEn: 'Food',
          languageZh: '飲食',
          languageZhCn: '饮食',
          icon: 'food',
          type: CategoryKind.expense,
          sortOrder: 0,
        ),
      ),
    ),
    verify: (bloc) {
      expect(bloc.state.categories.single.name, isNull);
      expect(bloc.state.categories.single.languageZh, '飲食');
    },
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'rejects an empty name',
    build: () => CategoriesBloc(repository),
    seed: () => const CategoriesState(status: CategoriesStatus.success),
    act: (bloc) => bloc.add(
      const CategorySavePressed(
        CategoryModel(
          id: 3,
          name: ' ',
          icon: 'other',
          type: CategoryKind.expense,
          sortOrder: 0,
        ),
      ),
    ),
    expect: () => const [
      CategoriesState(
        status: CategoriesStatus.failure,
        error: CategoriesError.nameRequired,
      ),
    ],
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'keeps the last category',
    build: () => CategoriesBloc(repository),
    setUp: () {
      repository.categories.add(food);
    },
    act: (bloc) => bloc.add(const CategoryDeletePressed(1)),
    expect: () => const [
      CategoriesState(
        status: CategoriesStatus.failure,
        categories: [food],
        error: CategoriesError.lastRemaining,
      ),
    ],
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'deletes a category when another remains',
    build: () => CategoriesBloc(repository),
    setUp: () {
      repository.categories.addAll([food, transit]);
    },
    act: (bloc) => bloc.add(const CategoryDeletePressed(1)),
    verify: (bloc) {
      expect(bloc.state.categories.map((category) => category.id), [2]);
    },
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'does not deactivate the last category that has transactions',
    build: () => CategoriesBloc(
      repository,
      transactions: MemoryTransactionRepository()..usedCategories.add(1),
    ),
    setUp: () {
      repository.categories.add(food);
    },
    act: (bloc) => bloc.add(const CategoryDeletePressed(1)),
    expect: () => const [
      CategoriesState(
        status: CategoriesStatus.failure,
        categories: [food],
        error: CategoriesError.lastRemaining,
      ),
    ],
    verify: (_) {
      expect(repository.categories.single.isDelete, isFalse);
    },
  );

  blocTest<CategoriesBloc, CategoriesState>(
    'deactivates a used category when another remains',
    build: () => CategoriesBloc(
      repository,
      transactions: MemoryTransactionRepository()..usedCategories.add(1),
    ),
    setUp: () {
      repository.categories.addAll([food, transit]);
    },
    act: (bloc) => bloc.add(const CategoryDeletePressed(1)),
    verify: (bloc) {
      expect(
        bloc.state.categories
            .singleWhere((category) => category.id == 1)
            .isDelete,
        isTrue,
      );
      expect(
        bloc.state.categories
            .singleWhere((category) => category.id == 2)
            .isDelete,
        isFalse,
      );
    },
  );
}
