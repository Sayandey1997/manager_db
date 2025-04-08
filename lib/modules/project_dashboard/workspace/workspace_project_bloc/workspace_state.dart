/*
import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/models/get_domain_response.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';

class WorkspaceProjectListItem {
  final String name;
  final bool isLast;

  WorkspaceProjectListItem({required this.name, this.isLast = false});
}

class WorkspaceState extends Equatable {
  final List<Workspace> items;
  final String currentWorkspaceName;
  final List<AddDomain> domains;
  final bool isLoading;
  final String? searchQuery;
  final List<WorkspaceProjectListItem> allWorkspaceProjects;
  const WorkspaceState(
      {this.items = const [],
      this.currentWorkspaceName = 'D D',
      this.domains = const [],
      this.isLoading = false,
      this.searchQuery,
       this.allWorkspaceProjects=const []});

  List<WorkspaceProjectListItem> get searchList {
    if (searchQuery == null || searchQuery!.isEmpty) {
      return allWorkspaceProjects;
    } else {
      return allWorkspaceProjects
          .where((item) =>
              item.name
                  .toLowerCase()
                  .contains(searchQuery!.toLowerCase()) ||
              item.name
                  .toString()
                  .toLowerCase()
                  .contains(searchQuery!.toLowerCase()))
          .toList();
    }
  }

  @override
  List<Object?> get props => [items, domains, isLoading, searchQuery, allWorkspaceProjects];
  WorkspaceState copyWith({
    List<Workspace>? items,
    String ? currentWorkspaceName,
    List<AddDomain>? domains,
    bool? isLoading,
    String? searchQuery,
    List<WorkspaceProjectListItem>?allWorkspaceProjects,
  }) {
    return WorkspaceState(
      items: items ?? this.items,
      currentWorkspaceName: currentWorkspaceName ?? this.currentWorkspaceName,
      domains: domains ?? this.domains,
      allWorkspaceProjects:allWorkspaceProjects??this. allWorkspaceProjects,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class WorkspaceErrorState extends WorkspaceState {
  final String error;

  WorkspaceErrorState(this.error);
}
*/
