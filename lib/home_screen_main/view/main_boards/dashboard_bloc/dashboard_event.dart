abstract class DashboardEvent {}

class ShowDefaultEvent extends DashboardEvent {
  final bool? comingFromProjects;
  ShowDefaultEvent({this.comingFromProjects});
}
class ShowAccountSettingsEvent extends DashboardEvent {
  final bool? comingFromProjects;
  final int? projectId;
  final int? pageId;
  ShowAccountSettingsEvent({this.comingFromProjects, this.projectId, this.pageId});
}
class ShowWorkspaceEvent extends DashboardEvent {}
class NavigateToGeneralSetupEvent extends DashboardEvent {
  final int projectId;

  NavigateToGeneralSetupEvent(this.projectId);
}
class NavigateToEditorViewEvent extends DashboardEvent {
  final int projectId;
  final int pageId;

  NavigateToEditorViewEvent({required this.projectId, required this.pageId});
}
