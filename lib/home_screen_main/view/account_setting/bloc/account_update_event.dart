part of 'account_update_bloc.dart';

sealed class AccountUpdateEvent extends Equatable {
  const AccountUpdateEvent();

  @override
  List<Object> get props => [];
}

class AccountDataGetEvent extends AccountUpdateEvent{}

class AccountDataUpdateEvent extends AccountUpdateEvent{
  final String userName;
  final String profileImage;

 const AccountDataUpdateEvent(this.userName, this.profileImage);
 
 @override
 List<Object> get props => [userName, profileImage];
}