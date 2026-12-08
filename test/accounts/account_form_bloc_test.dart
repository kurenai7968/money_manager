import 'dart:ui';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/pages/accounts/bloc/account_form_bloc.dart';
import 'package:money_manager/services/account_book_service.dart';

import '../support/memory_account_repository.dart';
import '../support/memory_category_repository.dart';
import '../support/memory_transaction_repository.dart';

import 'package:money_manager/models/account_book_kinds/account_type.dart';

void main() {
  late MemoryAccountRepository accountRepo;
  late MemoryTransactionRepository transactionRepo;

  setUp(() {
    accountRepo = MemoryAccountRepository()
      ..accounts.add(
        const AccountModel(
          id: 1,
          name: 'Cash',
          type: AccountType.cash,
          icon: 'other',
          sortOrder: 4,
        ),
      );
    transactionRepo = MemoryTransactionRepository();
  });

  AccountFormBloc buildBloc() {
    return AccountFormBloc(
      accounts: accountRepo,
      accountBook: AccountBookServiceImpl(
        accounts: accountRepo,
        categories: MemoryCategoryRepository(),
        transactions: transactionRepo,
      ),
    );
  }

  blocTest<AccountFormBloc, AccountFormState>(
    'rejects a blank name',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(
        const AccountFormInitialized(languageCode: 'en', locale: Locale('en')),
      );
      if (!bloc.state.prepared) {
        await bloc.stream.firstWhere((state) => state.prepared);
      }
      bloc.add(const AccountFormSavePressed(name: '  ', languageCode: 'en'));
    },
    expect: () => [
      isA<AccountFormState>().having(
        (state) => state.status,
        'status',
        AccountFormStatus.loading,
      ),
      isA<AccountFormState>()
          .having((state) => state.prepared, 'prepared', isTrue)
          .having((state) => state.sortOrder, 'sort', 5),
      isA<AccountFormState>().having(
        (state) => state.error,
        'error',
        AccountFormError.nameRequired,
      ),
    ],
    verify: (_) {
      expect(accountRepo.accounts, hasLength(1));
      expect(transactionRepo.transactions, isEmpty);
    },
  );

  blocTest<AccountFormBloc, AccountFormState>(
    'saves a new account from the form fields',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(
        const AccountFormInitialized(languageCode: 'en', locale: Locale('en')),
      );
      if (!bloc.state.prepared) {
        await bloc.stream.firstWhere((state) => state.prepared);
      }
      bloc.add(
        const AccountFormSavePressed(name: 'Wallet', languageCode: 'en'),
      );
      if (!bloc.state.saved) {
        await bloc.stream.firstWhere((state) => state.saved);
      }
    },
    verify: (bloc) {
      final saved = accountRepo.accounts.singleWhere(
        (account) => account.name == 'Wallet',
      );
      expect(saved.type, AccountType.cash);
      expect(saved.icon, 'other');
      expect(saved.isDelete, isFalse);
      expect(transactionRepo.transactions, isEmpty);
      expect(bloc.state.saved, isTrue);
    },
    expect: () => [
      isA<AccountFormState>().having(
        (state) => state.status,
        'status',
        AccountFormStatus.loading,
      ),
      isA<AccountFormState>().having(
        (state) => state.prepared,
        'prepared',
        isTrue,
      ),
      isA<AccountFormState>().having((state) => state.saved, 'saved', isTrue),
    ],
  );

  blocTest<AccountFormBloc, AccountFormState>(
    'blocks archive when the balance is not zero',
    build: buildBloc,
    act: (bloc) async {
      accountRepo.balanceById[1] = -100.0;
      bloc.add(
        const AccountFormInitialized(
          accountId: 1,
          languageCode: 'en',
          locale: Locale('en'),
        ),
      );
      if (!bloc.state.prepared) {
        await bloc.stream.firstWhere((state) => state.prepared);
      }
      bloc.add(const AccountFormArchivePressed());
      if (bloc.state.error != AccountFormError.archiveBlocked) {
        await bloc.stream.firstWhere(
          (state) => state.error == AccountFormError.archiveBlocked,
        );
      }
    },
    expect: () => [
      isA<AccountFormState>().having(
        (state) => state.status,
        'status',
        AccountFormStatus.loading,
      ),
      isA<AccountFormState>().having(
        (state) => state.editing,
        'editing',
        isTrue,
      ),
      isA<AccountFormState>().having(
        (state) => state.error,
        'error',
        AccountFormError.archiveBlocked,
      ),
    ],
  );

  blocTest<AccountFormBloc, AccountFormState>(
    'keeps the last account',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(
        const AccountFormInitialized(
          accountId: 1,
          languageCode: 'en',
          locale: Locale('en'),
        ),
      );
      if (!bloc.state.prepared) {
        await bloc.stream.firstWhere((state) => state.prepared);
      }
      bloc.add(const AccountFormArchivePressed());
      if (bloc.state.error != AccountFormError.lastRemaining) {
        await bloc.stream.firstWhere(
          (state) => state.error == AccountFormError.lastRemaining,
        );
      }
    },
    expect: () => [
      isA<AccountFormState>().having(
        (state) => state.status,
        'status',
        AccountFormStatus.loading,
      ),
      isA<AccountFormState>()
          .having((state) => state.editing, 'editing', isTrue)
          .having((state) => state.canDelete, 'delete', isFalse),
      isA<AccountFormState>().having(
        (state) => state.error,
        'error',
        AccountFormError.lastRemaining,
      ),
    ],
    verify: (_) {
      expect(accountRepo.accounts.single.isDelete, isFalse);
    },
  );

  blocTest<AccountFormBloc, AccountFormState>(
    'archives an account when another remains',
    build: buildBloc,
    act: (bloc) async {
      accountRepo.accounts.add(
        const AccountModel(
          id: 2,
          name: 'Bank',
          type: AccountType.bank,
          icon: 'other',
          sortOrder: 1,
        ),
      );
      bloc.add(
        const AccountFormInitialized(
          accountId: 1,
          languageCode: 'en',
          locale: Locale('en'),
        ),
      );
      if (!bloc.state.prepared) {
        await bloc.stream.firstWhere((state) => state.prepared);
      }
      bloc.add(const AccountFormArchivePressed());
      if (!bloc.state.saved) {
        await bloc.stream.firstWhere((state) => state.saved);
      }
    },
    verify: (bloc) {
      expect(bloc.state.canDelete, isTrue);
      expect(
        accountRepo.accounts.singleWhere((account) => account.id == 1).isDelete,
        isTrue,
      );
      expect(
        accountRepo.accounts.singleWhere((account) => account.id == 2).isDelete,
        isFalse,
      );
    },
  );

  blocTest<AccountFormBloc, AccountFormState>(
    'emits failure when the account cannot be saved',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(
        const AccountFormInitialized(languageCode: 'en', locale: Locale('en')),
      );
      if (!bloc.state.prepared) {
        await bloc.stream.firstWhere((state) => state.prepared);
      }
      accountRepo.saveError = StateError('unavailable');
      bloc.add(
        const AccountFormSavePressed(name: 'Wallet', languageCode: 'en'),
      );
    },
    expect: () => [
      isA<AccountFormState>().having(
        (state) => state.status,
        'status',
        AccountFormStatus.loading,
      ),
      isA<AccountFormState>().having(
        (state) => state.prepared,
        'prepared',
        isTrue,
      ),
      isA<AccountFormState>().having(
        (state) => state.status,
        'status',
        AccountFormStatus.failure,
      ),
    ],
  );
}
