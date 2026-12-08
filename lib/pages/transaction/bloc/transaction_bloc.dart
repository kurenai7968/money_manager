import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_manager/models/account_book_model.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/models/transaction_model.dart';
import 'package:money_manager/pages/transaction/models/amount_expression/amount_expression.dart';
import 'package:money_manager/pages/transaction/models/amount_expression/amount_operator.dart';
import 'package:money_manager/services/account_book_service.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';

part 'transaction_event.dart';
part 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final AccountBookService _accountBook;
  int? _transactionId;
  TransactionType? _initialType;
  int? _initialAccountId;
  var _opened = false;
  var _existingReady = false;
  List<AccountModel> _accountRows = const [];
  List<TransactionModel> _transactionRows = const [];
  List<CategoryModel> _categoryRows = const [];

  TransactionBloc({required this._accountBook, DateTime Function()? now})
    : super(TransactionState(date: (now ?? DateTime.now)())) {
    on<TransactionInitialized>(_onInitialized);
    on<TransactionTypeSelected>(_onTypeSelected);
    on<TransactionDateSelected>(_onDateSelected);
    on<TransactionNoteChanged>(_onNoteChanged);
    on<TransactionAccountSelected>(_onAccountSelected);
    on<TransactionCategorySelected>(_onCategorySelected);
    on<TransactionTransferFromSelected>(_onFromSelected);
    on<TransactionTransferToSelected>(_onToSelected);
    on<TransactionDigitPressed>(_onDigit);
    on<TransactionDoubleZeroPressed>(_onDoubleZero);
    on<TransactionDecimalPressed>(_onDecimal);
    on<TransactionBackspacePressed>(_onBackspace);
    on<TransactionClearPressed>(_onClear);
    on<TransactionOperatorPressed>(_onOperator);
    on<TransactionEqualsPressed>(_onEquals);
    on<TransactionSavePressed>(_onSave);
    on<TransactionDeletePressed>(_onDelete);
  }

  Future<void> _onInitialized(
    TransactionInitialized event,
    Emitter<TransactionState> emit,
  ) async {
    _transactionId = event.transactionId;
    _initialType = event.initialType;
    _initialAccountId = event.initialAccountId;
    emit(
      state.copyWith(
        status: TransactionStatus.loading,
        transactionId: event.transactionId,
      ),
    );
    try {
      final loaded = await _accountBook.loadAccounts();
      _accountRows = [for (final book in loaded) book.account];
      _transactionRows = transactionsOnce(loaded);
      _categoryRows = await _accountBook.loadCategories();
    } catch (_) {
      _accountRows = const [];
      _transactionRows = const [];
      _categoryRows = const [];
      emit(
        state.copyWith(
          status: TransactionStatus.failure,
          transactionId: event.transactionId,
        ),
      );
      return;
    }
    emit(
      _refresh(
        state.copyWith(
          status: TransactionStatus.success,
          transactionId: event.transactionId,
        ),
      ),
    );
  }

  void _onTypeSelected(
    TransactionTypeSelected event,
    Emitter<TransactionState> emit,
  ) {
    final next = event.type;
    var categoryId = state.categoryId;
    var clearCategory = false;
    if (next == TransactionType.transfer) {
      categoryId = null;
      clearCategory = true;
    } else {
      final selected = _category(categoryId);
      if (selected != null && selected.type.name != next.name) {
        categoryId = null;
        clearCategory = true;
      }
    }
    emit(
      _refresh(
        state.copyWith(
          type: next,
          categoryId: categoryId,
          clearCategoryId: clearCategory,
          error: TransactionError.none,
          status: TransactionStatus.success,
        ),
      ),
    );
  }

  void _onDateSelected(
    TransactionDateSelected event,
    Emitter<TransactionState> emit,
  ) {
    _accept(emit, state.copyWith(date: event.date));
  }

  void _onNoteChanged(
    TransactionNoteChanged event,
    Emitter<TransactionState> emit,
  ) {
    _accept(emit, state.copyWith(note: event.note));
  }

  void _onAccountSelected(
    TransactionAccountSelected event,
    Emitter<TransactionState> emit,
  ) {
    _accept(emit, state.copyWith(accountId: event.accountId));
  }

  void _onCategorySelected(
    TransactionCategorySelected event,
    Emitter<TransactionState> emit,
  ) {
    _accept(emit, state.copyWith(categoryId: event.categoryId));
  }

  void _onFromSelected(
    TransactionTransferFromSelected event,
    Emitter<TransactionState> emit,
  ) {
    _accept(emit, state.copyWith(fromId: event.accountId));
  }

  void _onToSelected(
    TransactionTransferToSelected event,
    Emitter<TransactionState> emit,
  ) {
    _accept(emit, state.copyWith(toId: event.accountId));
  }

  void _onDigit(TransactionDigitPressed event, Emitter<TransactionState> emit) {
    _edit(emit, state.expression.appendDigit(event.digit));
  }

  void _onDoubleZero(
    TransactionDoubleZeroPressed event,
    Emitter<TransactionState> emit,
  ) {
    _edit(emit, state.expression.appendDoubleZero());
  }

  void _onDecimal(
    TransactionDecimalPressed event,
    Emitter<TransactionState> emit,
  ) {
    _edit(emit, state.expression.appendDecimal());
  }

  void _onBackspace(
    TransactionBackspacePressed event,
    Emitter<TransactionState> emit,
  ) {
    _edit(emit, state.expression.backspace());
  }

  void _onClear(TransactionClearPressed event, Emitter<TransactionState> emit) {
    _edit(emit, state.expression.clear());
  }

  void _onOperator(
    TransactionOperatorPressed event,
    Emitter<TransactionState> emit,
  ) {
    _edit(emit, state.expression.applyOperator(event.operator));
  }

  void _onEquals(
    TransactionEqualsPressed event,
    Emitter<TransactionState> emit,
  ) {
    final next = state.expression.evaluate();
    if (next == null) {
      _fail(emit, TransactionError.invalid);
      return;
    }
    _edit(emit, next);
  }

  void _edit(Emitter<TransactionState> emit, AmountExpression next) {
    _accept(emit, state.copyWith(expression: next));
  }

  void _accept(Emitter<TransactionState> emit, TransactionState next) {
    emit(
      next.copyWith(
        error: TransactionError.none,
        status: TransactionStatus.success,
      ),
    );
  }

  void _fail(Emitter<TransactionState> emit, TransactionError error) {
    emit(
      state.copyWith(
        status: TransactionStatus.failure,
        error: error,
        failureCount: state.failureCount + 1,
      ),
    );
  }

  Future<void> _onSave(
    TransactionSavePressed event,
    Emitter<TransactionState> emit,
  ) async {
    final accounts = state.accounts;
    final error = _validationError(state.result, accounts);
    if (error != null) {
      _fail(emit, error);
      return;
    }
    final type = state.type;
    try {
      _transactionId = await _accountBook.saveTransaction(
        TransactionModel(
          id: _transactionId,
          type: type,
          amount: state.result!,
          date: state.date,
          note: state.note,
          accountId: type == TransactionType.transfer ? null : state.accountId,
          categoryId: type == TransactionType.transfer
              ? null
              : state.categoryId,
          fromAccountId: type == TransactionType.transfer ? state.fromId : null,
          toAccountId: type == TransactionType.transfer ? state.toId : null,
        ),
      );
      emit(
        state.copyWith(
          status: TransactionStatus.success,
          error: TransactionError.none,
          closePage: true,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: TransactionStatus.failure));
    }
  }

  Future<void> _onDelete(
    TransactionDeletePressed event,
    Emitter<TransactionState> emit,
  ) async {
    final id = _transactionId;
    if (id == null) {
      return;
    }
    try {
      await _accountBook.deleteTransaction(id);
      emit(
        state.copyWith(
          status: TransactionStatus.success,
          error: TransactionError.none,
          closePage: true,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: TransactionStatus.failure));
    }
  }

  TransactionState _refresh(TransactionState current) {
    final loaded = [
      for (final account in _accountRows)
        if (!account.isDelete) account,
    ];
    final opened = _applyOpening(current);
    final edited = _applyExisting(opened);
    final filled = _applyDefaultAccounts(edited, loaded);
    return _withCategories(filled, loaded);
  }

  TransactionState _applyOpening(TransactionState current) {
    if (_opened) {
      return current;
    }
    _opened = true;
    return current.copyWith(
      type: _initialType ?? TransactionType.expense,
      accountId: _initialAccountId,
      fromId: _initialAccountId,
    );
  }

  TransactionState _applyExisting(TransactionState current) {
    if (_existingReady || _transactionId == null) {
      return current;
    }
    final existing = _transaction(_transactionId);
    _existingReady = true;
    if (existing == null) {
      return current;
    }
    return current.copyWith(
      type: existing.type,
      date: existing.date,
      note: existing.note,
      accountId: existing.accountId,
      clearAccountId: existing.accountId == null,
      categoryId: existing.categoryId,
      clearCategoryId: existing.categoryId == null,
      fromId: existing.fromAccountId,
      clearFromId: existing.fromAccountId == null,
      toId: existing.toAccountId,
      clearToId: existing.toAccountId == null,
      expression: AmountExpression.fromMinor((existing.amount * 100).round()),
    );
  }

  TransactionState _applyDefaultAccounts(
    TransactionState current,
    List<AccountModel> loaded,
  ) {
    if (_transactionId != null || loaded.isEmpty) {
      return current;
    }
    final withAccount =
        current.type == TransactionType.transfer || current.accountId != null
        ? current
        : current.copyWith(accountId: _accountOn(loaded, _initialAccountId));
    return withAccount.copyWith(
      fromId: withAccount.fromId ?? _accountOn(loaded, _initialAccountId),
    );
  }

  CategoryModel? _category(int? id) {
    for (final item in _categoryRows) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  TransactionModel? _transaction(int? id) {
    for (final item in _transactionRows) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  TransactionState _withCategories(
    TransactionState current,
    List<AccountModel> loaded,
  ) {
    final visible = [
      for (final category in _categoryRows)
        if (!category.isDelete && category.type.name == current.type.name)
          category,
    ]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    var categoryId = current.categoryId;
    var clearCategory = false;
    final waitingForExisting = _transactionId != null && !_existingReady;
    if (current.type != TransactionType.transfer &&
        visible.isNotEmpty &&
        !waitingForExisting) {
      final selected = visible.where((item) => item.id == categoryId);
      if (selected.isEmpty) {
        categoryId = visible.first.id;
      }
    }
    if (categoryId == null) {
      clearCategory = current.categoryId != null;
    }
    return current.copyWith(
      status: current.status == TransactionStatus.initial
          ? TransactionStatus.success
          : current.status,
      accounts: loaded,
      visibleCategories: visible,
      categoryId: categoryId,
      clearCategoryId: clearCategory,
    );
  }

  int _accountOn(List<AccountModel> loaded, int? preferred) {
    for (final account in loaded) {
      if (account.id != null && account.id == preferred) {
        return account.id!;
      }
    }
    return loaded.first.id!;
  }

  TransactionError? _validationError(
    double? amount,
    List<AccountModel> loaded,
  ) {
    if (loaded.isEmpty) {
      return TransactionError.needAccount;
    }
    if (amount == null || amount <= 0) {
      return TransactionError.invalid;
    }
    final known = <int>{
      for (final account in loaded)
        if (account.id != null) account.id!,
    };
    if (state.type == TransactionType.transfer) {
      final fromId = state.fromId;
      final toId = state.toId;
      final pair =
          fromId != null &&
          toId != null &&
          fromId != toId &&
          known.contains(fromId) &&
          known.contains(toId);
      return pair ? null : TransactionError.needDifferentAccounts;
    }
    if (state.categoryId == null) {
      return TransactionError.needCategory;
    }
    if (state.accountId == null || !known.contains(state.accountId)) {
      return TransactionError.chooseAccount;
    }
    return null;
  }
}
