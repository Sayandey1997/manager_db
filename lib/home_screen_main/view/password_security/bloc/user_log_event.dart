part of 'user_log_bloc.dart';

sealed class UserLogEvent extends Equatable {
  const UserLogEvent();

  @override
  List<Object> get props => [];
}

class FetchUserLogEvent extends UserLogEvent{}