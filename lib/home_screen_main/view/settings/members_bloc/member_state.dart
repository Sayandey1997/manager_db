import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_repo_model.dart';

abstract class MembersState extends Equatable {
  @override
  List<Object> get props => [];
}

class MembersInitial extends MembersState {}

class MembersLoading extends MembersState {}

class MembersLoadSuccess  extends MembersState {
  final MembersResponse  response;

  MembersLoadSuccess (this.response);
  @override
  List<Object> get props => [response];
}

class MembersError extends MembersState {
  final String message;

  MembersError(this.message);
  @override
  List<Object> get props => [message];
}