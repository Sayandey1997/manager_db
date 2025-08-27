import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../updated_workspace_model/new_workspace_model.dart';
import 'updated_work_space_repo.dart';

part 'updated_work_space_event.dart';
part 'updated_work_space_state.dart';

class UpdatedWorkSpaceBloc extends Bloc<UpdatedWorkSpaceEvent, UpdatedWorkSpaceState> {
  UpdatedWorkSpaceBloc() : super(UpdatedWorkSpaceInitial()) {
    on<UpdatedWorkSpaceGetEvent>(_onUpdatedWorkSpaceGetEvent);
    on<UpdatedWorkSpacePostEvent>(_onUpdatedWorkSpacePostEvent);
    on<UpdatedWorkSpaceUpdateEvent>(_onUpdatedWorkSpaceUpdateEvent);
  }

  Future<void> _onUpdatedWorkSpaceGetEvent(UpdatedWorkSpaceGetEvent event, Emitter<UpdatedWorkSpaceState> emit) async {
    UpdatedWorkspaceRepo repository = UpdatedWorkspaceRepo();

    emit(UpdatedWorkSpaceLoadingState());

    try {
      final response = await repository.fetchUpdatedWorkspaceData(event.cmsprojectId, event.cmsWorkspaceId);
      if (response.status == "Success") {
        emit(UpdatedWorkSpaceLoadedState(response));
      } else {
        emit(UpdatedWorkSpaceErrorState( errorMessage: 'Failed to fetch data'));
      }
    } catch (e) {
      emit(UpdatedWorkSpaceErrorState( errorMessage: 'Failed to fetch data'));
    }
  }

  Future<void> _onUpdatedWorkSpacePostEvent(UpdatedWorkSpacePostEvent event, Emitter<UpdatedWorkSpaceState> emit) async {
UpdatedWorkspaceRepo repository = UpdatedWorkspaceRepo();

    emit(UpdatedWorkSpaceLoadingState());

    try {
      final response = await repository.updateUpdatedWorkspaceData(event.cmsWorkspaceAddress,
        event.cmsWorkspaceContactNumber,
        event.cmsWorkspaceEmail,
        event.cmsWorkspaceGstNumber,
        event.cmsWorkspaceId,
        event.cmsWorkspaceLogo,
        event.cmsWorkspaceName,
        event.cmsWorkspaceNotes,
        event.cmsWorkspaceType,
        event.cmsWorkspaceWebsite,
        event.setWorkspaceDefault,);
      if (response == true) {
        emit(UpdatedWorkSpaceSuccessState());
        add(UpdatedWorkSpaceGetEvent(cmsprojectId: 0, cmsWorkspaceId: int.tryParse(event.cmsWorkspaceId) ?? 0));
      } else {
        emit(UpdatedWorkSpaceErrorState( errorMessage: 'Failed to fetch data'));
      }
    } catch (e) {
      emit(UpdatedWorkSpaceErrorState( errorMessage: 'Failed to fetch data'));
    }

  }

Future<void> _onUpdatedWorkSpaceUpdateEvent(
      UpdatedWorkSpaceUpdateEvent event, Emitter<UpdatedWorkSpaceState> emit) async {
    // UpdatedWorkspaceRepo repository = UpdatedWorkspaceRepo();
    // final globalContext = event.context; // Assuming context is passed in the event

    // emit(UpdatedWorkSpaceLoadingState());
  
    // try {
    //   EasyLoading.show();
    //   var data = await repository.editWorkspaces(
    //     event.workSpaceData.cmsWorkspaceId,
    //     event.workSpaceData.cmsWorkspaceName,
    //     event.workSpaceData.cmsWorkspaceType,
    //     event.workSpaceData.cmsWorkspaceWebsite,
    //     event.workSpaceData.cmsWorkspaceLogo,
    //   );
    //   NewWorkSpaceModel dataModel = NewWorkSpaceModel.fromJson(data ?? {});
    //   if (dataModel.status.toString().toLowerCase() == "success") {
    //     // Call UpdatedWorkSpaceGetEvent to refresh workspace data
    //     add(UpdatedWorkSpaceGetEvent(
    //       cmsprojectId: 0,
    //       cmsWorkspaceId: int.tryParse(dataModel.data.first.cmsWorkspaceId) ?? 0,
    //     ));

    //     EasyLoading.dismiss();

    //     // Update Hive with the new workspace ID
    //     await HiveDBService().hiveRemSetString(
    //         HiveConstants.currentWorkspaceId, dataModel.data.first.cmsWorkspaceId);

    //     // Map WorkSpaceData to state
    //     WorkSpaceData workspaceItem = WorkSpaceData(
    //       cmsWorkspaceId: dataModel.data.first.cmsWorkspaceId,
    //       cmsWorkspaceName: dataModel.data.first.cmsWorkspaceName,
    //       cmsWorkspaceType: dataModel.data.first.cmsWorkspaceType,
    //       cmsWorkspaceWebsite: dataModel.data.first.cmsWorkspaceWebsite,
    //       cmsWorkspaceLogo: dataModel.data.first.cmsWorkspaceLogo,
    //       projectCount: dataModel.data.first.projectCount,
    //       cmsDefaultWorkspace: dataModel.data.first.cmsDefaultWorkspace,
    //       loginUserId: dataModel.data.first.loginUserId,
    //       createdAt: dataModel.data.first.createdAt,
    //       teamSize: dataModel.data.first.teamSize,
    //     );

    //     // Trigger project fetch
    //     GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
    //     projectBloc.add(FetchWorkspaceProjectDataEvent(
    //         int.tryParse(dataModel.data.first.cmsWorkspaceId) ?? 0));

    //     // Update state with the new workspace item
    //     List<WorkSpaceData> currentItems = state is UpdatedWorkSpaceLoadedState
    //         ? state.newWorkSpaceData.data
    //         : [];
    //     emit(UpdatedWorkSpaceLoadedState(
    //       NewWorkSpaceModel(
    //         status: dataModel.status,
    //         msg: dataModel.msg,
    //         data: [workspaceItem, ...currentItems],
    //       ),
    //     ));

    //     // Handle onboarding or navigation
    //     if (event.workSpaceData.needOnBoardingCall ?? false) {
    //       String? userId = await HiveDBService().hiveGetString("userId");
    //       getOnBoarding(userId, globalContext, isLoginUser: true);
    //     } else {
    //       Navigator.of(globalContext, rootNavigator: true).popUntil((route) => route.isFirst);
    //     }
    //   } else {
    //     EasyLoading.dismiss();
    //     emit(UpdatedWorkSpaceErrorState(errorMessage: dataModel.msg ?? ""));
    //   }
    // } catch (e) {
    //   EasyLoading.dismiss();
    //   emit(UpdatedWorkSpaceErrorState(errorMessage: "error: $e"));
    // }
  }


}


/*
event.workSpaceAddress,
  event.workspaceContactNumber,
  event.workspaceEmail,
  event.workspaceGstNumber,
  event.workspaceId,
  event.workspaceLogo,
  event.workspaceName,
  event.workspaceNotes,
  event.workspaceType,
  event.workspaceWebsite,
  event.setWorkspaceDefault,


   event.cmsWorkspaceAddress,
        event.cmsWorkspaceContactNumber,
        event.cmsWorkspaceEmail,
        event.cmsWorkspaceGstNumber,
        event.cmsWorkspaceId,
        event.cmsWorkspaceLogo,
        event.cmsWorkspaceName,
        event.cmsWorkspaceNotes,
        event.cmsWorkspaceType,
        event.cmsWorkspaceWebsite,
        event.setWorkspaceDefault,
*/

/*
UpdatedWorkSpaceLoadingState
UpdatedWorkSpaceLoadedState
UpdatedWorkSpaceErrorState
*/
/*NewWorkSpaceModel*/
/*
UpdatedWorkSpaceGetEvent
UpdatedWorkSpacePostEvent
*/