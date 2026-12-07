part of 'transaction_bloc.dart';

enum TransactionStatus { initial, loading, success, failure }

enum TransactionError {
  none,
  needAccount,
  invalid,
  needDifferentAccounts,
  needCategory,
  chooseAccount,
}

class TransactionState extends Equatable {
  final TransactionStatus status;
  final TransactionError error;
  final int failureCount;
  final bool closePage;
  final TransactionType type;
  final DateTime date;
  final String note;
  final int? accountId;
  final int? categoryId;
  final int? fromId;
  final int? toId;
  final int? transactionId;
  final AmountExpression expression;
  final List<AccountModel> accounts;
  final List<CategoryModel> visibleCategories;

  const TransactionState({
    this.status = TransactionStatus.initial,
    this.error = TransactionError.none,
    this.failureCount = 0,
    this.closePage = false,
    this.type = TransactionType.expense,
    required this.date,
    this.note = '',
    this.accountId,
    this.categoryId,
    this.fromId,
    this.toId,
    this.transactionId,
    this.expression = const AmountExpression(),
    this.accounts = const [],
    this.visibleCategories = const [],
  });

  double? get result {
    final minor = expression.resultMinor;
    if (minor == null) {
      return null;
    }
    return minor / 100;
  }

  TransactionState copyWith({
    TransactionStatus? status,
    TransactionError? error,
    int? failureCount,
    bool? closePage,
    TransactionType? type,
    DateTime? date,
    String? note,
    int? accountId,
    bool clearAccountId = false,
    int? categoryId,
    bool clearCategoryId = false,
    int? fromId,
    bool clearFromId = false,
    int? toId,
    bool clearToId = false,
    int? transactionId,
    bool clearTransactionId = false,
    AmountExpression? expression,
    List<AccountModel>? accounts,
    List<CategoryModel>? visibleCategories,
  }) {
    return TransactionState(
      status: status ?? this.status,
      error: error ?? this.error,
      failureCount: failureCount ?? this.failureCount,
      closePage: closePage ?? this.closePage,
      type: type ?? this.type,
      date: date ?? this.date,
      note: note ?? this.note,
      accountId: clearAccountId ? null : accountId ?? this.accountId,
      categoryId: clearCategoryId ? null : categoryId ?? this.categoryId,
      fromId: clearFromId ? null : fromId ?? this.fromId,
      toId: clearToId ? null : toId ?? this.toId,
      transactionId: clearTransactionId
          ? null
          : transactionId ?? this.transactionId,
      expression: expression ?? this.expression,
      accounts: accounts ?? this.accounts,
      visibleCategories: visibleCategories ?? this.visibleCategories,
    );
  }

  @override
  List<Object?> get props => [
    status,
    error,
    failureCount,
    closePage,
    type,
    date,
    note,
    accountId,
    categoryId,
    fromId,
    toId,
    transactionId,
    expression,
    accounts,
    visibleCategories,
  ];
}
