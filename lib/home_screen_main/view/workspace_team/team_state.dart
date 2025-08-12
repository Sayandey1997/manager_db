import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace_team/team_resp_model.dart';

abstract class TeamState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TeamInitial extends TeamState {}

class TeamLoading extends TeamState {}

class TeamLoaded extends TeamState {
  final List<TeamData> teamMembers;

  TeamLoaded(this.teamMembers);

  @override
  List<Object?> get props => [teamMembers];
}

class TeamError extends TeamState {
  final String message;

  TeamError(this.message);

  @override
  List<Object?> get props => [message];
}

