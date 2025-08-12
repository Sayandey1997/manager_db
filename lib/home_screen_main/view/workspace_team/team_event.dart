import 'package:equatable/equatable.dart';

abstract class TeamEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchTeamMembers extends TeamEvent {}

class RemoveTeamMember extends TeamEvent {
  final String memberId;
  final List<String> projectAccess;

  RemoveTeamMember(this.memberId, this.projectAccess);

  @override
  List<Object?> get props => [memberId, projectAccess];
}