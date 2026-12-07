part of 'transaction_bloc.dart';

sealed class TransactionEvent extends Equatable {
  const TransactionEvent();

  @override
  List<Object?> get props => [];
}

class TransactionInitialized extends TransactionEvent {
  final int? transactionId;
  final TransactionType? initialType;
  final int? initialAccountId;

  const TransactionInitialized({
    this.transactionId,
    this.initialType,
    this.initialAccountId,
  });

  @override
  List<Object?> get props => [transactionId, initialType, initialAccountId];
}

class TransactionTypeSelected extends TransactionEvent {
  final TransactionType type;

  const TransactionTypeSelected(this.type);

  @override
  List<Object?> get props => [type];
}

class TransactionDateSelected extends TransactionEvent {
  final DateTime date;

  const TransactionDateSelected(this.date);

  @override
  List<Object?> get props => [date];
}

class TransactionNoteChanged extends TransactionEvent {
  final String note;

  const TransactionNoteChanged(this.note);

  @override
  List<Object?> get props => [note];
}

class TransactionAccountSelected extends TransactionEvent {
  final int accountId;

  const TransactionAccountSelected(this.accountId);

  @override
  List<Object?> get props => [accountId];
}

class TransactionCategorySelected extends TransactionEvent {
  final int categoryId;

  const TransactionCategorySelected(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class TransactionTransferFromSelected extends TransactionEvent {
  final int accountId;

  const TransactionTransferFromSelected(this.accountId);

  @override
  List<Object?> get props => [accountId];
}

class TransactionTransferToSelected extends TransactionEvent {
  final int accountId;

  const TransactionTransferToSelected(this.accountId);

  @override
  List<Object?> get props => [accountId];
}

class TransactionDigitPressed extends TransactionEvent {
  final String digit;

  const TransactionDigitPressed(this.digit);

  @override
  List<Object?> get props => [digit];
}

class TransactionDoubleZeroPressed extends TransactionEvent {
  const TransactionDoubleZeroPressed();
}

class TransactionDecimalPressed extends TransactionEvent {
  const TransactionDecimalPressed();
}

class TransactionBackspacePressed extends TransactionEvent {
  const TransactionBackspacePressed();
}

class TransactionClearPressed extends TransactionEvent {
  const TransactionClearPressed();
}

class TransactionOperatorPressed extends TransactionEvent {
  final AmountOperator operator;

  const TransactionOperatorPressed(this.operator);

  @override
  List<Object?> get props => [operator];
}

class TransactionEqualsPressed extends TransactionEvent {
  const TransactionEqualsPressed();
}

class TransactionSavePressed extends TransactionEvent {
  const TransactionSavePressed();
}

class TransactionDeletePressed extends TransactionEvent {
  const TransactionDeletePressed();
}
