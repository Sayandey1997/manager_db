// ignore_for_file: use_build_context_synchronously

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectEvent.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_repo.dart';
import 'package:website_builder/features/select_template/models/get_create_workspace_response.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/select_template/models/get_workspacetype_data_model.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import 'workspace_event.dart';
import 'workspace_state.dart';

class WorkspaceBloc extends Bloc<WorkspaceEvent, WorkspaceState> {
  final WorkspaceRepo _workspaceRepo = WorkspaceRepo();
  WorkspaceBloc() : super(WorkspaceState()) {
    on<FetchWorkspaceType>((event, emit) async {
      // emit(state.copyWith(isLoading: true));
      try {
        WorkspaceTypeDataModel? data = await _workspaceRepo.getWorkspaceType();
        if (data?.status.toString().toLowerCase() == "success") {
          List<String> workspaceTypeList = [];
          if (!checkEmpty(data?.data)) {
            for (Datum item in data!.data!) {
              workspaceTypeList.add(item.type ?? "");
            }
          }
          emit(state.copyWith(isLoading: false));
          emit(state.copyWith(workspaceType: workspaceTypeList));
        } else {
          emit(state.copyWith(isLoading: false));
          emit(WorkspaceErrorState(data?.msg ?? ""));
        }
      } catch (e) {
        emit(state.copyWith(isLoading: false));
        emit(WorkspaceErrorState("error: $e"));
      }
    });

    on<SearchSitesEvent>((event, emit) {
      emit(state.copyWith(searchQuery: event.searchQuery));
    });

    on<FetchWorkspaceEvent>((event, emit) async {
      print('Detect');
      emit(state.copyWith(isLoading: true));
      try {
        // EasyLoading.show();
        GetWorkspaceResponse? data = await _workspaceRepo.getWorkspace();
        if (data?.status.toString().toLowerCase() == "success") {
          print('Detect222');
          int currentWorkspaceId = int.tryParse(await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0') ?? 0;
          // EasyLoading.dismiss();
          print('Detect333');

          final items = data?.workspace;
          print('Detect444');

          if (currentWorkspaceId != 0 && items != null) {
            print('Detect555');

            List<Workspace> list = List.from(items);
            // Try to find the workspace without falling back to blank Workspace
            final Workspace? selectedItem = list.firstWhereOrNull(
              (element) => element.workspaceId == currentWorkspaceId,
            );

            if (selectedItem != null) {
              list.removeWhere((element) => element.workspaceId == currentWorkspaceId);
              list.insert(0, selectedItem);
              if (event.needFetchProject) {
                GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
                projectBloc.add(FetchWorkspaceProjectDataEvent(currentWorkspaceId));
              }
          print('How many times');
              emit(state.copyWith(items: list, isLoading: false));
            } else {
              // Fallback if currentWorkspaceId is invalid
              final fallbackId = int.tryParse((items.first.workspaceId ?? '').toString()) ?? 0;
              await HiveDBService().hiveSetString(HiveConstants.currentWorkspaceId, fallbackId.toString());

              GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
              projectBloc.add(FetchWorkspaceProjectDataEvent(fallbackId));

              emit(state.copyWith(items: items, isLoading: false));
            }
          } else {
            // When currentWorkspaceId is 0 or workspace list is invalid
            if (currentWorkspaceId == 0 && !checkEmpty(items) && !checkEmpty(items?.first.workspaceId)) {
              Workspace? defaultWorkSpace;
              for (Workspace element in data?.workspace ?? []) {
                if (element.defaultWorkspace == 1) {
                  defaultWorkSpace = element;
                }
              }
              int fallbackId = !checkEmpty(defaultWorkSpace?.workspaceId)
                  ? defaultWorkSpace?.workspaceId ?? int.tryParse((items?.first.workspaceId ?? "").toString()) ?? 0
                  : int.tryParse((items?.first.workspaceId ?? "").toString()) ?? 0;
              await HiveDBService().hiveSetString(HiveConstants.currentWorkspaceId, fallbackId.toString());
              GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
              projectBloc.add(FetchWorkspaceProjectDataEvent(fallbackId));
            }
            emit(state.copyWith(items: items, isLoading: false));
          }
        } else {
          // EasyLoading.dismiss();
          emit(WorkspaceErrorState(data?.msg ?? ""));
        }
      } catch (e) {
        print("FetchWorkspaceEvent error:: $e");
        // EasyLoading.dismiss();
        emit(WorkspaceErrorState("FetchWorkspaceEvent error: $e"));
      }
    });

    on<AddWorkspaceEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        // EasyLoading.show();
        var data = await _workspaceRepo.addWorkspaces(
          event.newItem,
          event.newItemType,
          event.newItemUrl,
          event.newItemLogo,
        );
        GetCreateWorkspaceResponse dataModel = GetCreateWorkspaceResponse.fromMap(data ?? {});
        if (dataModel.status.toString().toLowerCase() == "success") {
          // EasyLoading.dismiss();
          Navigator.of(globalContext, rootNavigator: true).popUntil((route) => route.isFirst);
          await HiveDBService().hiveSetString(HiveConstants.currentWorkspaceId, (dataModel.data?.cmsWorkspaceId.toString()) ?? '0');
         /*  var workspacesItem = Workspace(
            workspaceId: dataModel.data?.cmsWorkspaceId ?? 0,
            workspaceName: dataModel.data?.cmsWorkspaceName,
            workspaceType: dataModel.data!.cmsWorkspaceType,
            workspaceUrl: dataModel.data!.cmsWorkspaceWebsite,
            workspaceLogo: dataModel.data!.cmsWorkspaceLogo,
            workspaceProjectCount: dataModel.data!.projectCount ?? 0,
          ); */
          GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
          projectBloc.add(FetchWorkspaceProjectDataEvent(dataModel.data?.cmsWorkspaceId ?? 0));
            /* emit(state.copyWith(isLoading: false));
          emit(state.copyWith(items: [workspacesItem, ...state.items], isLoading: false)); */
          add(FetchWorkspaceEvent());

          if (event.needOnBoardingCall) {
            await Future.delayed(Duration(seconds: 0)).then((value) {
              WorkspaceBloc workspaceBloc = BlocProvider.of<WorkspaceBloc>(globalContext);
              DashboardOperationsBloc dashBoardBloc = BlocProvider.of<DashboardOperationsBloc>(globalContext);
              workspaceBloc.add(WorkspaceUpdateEvent(dataModel.data?.cmsWorkspaceId ?? 0));
              dashBoardBloc.add(GetForAllProjectEvent(dataModel.data?.cmsWorkspaceId ?? 0));
              dashBoardBloc.add(GetForTrashProjectEvent(dataModel.data?.cmsWorkspaceId ?? 0));
            });
          }

          if (event.needOnBoardingCall) {
            String? userId = await HiveDBService().hiveGetString("userId");
            getOnBoarding(userId, globalContext, isLoginUser: true);
          } else {
            Navigator.of(globalContext, rootNavigator: true).popUntil((route) => route.isFirst);
          }
        } else {        
          emit(state.copyWith(isLoading: false));
          // emit(WorkspaceErrorState(dataModel.msg ?? ""));
        }
      } catch (e) {
        // EasyLoading.dismiss();
        emit(WorkspaceErrorState("error: $e"));
      }
    });

    on<UpdateWorkspaceEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        // EasyLoading.show();
        var data = await _workspaceRepo.editWorkspaces(
          event.workspaceId,
          event.newItem,
          event.newItemType,
          event.newItemUrl,
          event.newItemLogo,
        );
        GetCreateWorkspaceResponse dataModel = GetCreateWorkspaceResponse.fromMap(data ?? {});
        if (dataModel.status.toString().toLowerCase() == "success") {
          // call FetchWorkspaceEvent
          // WorkspaceBloc workspaceBloc = BlocProvider.of<WorkspaceBloc>(globalContext);
          // workspaceBloc.add(FetchWorkspaceEvent());
          // EasyLoading.dismiss();

          Navigator.of(globalContext, rootNavigator: true).popUntil((route) => route.isFirst);
          await HiveDBService().hiveSetString(HiveConstants.currentWorkspaceId, (dataModel.data?.cmsWorkspaceId.toString()) ?? '0');
          /* var workspacesItem = Workspace(
            workspaceId: dataModel.data?.cmsWorkspaceId ?? 0,
            workspaceName: dataModel.data?.cmsWorkspaceName,
            workspaceType: dataModel.data?.cmsWorkspaceType,
            workspaceUrl: dataModel.data?.cmsWorkspaceWebsite,
            workspaceLogo: dataModel.data?.cmsWorkspaceLogo,
            workspaceProjectCount: dataModel.data?.projectCount ?? 0,
          ); */
          GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
          projectBloc.add(FetchWorkspaceProjectDataEvent(dataModel.data?.cmsWorkspaceId ?? 0));
          // emit(state.copyWith(items: [workspacesItem, ...state.items], isLoading: false));
          // add(FetchWorkspaceType());
          add(FetchWorkspaceEvent());
          if (event.needOnBoardingCall) {
            String? userId = await HiveDBService().hiveGetString("userId");
            getOnBoarding(userId, globalContext, isLoginUser: true);
          } else {
            Navigator.of(globalContext, rootNavigator: true).popUntil((route) => route.isFirst);
          }
        } else {
          // EasyLoading.dismiss();
          showToastMessage(globalContext, false, "${dataModel.msg}");
          // emit(WorkspaceErrorState(dataModel.msg ?? ""));
        }
      } catch (e) {
        // EasyLoading.dismiss();
         showToastMessage(globalContext, false, "$e");
        emit(WorkspaceErrorState("error: $e"));
      }
    });

    on<DeleteWorkspaceEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        // EasyLoading.show();
        var data = await _workspaceRepo.deleteWorkspaces(event.workspaceId);
        GetCreateWorkspaceResponse dataModel = GetCreateWorkspaceResponse.fromMap(data ?? {});
        WorkspaceBloc workspaceBloc = BlocProvider.of<WorkspaceBloc>(globalContext);
        workspaceBloc.add(FetchWorkspaceEvent());

        await HiveDBService().hiveSetString(HiveConstants.currentWorkspaceId, (dataModel.data?.cmsWorkspaceId.toString()) ?? '0');
        GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
        projectBloc.add(FetchWorkspaceProjectDataEvent(dataModel.data?.cmsWorkspaceId ?? 0));
        emit(state.copyWith(items: [...state.items], isLoading: false));
      } catch (e) {
        emit(WorkspaceErrorState("error: $e"));
      } finally {
        // EasyLoading.dismiss();
      }
    });

    on<WorkspaceUpdateEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        if (state.items.isNotEmpty) {
          List<Workspace> list = List.from(state.items);
          final Workspace selectedItem = list.firstWhere(
            (element) => element.workspaceId == event.workspaceId,
          );
          list.removeWhere((element) => element.workspaceId == event.workspaceId);
          // list.insert(0, selectedItem);
          emit(state.copyWith(items: list, isLoading: false));
        } else {
          // emit(WorkspaceErrorState("No workspace found"));
        }
      } catch (e) {
        emit(WorkspaceErrorState("error: $e"));
      }
    });

    ///editWorkspace
    on<EditWorkspaceEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        // EasyLoading.show();
        var data = await _workspaceRepo.editWorkspaces2x(
            setAsDefault: event.setAsDefault,
            workspaceId: event.workspaceId,
            workspaceName: event.workspaceName,
            workspaceType: event.workspaceType,
            workspaceLogo: event.workspaceLogo,
            workspaceAddress: event.workspaceAddress,
            workspaceContactNumber: event.workspaceContactNumber,
            workspaceEmail: event.workspaceEmail,
            workspaceGstNumber: event.workspaceGstNumber,
            workspaceWebsite: event.workspaceWebsite,
            workspaceNotes: event.workspaceNotes);

        if (data != null && data['status']?.toString().toLowerCase() == "success") {
          // EasyLoading.dismiss();
          if (state.items.isNotEmpty) {
            List<Workspace> updatedItems = List.from(state.items);
            final index = updatedItems.indexWhere((w) => w.workspaceId == event.workspaceId);

            if (index != -1) {
              updatedItems[index] = updatedItems[index].copyWith(
                workspaceName: event.workspaceName,
                workspaceLogo: event.workspaceLogo,
                defaultWorkspace: event.setAsDefault,
              );

              emit(state.copyWith(
                items: updatedItems,
                isLoading: false,
              ));

              //showToastMessage(globalContext, true, "Workspace updated successfully");
            }
          }
        } else {
          // EasyLoading.dismiss();
           emit(state.copyWith(isLoading: false));
          // showToastMessage(globalContext, false, data?['msg']);
          // emit(WorkspaceErrorState(data?['msg'] ?? "Failed to update workspace"));
        }
      } catch (e) {
        // EasyLoading.dismiss();
        emit(WorkspaceErrorState("Error updating workspace: $e"));
      }
    });
  }
}
