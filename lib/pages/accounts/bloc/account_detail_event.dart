part of 'account_detail_bloc.dart';

sealed class AccountDetailEvent extends Equatable {
  const AccountDetailEvent();

  @override
  List<Object?> get props => [];
}

class AccountDetailInitialized extends AccountDetailEvent {
  const AccountDetailInitialized();
}
