import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';

class WorkspaceState extends Equatable {
  final List<Workspace> items;
  final String currentWorkspaceName;
  final bool isLoading;
  final String? searchQuery;
  final List<String>? workspaceType;
  const WorkspaceState({
    this.items = const [],
    this.workspaceType,
    this.currentWorkspaceName = 'D D',
    this.isLoading = false,
    this.searchQuery,
  });

  // @override
  // List<Object?> get props => [items, currentWorkspaceName, isLoading, searchQuery, workspaceType];
  @override
List<Object?> get props => [
  DeepCollectionEquality().hash(items),
  currentWorkspaceName,
  isLoading,
  searchQuery,
  DeepCollectionEquality().hash(workspaceType),
];

  WorkspaceState copyWith({List<Workspace>? items, String? currentWorkspaceName, bool? isLoading, String? searchQuery, List<String>? workspaceType}) {
    return WorkspaceState(
        items: items ?? this.items,
        currentWorkspaceName: currentWorkspaceName ?? this.currentWorkspaceName,
        isLoading: isLoading ?? this.isLoading,
        searchQuery: searchQuery ?? this.searchQuery,
        workspaceType: workspaceType ?? this.workspaceType);
  }
}

class WorkspaceErrorState extends WorkspaceState {
  final String error;

  const WorkspaceErrorState(this.error);

  @override
  List<Object?> get props => [error];
}


/*
class WorkspaceErrorState extends WorkspaceState {
  final String error;

  const WorkspaceErrorState(this.error, {
    List<Workspace> items = const [],
    String currentWorkspaceName = 'D D',
    bool isLoading = false,
    String? searchQuery,
    List<String>? workspaceType,
  }) : super(
          items: items,
          currentWorkspaceName: currentWorkspaceName,
          isLoading: isLoading,
          searchQuery: searchQuery,
          workspaceType: workspaceType,
        );

  @override
  List<Object?> get props => super.props + [error];
}
*/