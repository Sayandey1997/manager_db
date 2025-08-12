import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/models/search_invite_member.dart';
import 'package:website_builder/features/select_template/models/user_role_data_model.dart';

 class InviteMemberState  extends Equatable {
  final bool? isLoading;
  final  List<SearchUser>?searchInvitedMemberList;
  final  List<UserRoleData>?userRoleDataList;
  final  bool?needAddEmail;
  const InviteMemberState({this.isLoading,this.searchInvitedMemberList,this.needAddEmail,this.userRoleDataList});

  @override
  List<Object?> get props => [isLoading,searchInvitedMemberList,needAddEmail,userRoleDataList];
  InviteMemberState copyWith({
     bool? isLoading,
     List<SearchUser>?searchInvitedMemberList,
     bool?needAddEmail,
    List<UserRoleData>?userRoleDataList
  }) {
    return InviteMemberState(
      isLoading: isLoading??this.isLoading,
      searchInvitedMemberList:searchInvitedMemberList??this.searchInvitedMemberList ,
      needAddEmail:needAddEmail??this.needAddEmail ,
      userRoleDataList:userRoleDataList??this.userRoleDataList,
    );
  }
}

class InviteMemberInitialState extends InviteMemberState {}
class InviteMemberReloadState extends InviteMemberState {}
class InviteMemberSuccessState extends InviteMemberState {
  final String successMessage;

 const InviteMemberSuccessState({super.isLoading, super.searchInvitedMemberList, super.needAddEmail, super.userRoleDataList, required this.successMessage});
}

class InviteMemberErrorState extends InviteMemberState {
  final String error;
  const InviteMemberErrorState(this.error);
}