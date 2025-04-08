/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'workspace_event.dart';
import 'workspace_state.dart';

class WorkspaceBloc extends Bloc<WorkspaceEvent, WorkspaceState> {
  final WorkspaceRepo? _workspaceRepo;

  WorkspaceBloc(this._workspaceRepo) : super(WorkspaceState()) {
    on<SearchSitesEvent>((event, emit) {
      emit(state.copyWith(searchQuery: event.searchQuery));
    });

    on<FetchWorkspaceProjects>(
      (event, emit) {
        emit(state.copyWith(allWorkspaceProjects: [
          WorkspaceProjectListItem(name: "My Site"),
          WorkspaceProjectListItem(name: "My Site 2"),
          WorkspaceProjectListItem(name: "New Workspace"),
          WorkspaceProjectListItem(name: "New Workspace 2"),
          WorkspaceProjectListItem(name: "E-commerce App"),
          WorkspaceProjectListItem(name: "Portfolio Website"),
          WorkspaceProjectListItem(name: "Flutter Game"),
          WorkspaceProjectListItem(name: "Flutter Game2"),
        ]));
      },
    );

    on<FetchWorkspaceEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        var data = await _workspaceRepo?.getWorkspace();
        if (data!.status == "Success") {
          final items = data.workspace;
          debugPrint('workspace items: ${items!.length}');
          emit(state.copyWith(items: items));
        } else {
          emit(WorkspaceErrorState(data.msg!));
        }
      } catch (e) {
        emit(WorkspaceErrorState("error: $e"));
      }
    });

    on<AddWorkspaceEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        var data = await _workspaceRepo?.addWorkspaces(
          event.newItem,
          event.newItemType,
          event.newItemUrl,
          event.newItemLogo,
        );
        if (data!["status"] == "Success") {
          GetCreateWorkspaceResponse dataModel =
              GetCreateWorkspaceResponse.fromJson(data);
          // debugPrint('dataModel: ${dataModel.toJson()}');
          var workspacesItem = Workspace(
            workspaceName: dataModel.data?.workspaceName,
            workspaceType: dataModel.data!.workspaceType,
            workspaceUrl: dataModel.data!.workspaceUrl,
            workspaceLogo: dataModel.data!.workspaceLogo,
          );
          // items?.insert(0, workspacesItem);
          // emit(DataLoadedState(items!));
          emit(state.copyWith(
              items: [workspacesItem, ...state.items], isLoading: false));
          
          event.nextPage;

          debugPrint('add items ${state.items.length}');
        } else {
          emit(WorkspaceErrorState(data["msg"]));
        }
      } catch (e) {
        emit(WorkspaceErrorState("error: $e"));
      }
    });
    
    on<AddDomainEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        var data = await _workspaceRepo?.addDomains(
          event.domainName,
        );
        if (data!["status"] == "Success") {
          GetCreateDomainResponse dataModel =
              GetCreateDomainResponse.fromJson(data);
          // debugPrint('dataModel: ${dataModel.toJson()}');
          var domainItem = AddDomain(
            domainName: dataModel.data?.domainName,
          );
          // items?.insert(0, workspacesItem);
          // emit(DataLoadedState(items!));
          emit(state.copyWith(
              domains: [domainItem, ...state.domains], isLoading: false));

          debugPrint('add domains ${state.items.length}');
        } else {
          emit(WorkspaceErrorState(data["msg"]));
        }
      } catch (e) {
        emit(WorkspaceErrorState("error: $e"));
      }
    });

    on<WorkspaceUpdateEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        Workspace tmp = state.items[event.index];
        state.items[event.index] = state.items[0];
        state.items[0] = tmp;
        // state.currentWorkspaceName = state.items[0].workspaceName ?? '';
      } catch (e) {
        emit(WorkspaceErrorState("error: $e"));
      }
    });
  }
}
*/
