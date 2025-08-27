part of 'user_log_bloc.dart';

sealed class UserLogState extends Equatable {
  const UserLogState();
  
  @override
  List<Object> get props => [];
}

final class UserLogInitial extends UserLogState {}

final class UserLogLoading extends UserLogState {}


class UserLogDataLoaded extends UserLogState{
  final List<LogEntry> userLog;

 const UserLogDataLoaded(this.userLog);
 @override
  List<Object> get props => [userLog];
}

final class UserLogError extends UserLogState {
  final String errorMessage;

 const UserLogError(this.errorMessage);
 @override
  List<Object> get props => [errorMessage];
}