import 'package:website_builder/features/select_template/models/search_invite_member.dart';

abstract class InviteMemberEvent {}
class InviteMemberSearchEvent extends InviteMemberEvent {
  final String projectId;
  final String searchEmail;
  InviteMemberSearchEvent(this.projectId,this.searchEmail);
}
class AddProjectInviteMemberEvent extends InviteMemberEvent {
  final bool? isWelcomePopup;
  final String? projectId;
  final List<SearchUser>? inviteUser;
  AddProjectInviteMemberEvent(this.projectId,this.inviteUser,this.isWelcomePopup);
}
class MembersSetupInviteMemberEvent extends InviteMemberEvent {
  final bool? isWelcomePopup;
  final String? projectId;
  final List<SearchUser>? inviteUser;
  MembersSetupInviteMemberEvent(this.projectId,this.inviteUser,this.isWelcomePopup);
}
class FetchInviteMemberRole extends InviteMemberEvent {}

class ChangeInviteMemberRole extends InviteMemberEvent {
  final int projectId;
  final int loginUserId;
  final String updatedRoleName;

 ChangeInviteMemberRole(this.projectId, this.loginUserId, this.updatedRoleName);
}