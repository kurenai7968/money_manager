import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/transaction_model.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/repositories/transaction_repository.dart';
import 'package:money_manager/services/account_book_service.dart';

import '../support/memory_account_repository.dart';
import '../support/memory_category_repository.dart';
import '../support/memory_transaction_repository.dart';

import 'package:money_manager/models/account_book_kinds/account_type.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/pages/transaction/models/amount_expression/amount_operator.dart';

void main() {
  late MemoryAccountRepository accountRepo;
  late MemoryTransactionRepository transactionRepo;
  late MemoryCategoryRepository categoryRepo;

  setUp(() {
    accountRepo = MemoryAccountRepository()
      ..accounts.add(
        const AccountModel(
          id: 1,
          name: 'Cash',
          type: AccountType.cash,
          icon: 'other',
          sortOrder: 0,
        ),
      );
    transactionRepo = MemoryTransactionRepository()
      ..transactions.add(
        TransactionModel(
          id: 2,
          type: TransactionType.expense,
          amount: 7.0,
          date: DateTime(2026, 10, 2),
          note: 'Lunch',
          accountId: 1,
          categoryId: 3,
        ),
      );
    categoryRepo = MemoryCategoryRepository()
      ..categories.addAll(const [
        CategoryModel(
          id: 3,
          name: 'Food',
          icon: 'restaurant',
          type: CategoryKind.expense,
          sortOrder: 0,
        ),
        CategoryModel(
          id: 4,
          name: 'Salary',
          icon: 'payments',
          type: CategoryKind.income,
          sortOrder: 0,
        ),
      ]);
  });

  TransactionBloc buildBloc() {
    return TransactionBloc(
      accountBook: AccountBookServiceImpl(
        accounts: accountRepo,
        categories: categoryRepo,
        transactions: transactionRepo,
      ),
      now: () => DateTime(2026, 10, 15),
    );
  }

  blocTest<TransactionBloc, TransactionState>(
    'rejects an empty amount, then saves the keypad result',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(const TransactionInitialized());
      if (bloc.state.accountId == null) {
        await bloc.stream.firstWhere((state) => state.accountId != null);
      }
      bloc.add(const TransactionSavePressed());
      bloc.add(const TransactionDigitPressed('5'));
      bloc.add(const TransactionSavePressed());
      if (!bloc.state.closePage) {
        await bloc.stream.firstWhere((state) => state.closePage);
      }
    },
    verify: (_) {
      expect(
        transactionRepo.transactions.where((item) => item.amount == 5.0),
        hasLength(1),
      );
    },
    expect: () => [
      isA<TransactionState>().having(
        (state) => state.status,
        'status',
        TransactionStatus.loading,
      ),
      isA<TransactionState>()
          .having((state) => state.accountId, 'account', 1)
          .having((state) => state.categoryId, 'category', 3),
      isA<TransactionState>().having(
        (state) => state.error,
        'error',
        TransactionError.invalid,
      ),
      isA<TransactionState>().having(
        (state) => state.expression.display,
        'display',
        '5',
      ),
      isA<TransactionState>().having(
        (state) => state.closePage,
        'close',
        isTrue,
      ),
    ],
  );

  blocTest<TransactionBloc, TransactionState>(
    'rejects a transfer that uses one account',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(
        const TransactionInitialized(initialType: TransactionType.transfer),
      );
      if (bloc.state.type != TransactionType.transfer) {
        await bloc.stream.firstWhere(
          (state) => state.type == TransactionType.transfer,
        );
      }
      bloc.add(const TransactionDigitPressed('2'));
      bloc.add(const TransactionSavePressed());
    },
    expect: () => [
      isA<TransactionState>().having(
        (state) => state.status,
        'status',
        TransactionStatus.loading,
      ),
      isA<TransactionState>().having(
        (state) => state.type,
        'type',
        TransactionType.transfer,
      ),
      isA<TransactionState>(),
      isA<TransactionState>().having(
        (state) => state.error,
        'error',
        TransactionError.needDifferentAccounts,
      ),
    ],
  );

  blocTest<TransactionBloc, TransactionState>(
    'loads an existing transaction and evaluates the expression',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(const TransactionInitialized(transactionId: 2));
      if (bloc.state.note != 'Lunch') {
        await bloc.stream.firstWhere((state) => state.note == 'Lunch');
      }
      bloc.add(const TransactionClearPressed());
      bloc.add(const TransactionDigitPressed('1'));
      bloc.add(const TransactionOperatorPressed(AmountOperator.add));
      bloc.add(const TransactionDigitPressed('2'));
      bloc.add(const TransactionEqualsPressed());
    },
    expect: () => [
      isA<TransactionState>().having(
        (state) => state.status,
        'status',
        TransactionStatus.loading,
      ),
      isA<TransactionState>()
          .having((state) => state.note, 'note', 'Lunch')
          .having((state) => state.expression.display, 'amount', '7'),
      isA<TransactionState>(),
      isA<TransactionState>(),
      isA<TransactionState>(),
      isA<TransactionState>(),
      isA<TransactionState>().having(
        (state) => state.expression.resultMinor,
        'result',
        300,
      ),
    ],
  );

  blocTest<TransactionBloc, TransactionState>(
    'emits failure when transactions cannot be read',
    build: () => TransactionBloc(
      accountBook: AccountBookServiceImpl(
        accounts: accountRepo,
        categories: categoryRepo,
        transactions: _FailingTransactions(),
      ),
    ),
    act: (bloc) => bloc.add(const TransactionInitialized()),
    expect: () => [
      isA<TransactionState>().having(
        (state) => state.status,
        'status',
        TransactionStatus.loading,
      ),
      isA<TransactionState>().having(
        (state) => state.status,
        'status',
        TransactionStatus.failure,
      ),
    ],
  );
}

class _FailingTransactions implements TransactionRepository {
  @override
  Future<int> countForCategory(int categoryId) async => 0;

  @override
  Future<void> delete(int id) async {}

  @override
  Future<List<TransactionModel>> getAll() async {
    throw StateError('unavailable');
  }

  @override
  Future<int> save(TransactionModel transaction) async => 0;
}
