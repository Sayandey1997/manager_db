part of 'dashboard_operations_bloc.dart';

/* sealed class DashboardOperationsState extends Equatable {
  const DashboardOperationsState();

  @override
  List<Object> get props => [];
}

final class DashboardOperationsInitial extends DashboardOperationsState {}

class DashboardOperationShimmerLoading extends DashboardOperationsState {}

class DashboardOperationLoading extends DashboardOperationsState {}

class DashboardOperationAllProjects extends DashboardOperationsState {
  final List<Project> allProjectList;

  const DashboardOperationAllProjects(this.allProjectList);
  @override
  List<Object> get props => [allProjectList];
}

class DashboardOperationTrashProjects extends DashboardOperationsState {
  final List<Project> trashProjectList;

  const DashboardOperationTrashProjects(this.trashProjectList);
  @override
  List<Object> get props => [trashProjectList];
}

class DashboardOperationErrorState extends DashboardOperationsState {
  final String errorMessage;

  const DashboardOperationErrorState(this.errorMessage);
  @override
  List<Object> get props => [errorMessage];
}

class DashboardOperationEmptyState extends DashboardOperationsState {}
 */

class DashboardOperationsState extends Equatable {
  final bool dashboardLoading;
  final List<Project> allProjectList;
  final String dashboardErrorMessage;
  final bool trashLoading;
  final List<Project> trashProjectList;
  final String trashErrorMessage;

  const DashboardOperationsState({
    required this.dashboardLoading,
    required this.allProjectList,
    required this.dashboardErrorMessage,
    required this.trashLoading,
    required this.trashProjectList,
    required this.trashErrorMessage,
  });

  factory DashboardOperationsState.initial() {
    return DashboardOperationsState(
      dashboardLoading: false,
      allProjectList: [],
      dashboardErrorMessage: '',
      trashLoading: false,
      trashProjectList: [],
      trashErrorMessage: '',
    );
  }

  DashboardOperationsState copyWith({
    bool? dashboardLoading,
    List<Project>? allProjectList,
    String? dashboardErrorMessage,
    bool? trashLoading,
    List<Project>? trashProjectList,
    String? trashErrorMessage,
  }) {
    return DashboardOperationsState(
      dashboardLoading: dashboardLoading ?? this.dashboardLoading,
      allProjectList: allProjectList ?? this.allProjectList,
      dashboardErrorMessage: dashboardErrorMessage ?? this.dashboardErrorMessage,
      trashLoading: trashLoading ?? this.trashLoading,
      trashProjectList: trashProjectList ?? this.trashProjectList,
      trashErrorMessage: trashErrorMessage ?? this.trashErrorMessage,
    );
  }

  @override
  List<Object> get props => [
        dashboardLoading,
        allProjectList,
        dashboardErrorMessage,
        trashLoading,
        trashProjectList,
        trashErrorMessage,
      ];
}
