part of 'account_form_bloc.dart';

enum AccountFormStatus { initial, loading, success, failure }

enum AccountFormError { none, nameRequired, archiveBlocked, lastRemaining }

class AccountFormState extends Equatable {
  final AccountFormStatus status;
  final AccountFormError error;
  final bool prepared;
  final bool saved;
  final bool canDelete;
  final AccountType type;
  final String icon;
  final String name;

  const AccountFormState({
    this.status = AccountFormStatus.initial,
    this.error = AccountFormError.none,
    this.prepared = false,
    this.saved = false,
    this.canDelete = false,
    this.type = AccountType.cash,
    this.icon = 'other',
    this.name = '',
  });

  AccountFormState copyWith({
    AccountFormStatus? status,
    AccountFormError? error,
    bool? prepared,
    bool? saved,
    bool? canDelete,
    AccountType? type,
    String? icon,
    String? name,
  }) {
    return AccountFormState(
      status: status ?? this.status,
      error: error ?? this.error,
      prepared: prepared ?? this.prepared,
      saved: saved ?? this.saved,
      canDelete: canDelete ?? this.canDelete,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      name: name ?? this.name,
    );
  }

  @override
  List<Object?> get props => [
    status,
    error,
    prepared,
    saved,
    canDelete,
    type,
    icon,
    name,
  ];
}
