part of 'notification_bloc.dart';

sealed class NotificationState extends Equatable {
  const NotificationState();
  
  @override
  List<Object> get props => [];
}

final class NotificationInitial extends NotificationState {}

final class NotificationLoading extends NotificationState {}

class GetNotificationState extends NotificationState{
  final List<NotificationModel> data;

 const GetNotificationState(this.data);
 @override
  List<Object> get props => [data];
}

class NotificationErrorState extends NotificationState{
  final String errorMessage;

 const NotificationErrorState(this.errorMessage);
 @override
  List<Object> get props => [errorMessage];
}