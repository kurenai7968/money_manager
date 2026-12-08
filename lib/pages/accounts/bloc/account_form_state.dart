part of 'account_form_bloc.dart';

enum AccountFormStatus { initial, loading, success, failure }

enum AccountFormError { none, nameRequired, archiveBlocked, lastRemaining }

class AccountFormState extends Equatable {
  final AccountFormStatus status;
  final AccountFormError error;
  final int? accountId;
  final bool prepared;
  final bool editing;
  final bool saved;
  final bool canDelete;
  final AccountType type;
  final String icon;
  final int sortOrder;
  final bool isDelete;
  final String name;
  final bool localized;

  const AccountFormState({
    this.accountId,
    this.status = AccountFormStatus.initial,
    this.error = AccountFormError.none,
    this.prepared = false,
    this.editing = false,
    this.saved = false,
    this.canDelete = false,
    this.type = AccountType.cash,
    this.icon = 'other',
    this.sortOrder = 0,
    this.isDelete = false,
    this.name = '',
    this.localized = false,
  });

  AccountFormState copyWith({
    AccountFormStatus? status,
    AccountFormError? error,
    int? accountId,
    bool? prepared,
    bool? editing,
    bool? saved,
    bool? canDelete,
    AccountType? type,
    String? icon,
    int? sortOrder,
    bool? isDelete,
    String? name,
    bool? localized,
  }) {
    return AccountFormState(
      status: status ?? this.status,
      error: error ?? this.error,
      accountId: accountId ?? this.accountId,
      prepared: prepared ?? this.prepared,
      editing: editing ?? this.editing,
      saved: saved ?? this.saved,
      canDelete: canDelete ?? this.canDelete,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
      isDelete: isDelete ?? this.isDelete,
      name: name ?? this.name,
      localized: localized ?? this.localized,
    );
  }

  @override
  List<Object?> get props => [
    status,
    error,
    accountId,
    prepared,
    editing,
    saved,
    canDelete,
    type,
    icon,
    sortOrder,
    isDelete,
    name,
    localized,
  ];
}
