import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/transaction_model.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/repositories/transaction_repository.dart';
import 'package:money_manager/services/account_book_service.dart';

import '../support/memory_account_repository.dart';
import '../support/memory_category_repository.dart';
import '../support/memory_transaction_repository.dart';

import 'package:money_manager/models/account_book_kinds/account_type.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';

void main() {
  final today = DateTime.now();
  final day = today.dateOnly;
  final nextMonth = today.monthShifted(1);

  late MemoryTransactionRepository transactionsRepo;
  late MemoryAccountRepository accountRepo;
  late MemoryCategoryRepository categoryRepo;

  setUp(() {
    accountRepo = MemoryAccountRepository();
    categoryRepo = MemoryCategoryRepository();
    transactionsRepo = MemoryTransactionRepository()
      ..transactions.add(
        TransactionModel(
          id: 3,
          type: TransactionType.expense,
          amount: 18.0,
          date: day,
          accountId: 1,
          categoryId: 4,
        ),
      )
      ..transactions.add(
        TransactionModel(
          id: 5,
          type: TransactionType.transfer,
          amount: 5.0,
          date: day,
          fromAccountId: 1,
          toAccountId: 2,
        ),
      );
  });

  HomeBloc buildBloc({TransactionRepository? transactions}) {
    return HomeBloc(
      accountBookService: AccountBookServiceImpl(
        accounts: accountRepo,
        categories: categoryRepo,
        transactions: transactions ?? transactionsRepo,
      ),
    );
  }

  blocTest<HomeBloc, HomeState>(
    'totals the open month and ignores transfers',
    build: buildBloc,
    act: (bloc) {
      accountRepo.accounts.add(_account(1, 0));
      bloc.add(const HomeInitialized());
    },
    expect: () => [
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        HomeStatus.loading,
      ),
      isA<HomeState>()
          .having((state) => state.status, 'status', HomeStatus.success)
          .having((state) => state.expense, 'expense', 18)
          .having((state) => state.income, 'income', 0)
          .having((state) => state.balance, 'balance', -18)
          .having((state) => state.transactions, 'month', hasLength(2))
          .having(
            (state) => state.days.single.transactions,
            'day',
            hasLength(2),
          )
          .having((state) => state.days.single.net, 'net', -18),
    ],
  );

  blocTest<HomeBloc, HomeState>(
    'keeps the day when stepping between months',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(const HomeInitialized());
      await bloc.stream.firstWhere(
        (state) => state.status == HomeStatus.success,
      );
      bloc.add(const HomeMonthShifted(1));
      await bloc.stream.firstWhere((state) => state.month == nextMonth);
      bloc
        ..add(const HomeMonthShifted(-1))
        ..add(const HomeMonthShifted(-1));
    },
    expect: () {
      final nextDay = nextMonth.withDay(today.day);
      final currentMonth = today.monthStart;
      final backDay = currentMonth.withDay(nextDay.day);
      final previousMonth = today.monthShifted(-1);
      return [
        isA<HomeState>().having(
          (state) => state.status,
          'status',
          HomeStatus.loading,
        ),
        isA<HomeState>().having((state) => state.selectedDay, 'today', day),
        isA<HomeState>()
            .having((state) => state.month, 'month', nextMonth)
            .having((state) => state.selectedDay, 'day', nextDay)
            .having((state) => state.transactions, 'rows', isEmpty),
        isA<HomeState>()
            .having((state) => state.month, 'month', currentMonth)
            .having((state) => state.selectedDay, 'day', backDay),
        isA<HomeState>()
            .having((state) => state.month, 'month', previousMonth)
            .having(
              (state) => state.selectedDay,
              'day',
              previousMonth.withDay(backDay.day),
            ),
      ];
    },
  );

  blocTest<HomeBloc, HomeState>(
    'keeps the day of the month and clamps when that day is missing',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(const HomeInitialized());
      await bloc.stream.firstWhere(
        (state) => state.status == HomeStatus.success,
      );
      final year = today.month > 3 ? today.year + 1 : today.year;
      final march = DateTime(year, 3);
      if (!march.isSameMonth(today)) {
        bloc.add(HomeMonthSelected(march));
        await bloc.stream.firstWhere((state) => state.month == march);
      }
      bloc.add(HomeDaySelected(DateTime(year, 3, 15)));
      await bloc.stream.firstWhere(
        (state) => state.selectedDay == DateTime(year, 3, 15),
      );
      bloc.add(const HomeMonthShifted(-1));
      await bloc.stream.firstWhere((state) => state.month == DateTime(year, 2));
      bloc
        ..add(const HomeMonthShifted(1))
        ..add(HomeDaySelected(DateTime(year, 3, 30)))
        ..add(const HomeMonthShifted(-1))
        ..add(const HomeMonthShifted(1))
        ..add(HomeDaySelected(DateTime(year, 3, 31)))
        ..add(const HomeMonthShifted(1))
        ..add(HomeMonthSelected(DateTime(year, 8)))
        ..add(HomeMonthSelected(DateTime(year, 2)));
    },
    expect: () {
      final year = today.month > 3 ? today.year + 1 : today.year;
      final march = DateTime(year, 3);
      final february = DateTime(year, 2);
      final februaryLast = february.withDay(31);
      final sameMonth = march.isSameMonth(today);
      return [
        isA<HomeState>().having(
          (state) => state.status,
          'status',
          HomeStatus.loading,
        ),
        isA<HomeState>().having((state) => state.selectedDay, 'today', day),
        if (!sameMonth)
          isA<HomeState>()
              .having((state) => state.month, 'month', march)
              .having(
                (state) => state.selectedDay,
                'day',
                march.withDay(today.day),
              ),
        isA<HomeState>().having(
          (state) => state.selectedDay,
          'day',
          DateTime(year, 3, 15),
        ),
        isA<HomeState>()
            .having((state) => state.month, 'month', february)
            .having((state) => state.selectedDay, 'day', february.withDay(15)),
        isA<HomeState>()
            .having((state) => state.month, 'month', march)
            .having((state) => state.selectedDay, 'day', DateTime(year, 3, 15)),
        isA<HomeState>().having(
          (state) => state.selectedDay,
          'day',
          DateTime(year, 3, 30),
        ),
        isA<HomeState>()
            .having((state) => state.month, 'month', february)
            .having((state) => state.selectedDay, 'day', februaryLast),
        isA<HomeState>()
            .having((state) => state.month, 'month', march)
            .having(
              (state) => state.selectedDay,
              'day',
              march.withDay(februaryLast.day),
            ),
        isA<HomeState>().having(
          (state) => state.selectedDay,
          'day',
          DateTime(year, 3, 31),
        ),
        isA<HomeState>()
            .having((state) => state.month, 'month', DateTime(year, 4))
            .having(
              (state) => state.selectedDay,
              'day',
              DateTime(year, 4).withDay(31),
            ),
        isA<HomeState>()
            .having((state) => state.month, 'month', DateTime(year, 8))
            .having(
              (state) => state.selectedDay,
              'day',
              DateTime(year, 8).withDay(30),
            ),
        isA<HomeState>()
            .having((state) => state.month, 'month', february)
            .having((state) => state.selectedDay, 'day', februaryLast),
      ];
    },
  );

  blocTest<HomeBloc, HomeState>(
    'emits failure when the account book cannot be read',
    build: () => buildBloc(transactions: _FailingTransactions()),
    act: (bloc) => bloc.add(const HomeInitialized()),
    expect: () => [
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        HomeStatus.loading,
      ),
      isA<HomeState>()
          .having((state) => state.status, 'status', HomeStatus.failure)
          .having((state) => state.expense, 'expense', 0)
          .having((state) => state.income, 'income', 0)
          .having((state) => state.balance, 'balance', 0)
          .having((state) => state.transactions, 'rows', isEmpty),
    ],
  );

  blocTest<HomeBloc, HomeState>(
    'limits the month to one account and can return to all',
    build: buildBloc,
    act: (bloc) async {
      accountRepo.accounts.add(_account(1, 0));
      accountRepo.accounts.add(_account(2, 1, type: AccountType.bank));
      transactionsRepo.transactions.add(
        TransactionModel(
          id: 6,
          type: TransactionType.income,
          amount: 9.0,
          date: day,
          accountId: 2,
          categoryId: 7,
        ),
      );
      bloc.add(const HomeInitialized());
      await bloc.stream.firstWhere(
        (state) => state.status == HomeStatus.success,
      );
      bloc
        ..add(const HomeAccountSelected(2))
        ..add(const HomeAccountSelected(1))
        ..add(const HomeAccountSelected(null));
    },
    expect: () => [
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        HomeStatus.loading,
      ),
      isA<HomeState>()
          .having((state) => state.selectedAccountId, 'account', isNull)
          .having((state) => state.income, 'income', 9)
          .having((state) => state.expense, 'expense', 18)
          .having((state) => state.balance, 'balance', -9)
          .having((state) => state.transactions, 'rows', hasLength(3)),
      isA<HomeState>()
          .having((state) => state.selectedAccountId, 'account', 2)
          .having((state) => state.income, 'income', 9)
          .having((state) => state.expense, 'expense', 0)
          .having((state) => state.balance, 'balance', 9)
          .having((state) => state.transactions, 'rows', hasLength(2)),
      isA<HomeState>()
          .having((state) => state.selectedAccountId, 'account', 1)
          .having((state) => state.income, 'income', 0)
          .having((state) => state.expense, 'expense', 18)
          .having((state) => state.balance, 'balance', -18)
          .having((state) => state.transactions, 'rows', hasLength(2))
          .having((state) => state.days.single.net, 'net', -18),
      isA<HomeState>()
          .having((state) => state.selectedAccountId, 'account', isNull)
          .having((state) => state.transactions, 'rows', hasLength(3)),
    ],
  );

  blocTest<HomeBloc, HomeState>(
    'returns to all when the selected account is missing or inactive',
    build: buildBloc,
    act: (bloc) async {
      accountRepo.accounts.add(_account(1, 0));
      bloc.add(const HomeInitialized());
      await bloc.stream.firstWhere(
        (state) => state.status == HomeStatus.success,
      );
      bloc
        ..add(const HomeAccountSelected(99))
        ..add(const HomeAccountSelected(1));
      await bloc.stream.firstWhere((state) => state.selectedAccountId == 1);
      accountRepo.accounts[0] = accountRepo.accounts[0].copyWith(
        isActive: false,
      );
      bloc.add(const HomeInitialized());
    },
    expect: () => [
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        HomeStatus.loading,
      ),
      isA<HomeState>()
          .having((state) => state.status, 'status', HomeStatus.success)
          .having((state) => state.selectedAccountId, 'account', isNull),
      isA<HomeState>()
          .having((state) => state.selectedAccountId, 'account', 1)
          .having((state) => state.transactions, 'rows', hasLength(2)),
      isA<HomeState>().having(
        (state) => state.status,
        'status',
        HomeStatus.loading,
      ),
      isA<HomeState>()
          .having((state) => state.selectedAccountId, 'account', isNull)
          .having((state) => state.transactions, 'rows', hasLength(2))
          .having((state) => state.accounts.single.isActive, 'active', isFalse),
    ],
  );
}

AccountModel _account(
  int id,
  int sortOrder, {
  AccountType type = AccountType.cash,
}) {
  return AccountModel(
    id: id,
    name: 'Account $id',
    type: type,
    icon: 'other',
    sortOrder: sortOrder,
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
