import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/workspace/bloc/work_space_event.dart';
import 'package:sql_manager/workspace/bloc/work_space_state.dart';
import 'package:sql_manager/workspace/model/work_space_model.dart';
import 'package:sql_manager/workspace/repositories/work_space_repo.dart';

class WorkSpaceBloc extends Bloc<WorkSpaceEvent, WorkSpaceState> {
  final WorkSpaceRepo _workSpaceRepo = WorkSpaceRepo();
  WorkSpaceBloc() : super(WorkSpaceState()) {
    on<OnWorkSpaceEvent>(_onWorkSpace);
    on<WorkspaceUpdatesEvent>(_onUpdateWorkSpaceEvent);
  }

  Future<FutureOr<void>> _onWorkSpace(OnWorkSpaceEvent event, Emitter<WorkSpaceState> emit) async {
    try {
      WorkSpaceModel workSpaceModel = await _workSpaceRepo.getWorkSpaceList(event.params);
      if (workSpaceModel.status == "success") {
        emit(state.copyWith(workSpaceModel: workSpaceModel, workSpaceItems: workSpaceModel.data!.workspace??[]));
        /*if(event.userDetails != null){
          if(event.userDetails?['isRemember']==true){
            await HiveDBService().hiveRemSetString(HiveConstants.remEmail,event.userDetails?['email']);
            await HiveDBService().hiveRemSetString(HiveConstants.remPassword,event.userDetails?['password']);
          }else{
            await HiveDBService().hiveRemSetString(HiveConstants.remEmail,"");
            await HiveDBService().hiveRemSetString(HiveConstants.remPassword,"");
          }
        }
        if(workSpaceModel.data!= null && workSpaceModel.data!.user != null){
          await HiveDBService().hiveRemSetString(HiveConstants.userId,workSpaceModel.data!.user!.id.toString());
          await HiveDBService().hiveRemSetString(HiveConstants.userName,workSpaceModel.data!.user!.name.toString());
        }*/
      }
    } catch (e) {

    }
  }
  FutureOr<void> _onUpdateWorkSpaceEvent(
      WorkspaceUpdatesEvent event, Emitter<WorkSpaceState> emit) {
    try {
      // Create a copy of the list
      final updatedList = List<Workspace>.from(state.workSpaceItems!);

      // Swap the workspaces
      final tmp = updatedList[event.index];
      updatedList[event.index] = updatedList[0];
      updatedList[0] = tmp;

      print("Updated first workspace: ${updatedList.first.cmsWorkspaceName}");

      // Emit new state with a new list reference
      emit(state.copyWith(workSpaceItems: updatedList));
    } catch (e) {
      print("Error in WorkspaceUpdatesEvent: $e");
    }
  }

}
