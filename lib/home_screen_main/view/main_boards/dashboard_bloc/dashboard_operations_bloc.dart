import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/extensions/extensions.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import '../../create_project/add_project_repo.dart';

part 'dashboard_operations_event.dart';
part 'dashboard_operations_state.dart';

class DashboardOperationsBloc extends Bloc<DashboardOperationsEvent, DashboardOperationsState> {
  List<Project> _fullProjectList = [];
  List<Project> _fullTrashProjectList = [];
  bool isAll = true;

  DashboardOperationsBloc() : super(DashboardOperationsState.initial()) {
    // on<DashboardOperationsEvent>((event, emit) {});
    on<GetForAllProjectEvent>(_getForAllProjectEvent);
    on<GetForTrashProjectEvent>(_getForTrashProjectEvent);
    on<RestoreProjectEvent>(_restoreProjectEvent);
    on<DeleteFromAllProjectEvent>(_deleteFromAllProjectEvent);
    on<DeleteFromTrashProjectEvent>(_deleteFromTrashProjectEvent);
    on<SearchForAllProjectEvent>(_searchForAllProjectEvent);
  }

  Future<void> _getForAllProjectEvent(GetForAllProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    // emit(DashboardOperationShimmerLoading());
    emit(state.copyWith(dashboardLoading: true));
    try {
      var data = await ProjectRepo().getWorkspaceProjects(event.workspaceId);
      if (data!.status == "success") {
        isAll = true;
        String? userId = await HiveDBService().hiveGetString("userId");
        // ignore: use_build_context_synchronously
        getOnBoarding(userId, globalContext, isLoginUser: true);
        final items = data.data?.project ?? [];
        _fullProjectList = items; // Store the full list
        // emit(DashboardOperationAllProjects(items));
        emit(state.copyWith(dashboardLoading: false, allProjectList: items));
      } else {
        // emit(DashboardOperationErrorState('Unexpected Error Occurred'));
        emit(state.copyWith(dashboardLoading: false, allProjectList: [], dashboardErrorMessage: 'Unexpected Error Occurred'));
      }
    } catch (e) {
      // emit(DashboardOperationErrorState('Unexpected Error Occurred'));
      emit(state.copyWith(dashboardLoading: false, allProjectList: [], dashboardErrorMessage: 'Unexpected Error Occurred'));
    }
  }

  /* Future<void> _getForTrashProjectEvent(GetForTrashProjectEvent event, Emitter<DashboardOperationsState> previousState) async {
    emit(DashboardOperationShimmerLoading());
    try {
      var data = await ProjectRepo().getWorkspaceProjects(event.workspaceId);
      if (data!.status == "success") {
        String? userId = await HiveDBService().hiveGetString("userId");
        getOnBoarding(userId, globalContext, isLoginUser: true);
        final trashItems = data.data?.trsproject ?? [];
        emit(DashboardOperationTrashProjects(trashItems));
      } else {
        emit(DashboardOperationErrorState('Unexpected Error Occurred'));
      }
    } catch (e) {
      emit(DashboardOperationErrorState('Unexpected Error Occurred'));
    }
  } */

  Future<void> _getForTrashProjectEvent(GetForTrashProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    // emit(DashboardOperationShimmerLoading());
    emit(state.copyWith(trashLoading: true));
    try {
      var data = await ProjectRepo().getWorkspaceProjects(event.workspaceId);
      if (data!.status == "success") {
        String? userId = await HiveDBService().hiveGetString("userId");
        getOnBoarding(userId, globalContext, isLoginUser: true);
        final trashItems = data.data?.trsproject ?? [];

        _fullTrashProjectList = trashItems;
        isAll = false;
        // emit(DashboardOperationTrashProjects(trashItems));
        emit(state.copyWith(trashLoading: false, trashProjectList: trashItems));
      } else {
        // emit(DashboardOperationErrorState('Unexpected Error Occured'));
        emit(state.copyWith(trashLoading: false, trashProjectList: [], trashErrorMessage: 'Unexpected Error Occured'));
      }
    } catch (e) {
      emit(state.copyWith(trashLoading: false, trashProjectList: [], trashErrorMessage: 'Unexpected Error Occured'));
      // emit(DashboardOperationErrorState('Unexpected Error Occured'));
    }
  }

  Future<void> _restoreProjectEvent(RestoreProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    // emit(DashboardOperationLoading());
    emit(state.copyWith(trashLoading: true));
    try {
      var data = await ProjectRepo().restoreTrashProjects(event.itemId);
      if (data!.status == "Success") {
        add(GetForAllProjectEvent(event.workSpaceId));
        add(GetForTrashProjectEvent(event.workSpaceId));
      } else {
        // emit(DashboardOperationErrorState(data.msg ?? "Unexpected Error Occurred"));
        emit(state.copyWith(trashLoading: false, trashErrorMessage: 'Unexpected Error Occurred'));
      }
    } catch (e) {
      emit(state.copyWith(trashLoading: false, trashErrorMessage: 'Unexpected Error Occurred'));
      // emit(DashboardOperationErrorState('Unexpected Error Occurred'));
    }
  }

  Future<void> _deleteFromAllProjectEvent(DeleteFromAllProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    // emit(DashboardOperationShimmerLoading());
    emit(state.copyWith(dashboardLoading:true));
    try {
      var data = await ProjectRepo().deleteProjects(event.itemId, event.type);
      if (data!.status == "Success") {
        add(GetForAllProjectEvent(event.workSpaceId));
         add(GetForTrashProjectEvent(event.workSpaceId));
      } else {
        emit(state.copyWith(dashboardErrorMessage: 'Unexpected Error Occurred'));
        // emit(DashboardOperationErrorState('Unexpected Error Occurred'));
      }
    } catch (e) {
      emit(state.copyWith(dashboardErrorMessage: 'Unexpected Error Occurred'));
      // emit(DashboardOperationErrorState('Unexpected Error Occurred'));
    }
  }

  Future<void> _deleteFromTrashProjectEvent(DeleteFromTrashProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    // emit(DashboardOperationShimmerLoading());
    emit(state.copyWith(trashLoading: true));
    try {
      var data = await ProjectRepo().deleteTrashProjects(event.itemId, event.type);
      if (data!.status == "Success") {
        add(GetForTrashProjectEvent(event.workSpaceId.toInt ?? 0));
      } else {
        emit(state.copyWith(trashErrorMessage: 'Unexpected Error Occurred'));
        // emit(DashboardOperationErrorState(data.msg ?? "Unexpected Error Occurred"));
      }
    } catch (e) {
      emit(state.copyWith(trashErrorMessage: 'Unexpected Error Occurred'));
      // emit(DashboardOperationErrorState('Unexpected Error Occurred'));
    }
  }

  void _searchForAllProjectEvent(SearchForAllProjectEvent event, Emitter<DashboardOperationsState> emit) {
    if (isAll) {
      // if (state is DashboardOperationAllProjects) {
      // TODO: Need to verify and check
      if(state.dashboardLoading == false)
      {
        final query = event.searchVariable.toLowerCase().trim();

        if (query.isEmpty) {
          // If query is empty, emit the full project list
          emit(state.copyWith(allProjectList: _fullProjectList));
          // emit(DashboardOperationAllProjects(_fullProjectList));
        } else {
          // Filter projects where cmsProjectName contains the query
          final filteredProjects = _fullProjectList.where((project) {
            return project.cmsProjectName?.toLowerCase().contains(query) ?? false;
          }).toList();

          
          emit(state.copyWith(allProjectList: filteredProjects));

          // emit(DashboardOperationAllProjects(filteredProjects));
        }
      } else {
        // emit(DashboardOperationErrorState('Please load projects first by fetching all projects.'));
        emit(state.copyWith(dashboardErrorMessage: 'Please load projects first by fetching all projects.'));
      }
    } else {
      // if (state is DashboardOperationTrashProjects)
      if (state.trashLoading == false) 
      {
        final query = event.searchVariable.toLowerCase().trim();

        if (query.isEmpty) {
          // If query is empty, emit the full project list
          // emit(DashboardOperationTrashProjects(_fullTrashProjectList));
          emit(state.copyWith(trashProjectList: _fullTrashProjectList));
        } else {
          // Filter projects where cmsProjectName contains the query
          final filteredProjects = _fullTrashProjectList.where((project) {
            return project.cmsProjectName?.toLowerCase().contains(query) ?? false;
          }).toList();

          
          emit(state.copyWith(trashProjectList: filteredProjects));
          // emit(DashboardOperationTrashProjects(filteredProjects));
        }
      } else {
        emit(state.copyWith(trashErrorMessage: 'Please load projects first by fetching all projects'));
        // emit(DashboardOperationErrorState('Please load projects first by fetching all projects.'));
      }
    }
  }
}
/* import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:website_builder/core/extensions/extensions.dart';

import '../../../../../../hive_db_provider.dart';
import '../../../../../auth/ui/auth_common.dart';
import '../../../../models/get_project_response.dart';
import '../../create_project/add_project_repo.dart';
import '../../workspace/workspace_project_bloc/workspace_bloc.dart';

part 'dashboard_operations_event.dart';
part 'dashboard_operations_state.dart';

class DashboardOperationsBloc extends Bloc<DashboardOperationsEvent, DashboardOperationsState> {
  DashboardOperationsBloc() : super(DashboardOperationsInitial()) {
    on<DashboardOperationsEvent>((event, emit) {});
    on<GetForAllProjectEvent>(_getForAllProjectEvent);
    on<GetForTrashProjectEvent>(_getForTrashProjectEvent);
    on<RestoreProjectEvent>(_restoreProjectEvent);
    on<DeleteFromAllProjectEvent>(_deleteFromAllProjectEvent);
    on<DeleteFromTrashProjectEvent>(_deleteFromTrashProjectEvent);
    on<SearchForAllProjectEvent>(_searchForAllProjectEvent);
  }

  Future<void> _getForAllProjectEvent(GetForAllProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    emit(DashboardOperationShimmerLoading());
    try {
      var data = await ProjectRepo().getWorkspaceProjects(event.workspaceId);
      if (data!.status == "success") {
        String? userId = await HiveDBService().hiveGetString("userId");
        getOnBoarding(userId, globalContext, isLoginUser: true);
        final items = data.data?.project;
        // final trashItems = data.data?.trsproject;
        emit(DashboardOperationAllProjects(items ?? []));
      } else {
        emit(DashboardOperationErrorState('Unexpected Error Occured'));
      }
    } catch (e) {
      emit(DashboardOperationErrorState('Unexpected Error Occured'));
    }
  }

  Future<void> _getForTrashProjectEvent(GetForTrashProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    emit(DashboardOperationShimmerLoading());
    try {
      var data = await ProjectRepo().getWorkspaceProjects(event.workspaceId);
      if (data!.status == "success") {
        String? userId = await HiveDBService().hiveGetString("userId");
        getOnBoarding(userId, globalContext, isLoginUser: true);
        // final items = data.data?.project;
        final trashItems = data.data?.trsproject;
        emit(DashboardOperationTrashProjects(trashItems ?? []));
      } else {
        emit(DashboardOperationErrorState('Unexpected Error Occured'));
      }
    } catch (e) {
      emit(DashboardOperationErrorState('Unexpected Error Occured'));
    }
  }

  Future<void> _restoreProjectEvent(RestoreProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    emit(DashboardOperationLoading());

    try {
      var data = await ProjectRepo().restoreTrashProjects(event.itemId);
      if (data!.status == "Success") {
        add(GetForTrashProjectEvent(event.workSpaceId));
      } else {
        emit(DashboardOperationErrorState(data.msg ?? "Unexpected Error Occured"));
      }
    } catch (e) {
      emit(DashboardOperationErrorState('Unexpected Error Occured'));
    }
  }

  Future<void> _deleteFromAllProjectEvent(DeleteFromAllProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    emit(DashboardOperationShimmerLoading());
    try {
      var data = await ProjectRepo().deleteProjects(event.itemId, event.type);
      if (data!.status == "Success") {
        add(GetForAllProjectEvent(event.workSpaceId));
      } else {
        emit(DashboardOperationErrorState('Unexpected Error Occured'));
      }
    } catch (e) {
      emit(DashboardOperationErrorState('Unexpected Error Occured'));
    }
  }

  Future<void> _deleteFromTrashProjectEvent(DeleteFromTrashProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    emit(DashboardOperationShimmerLoading());
    try {
      var data = await ProjectRepo().deleteTrashProjects(event.itemId, event.type);
      if (data!.status == "Success") {
        add(GetForTrashProjectEvent(event.workSpaceId.toInt ?? 0));
      } else {
        emit(DashboardOperationErrorState(data.msg ?? "Unexpected Error Occured"));
      }
    } catch (e) {
      emit(DashboardOperationErrorState('Unexpected Error Occured'));
    }
  }

  /* Future<void> _searchForAllProjectEvent(SearchForAllProjectEvent event, Emitter<DashboardOperationsState> emit) async {
    if (state is DashboardOperationAllProjects) {
      final previousState = state as DashboardOperationAllProjects;
      final currentState = state as DashboardOperationAllProjects;
      currentState.allProjectList;
      final query = event.searchVariable.toLowerCase().trim();

      if (query.isEmpty) {
        // if query is empty return previous data
        emit(DashboardOperationAllProjects(previousState.allProjectList));
      } else {
        // find in current state where project name is like query and emit it
        

        emit(DashboardOperationAllProjects(currentState.allProjectList));
      }
    } else {
      emit(DashboardOperationErrorState('Please load projects first by fetching all projects.'));
    }
  } */

  void _searchForAllProjectEvent(SearchForAllProjectEvent event, Emitter<DashboardOperationsState> emit) {
    if (state is DashboardOperationAllProjects) {
      final query = event.searchVariable.toLowerCase().trim();
      final previousState = state as DashboardOperationAllProjects;
      // final currentState = state as DashboardOperationAllProjects;

      if (query.isEmpty) {
        // If query is empty, emit the full project list
        emit(DashboardOperationAllProjects(previousState.allProjectList));
      } else {
        // Filter projects where cmsProjectName contains the query
        final filteredProjects = previousState.allProjectList.where((project) {
          return project.cmsProjectName?.toLowerCase().contains(query) ?? false;
        }).toList();

        emit(DashboardOperationAllProjects(filteredProjects));
      }
    } else {
      emit(DashboardOperationErrorState('Please load projects first by fetching all projects.'));
    }
  }
}
 */

/*
Worked on fixing members page. 
*/
