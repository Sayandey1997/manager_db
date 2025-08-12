part of 'account_update_bloc.dart';

sealed class AccountUpdateState extends Equatable {
  const AccountUpdateState();

  @override
  List<Object> get props => [];
}

final class AccountUpdateInitial extends AccountUpdateState {}

final class AccountGetDataLoading extends AccountUpdateState {}

final class AccountUploadDataSuccess extends AccountUpdateState {}

final class AccountGetDataState extends AccountUpdateState {
  final GetUserDetailsModel getUserDetails;

  const AccountGetDataState(this.getUserDetails);
  @override
  List<Object> get props => [getUserDetails];
}

final class AccountUpdateErrorMessage extends AccountUpdateState {
  final String errorMessage;

  const AccountUpdateErrorMessage(this.errorMessage);
  @override
  List<Object> get props => [errorMessage];
}
