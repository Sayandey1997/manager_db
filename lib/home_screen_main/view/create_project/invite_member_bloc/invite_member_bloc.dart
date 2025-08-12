import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/add_project_repo.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/invite_member_bloc/invite_member_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/invite_member_bloc/invite_member_state.dart';
import 'package:website_builder/features/select_template/models/add_invite_user_data_model.dart';
import 'package:website_builder/features/select_template/models/search_invite_member.dart';
import 'package:website_builder/features/select_template/models/user_role_data_model.dart';

class InviteMemberBloc extends Bloc<InviteMemberEvent, InviteMemberState> {
  final ProjectRepo? pageRepo;

  InviteMemberBloc(this.pageRepo) : super(InviteMemberInitialState()) {
    on<InviteMemberSearchEvent>(searchMemberList);
    on<AddProjectInviteMemberEvent>(addProjectInviteMember);
    on<MembersSetupInviteMemberEvent>(membersSetupInviteMember);
    on<FetchInviteMemberRole>(fetchInviteMemberRole);
    on<ChangeInviteMemberRole>(_changeInviteMemberRole);
  }
  /* old code
   void searchMemberList(InviteMemberSearchEvent event, Emitter<InviteMemberState> emit) async {
    try {
      emit(state.copyWith(needAddEmail: false));
      SearchInviteMemberDataModel? data = await pageRepo?.searchInviteUser(event.projectId,event.searchEmail);
      if (data?.status == "Success") {
        emit(state.copyWith(isLoading: false,searchInvitedMemberList:data?.data??[],needAddEmail:checkEmpty(data?.data)?true:false));
      } else {
        emit(InviteMemberErrorState("error: ${data?.msg}"));
      }
    } catch (e) {
      emit(InviteMemberErrorState("error: $e"));
    }
  } */

  void searchMemberList(InviteMemberSearchEvent event, Emitter<InviteMemberState> emit) async {
  try {
    emit(state.copyWith(needAddEmail: false, isLoading: true));
    if (event.searchEmail.isEmpty || !isValidEmail(event.searchEmail)) {
      // Clear results for empty or invalid email
      emit(state.copyWith(
        isLoading: false,
        searchInvitedMemberList: [],
        needAddEmail: false,
      ));
      return;
    }
    SearchInviteMemberDataModel? data = await pageRepo?.searchInviteUser(event.projectId, event.searchEmail);
    if (data?.status == "Success") {
      emit(state.copyWith(
        isLoading: false,
        searchInvitedMemberList: data?.data ?? [],
        needAddEmail: checkEmpty(data?.data) ? true : false,
      ));
    } else {
      emit(InviteMemberErrorState("error: ${data?.msg}"));
    }
  } catch (e) {
    emit(InviteMemberErrorState("error: $e"));
  }
}

  void addProjectInviteMember(AddProjectInviteMemberEvent event, Emitter<InviteMemberState> emit) async {
    try {
     Map<String,dynamic>? data = await pageRepo?.addProjectInviteUser(event.projectId,event.inviteUser);
     AddInviteUserDataModel? finalData=AddInviteUserDataModel.fromJson(data??{});
     if(finalData.status.toString().toLowerCase()=="success"){
      //  ProjectDataStore().clearData();


      //  ProjectDataStore().closePopUp(needClearData: false);
      //  ProjectDataStore().navigateProjectStep(createProjectStep: 3,isWelcomePopup: event.isWelcomePopup);



      //  ProjectDataStore().clearData();
      //  Old code
     /*   await Future.delayed(Duration.zero, () {
         ProjectDataStore().closePopUp(needClearData: true);
        //  ProjectDataStore().navigateProjectStep(createProjectStep: 3,isWelcomePopup: event.isWelcomePopup);
       });  */
     }
    } catch (e) {
      emit(InviteMemberErrorState("error: $e"));
    }
  }

  /* -------------------------------------------------------------------------- */
  /*  Created an event function for adding members from members settings page   */
  /* -------------------------------------------------------------------------- */
  void membersSetupInviteMember(MembersSetupInviteMemberEvent event, Emitter<InviteMemberState> emit) async {
    EasyLoading.show();
    try {
     Map<String,dynamic>? data = await pageRepo?.addProjectInviteUser(event.projectId,event.inviteUser);
     AddInviteUserDataModel? finalData=AddInviteUserDataModel.fromJson(data??{});
     if(finalData.status.toString().toLowerCase()=="success"){
      EasyLoading.dismiss();
       ProjectDataStore().clearData();
       ProjectDataStore().closePopUp(needClearData: true);
       add(FetchInviteMemberRole());
       emit(InviteMemberReloadState());
      //  ProjectDataStore().navigateProjectStep(createProjectStep: 3,isWelcomePopup: event.isWelcomePopup);
     }
    } catch (e) {
      EasyLoading.dismiss();
      emit(InviteMemberErrorState("error: $e"));
    }
  }
  
  void fetchInviteMemberRole(FetchInviteMemberRole event, Emitter<InviteMemberState> emit) async {
    try {
      Map<String,dynamic>? data = await pageRepo?.fetchInviteUserRole();
      UserRoleDataModel? finalData=UserRoleDataModel.fromMap(data??{});
      emit(state.copyWith(userRoleDataList: finalData.data));
    } catch (e) {
      emit(InviteMemberErrorState("error: $e"));
    }
  }
  
  void _changeInviteMemberRole(ChangeInviteMemberRole event, Emitter<InviteMemberState>emit)async{
    try {
      EasyLoading.show();

      await pageRepo?.updateInviteUserRole(event.projectId,event.loginUserId, event.updatedRoleName);
      // AddInviteUserDataModel? finalData=AddInviteUserDataModel.fromJson(data??{});
      EasyLoading.dismiss();
      emit(InviteMemberSuccessState(successMessage: 'Member role updated successfully'));

     add(FetchInviteMemberRole());
     /* Map<String,dynamic>? data = await pageRepo?.addProjectInviteUser(event.projectId,event.inviteUser);
     AddInviteUserDataModel? finalData=AddInviteUserDataModel.fromJson(data??{});
     if(finalData.status.toString().toLowerCase()=="success"){
       ProjectDataStore().clearData();
       ProjectDataStore().closePopUp(needClearData: true);
      //  ProjectDataStore().clearData();
      
     } */
    } catch (e) {
      emit(InviteMemberErrorState("error: $e"));
    }
  }
}

  /* bool isValidEmail(String email) {
  final RegExp emailRegex = RegExp(
    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'
  );
  return emailRegex.hasMatch(email);
} */

bool isValidEmail(String email) {
  // Trim input and check basic constraints
  final trimmedEmail = email.trim();
  if (trimmedEmail.length > 254 || !trimmedEmail.contains('@')) return false;

  // Split into local and domain parts
  final parts = trimmedEmail.split('@');
  if (parts.length != 2) return false;

  final local = parts[0];
  final domain = parts[1];

  // Regex for local part: no leading/trailing/consecutive dots, 1-64 chars
  final localPartRegex = RegExp(r"^(?!\.)(?!.*\.\.)[a-zA-Z0-9._%+-]{1,64}(?<!\.)$");

  // Regex for domain: no leading/trailing/consecutive dots, valid TLD
  final domainRegex = RegExp(r"^(?!-|\.)(?!.*\.\.)[A-Za-z0-9-]{1,63}(\.[A-Za-z0-9-]{1,63})*\.[A-Za-z]{2,}$");

  // Explicit check for multiple consecutive dots
  if (RegExp(r'\.{2,}').hasMatch(domain)) return false;

  return localPartRegex.hasMatch(local) && domainRegex.hasMatch(domain);
}