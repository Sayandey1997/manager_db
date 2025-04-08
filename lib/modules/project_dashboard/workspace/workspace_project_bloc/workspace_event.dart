import 'package:equatable/equatable.dart';

abstract class WorkspaceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchWorkspaceProjects extends WorkspaceEvent {}

class SearchSitesEvent extends WorkspaceEvent {
  final String searchQuery;

  SearchSitesEvent(this.searchQuery);
}

class FetchWorkspaceEvent extends WorkspaceEvent {}

class AddWorkspaceEvent extends WorkspaceEvent {
  final String newItem;
  final String newItemUrl;
  final String newItemLogo;
  final String newItemType;
  final Function? nextPage;

  AddWorkspaceEvent(
    this.newItem,
    this.newItemType,
    this.newItemLogo,
    this.newItemUrl,
    this.nextPage,
  );
  @override
  List<Object?> get props => [
        newItem,
        newItemType,
        newItemLogo,
        newItemUrl,
        nextPage,
      ];
}

class AddDomainEvent extends WorkspaceEvent {
  final String domainName;

  AddDomainEvent(
    this.domainName,
  );
}

class WorkspaceUpdateEvent extends WorkspaceEvent {
  final int index;
  WorkspaceUpdateEvent(
    this.index,
  );
  @override
  List<Object> get props => [index];
}
