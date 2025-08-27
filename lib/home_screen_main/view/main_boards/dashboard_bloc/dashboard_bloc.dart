import 'package:flutter_bloc/flutter_bloc.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DefaultState()) {
    on<ShowDefaultEvent>((event, emit) => emit(DefaultState(
      comingFromProjects: event.comingFromProjects,
    )));
    on<ShowAccountSettingsEvent>((event, emit) => emit(AccountSettingsState(
      comingFromProjects: event.comingFromProjects,
      projectId: event.projectId,
      pageId: event.pageId,
    )));
    on<ShowWorkspaceEvent>((event, emit) => emit(WorkspaceSettingsState()));
    on<NavigateToGeneralSetupEvent>((event, emit) => emit(GeneralSetupState(event.projectId)));
    on<NavigateToEditorViewEvent>((event, emit) => emit(
      EditorViewState(projectId: event.projectId, pageId: event.pageId),
    ));

  }
}