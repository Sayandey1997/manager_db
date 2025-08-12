abstract class DashboardState {}

class DefaultState extends DashboardState {
  final bool? comingFromProjects;
  DefaultState({this.comingFromProjects});
}
class AccountSettingsState extends DashboardState {
  bool? comingFromProjects;
  final int? projectId;
  final int? pageId;
  AccountSettingsState({this.comingFromProjects, this.projectId, this.pageId});
}
class WorkspaceSettingsState extends DashboardState {}
class GeneralSetupState extends DashboardState {
  final int projectId;

  GeneralSetupState(this.projectId);
}
class EditorViewState extends DashboardState {
  final int projectId;
  final int pageId;

  EditorViewState({required this.projectId, required this.pageId});
}

// class WorkspaceState extends DashboardState {}