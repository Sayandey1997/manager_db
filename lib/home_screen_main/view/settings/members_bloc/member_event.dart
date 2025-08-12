import 'package:equatable/equatable.dart';

abstract class MembersEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchMembers extends MembersEvent {
  final int workspaceId;
  final int projectId;

  FetchMembers({
    required this.workspaceId,
    required this.projectId,
  });
  @override
  List<Object> get props => [projectId, workspaceId];
}
class RemoveMember extends MembersEvent{
  final int workSpaceId;
  final int projectId;
  final int loginUserId;
  RemoveMember({
    required this.workSpaceId,
    required this.projectId,
    required this.loginUserId,
  });
  @override
  List<Object> get props => [workSpaceId,projectId,loginUserId];
}