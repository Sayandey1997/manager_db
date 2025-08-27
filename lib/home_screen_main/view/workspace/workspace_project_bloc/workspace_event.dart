import 'package:equatable/equatable.dart';

abstract class WorkspaceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class FetchWorkspaceType extends WorkspaceEvent {}

class FetchWorkspaceProjects extends WorkspaceEvent {}

class SearchSitesEvent extends WorkspaceEvent {
  final String searchQuery;

  SearchSitesEvent(this.searchQuery);
}

class FetchWorkspaceEvent extends WorkspaceEvent {
  final bool needFetchProject ;
   FetchWorkspaceEvent({this.needFetchProject=true});
}

class AddWorkspaceEvent extends WorkspaceEvent {
  final String newItem;
  final String newItemUrl;
  final String newItemLogo;
  final String newItemType;
  final Function? nextPage;
  final bool needOnBoardingCall;

  AddWorkspaceEvent(
    this.newItem,
    this.newItemType,
    this.newItemLogo,
    this.newItemUrl,
    this.nextPage,
      {
    this.needOnBoardingCall=false
  });
  @override
  List<Object?> get props => [
        newItem,
        newItemType,
        newItemLogo,
        newItemUrl,
        nextPage,
    needOnBoardingCall
      ];
}
class UpdateWorkspaceEvent extends WorkspaceEvent {
  final String workspaceId;
  final String newItem;
  final String newItemUrl;
  final String newItemLogo;
  final String newItemType;
  final Function? nextPage;
  final bool needOnBoardingCall;

  UpdateWorkspaceEvent(
    this.workspaceId,
    this.newItem,
    this.newItemType,
    this.newItemLogo,
    this.newItemUrl,
    this.nextPage,
      {
    this.needOnBoardingCall=false
  });
  @override
  List<Object?> get props => [
        newItem,
        newItemType,
        newItemLogo,
        newItemUrl,
        nextPage,
    needOnBoardingCall
      ];
}

class WorkspaceUpdateEvent extends WorkspaceEvent {
  final int workspaceId;
  WorkspaceUpdateEvent(
    this.workspaceId,
  );
  @override
  List<Object> get props => [workspaceId];
}

class DeleteWorkspaceEvent extends WorkspaceEvent {
  final int workspaceId;
  DeleteWorkspaceEvent(
    this.workspaceId,
  );
  @override
  List<Object> get props => [workspaceId];
}

class EditWorkspaceEvent extends WorkspaceEvent{
  final int setAsDefault;
  final int workspaceId;
  final String workspaceName;
  String? workspaceType;
  final String workspaceLogo;
  String? workspaceAddress;
  String? workspaceContactNumber;
  String? workspaceEmail;
  String? workspaceGstNumber;
  String? workspaceWebsite;
  String? workspaceNotes;

  EditWorkspaceEvent({
    required this.setAsDefault,
    required this.workspaceId,
    required this.workspaceName,
    this.workspaceType,
    required this.workspaceLogo,
    this.workspaceAddress,
    this.workspaceContactNumber,
    this.workspaceEmail,
    this.workspaceGstNumber,
    this.workspaceWebsite,
    this.workspaceNotes,
});

  @override
  List<Object?> get props => [
    setAsDefault,
    workspaceId,
    workspaceName,
    workspaceType,
    workspaceLogo,
    workspaceAddress,
    workspaceContactNumber,
    workspaceEmail,
    workspaceGstNumber,
    workspaceWebsite,
    workspaceNotes,
  ];
}


/*

class EditWorkspaceEvent extends WorkspaceEvent {
  final int setAsDefault;
  final int workspaceId;
  final String workspaceName;
  final String? workspaceType;
  final String workspaceLogo;
  final String? workspaceAddress;
  final String? workspaceContactNumber;
  final String? workspaceEmail;
  final String? workspaceGstNumber;
  final String? workspaceWebsite;
  final String? workspaceNotes;

  EditWorkspaceEvent({
    required this.setAsDefault,
    required this.workspaceId,
    required this.workspaceName,
    this.workspaceType,
    required this.workspaceLogo,
    this.workspaceAddress,
    this.workspaceContactNumber,
    this.workspaceEmail,
    this.workspaceGstNumber,
    this.workspaceWebsite,
    this.workspaceNotes,
  });

  EditWorkspaceEvent copyWith({
    int? setAsDefault,
    int? workspaceId,
    String? workspaceName,
    String? workspaceType,
    String? workspaceLogo,
    String? workspaceAddress,
    String? workspaceContactNumber,
    String? workspaceEmail,
    String? workspaceGstNumber,
    String? workspaceWebsite,
    String? workspaceNotes,
  }) {
    return EditWorkspaceEvent(
      setAsDefault: setAsDefault ?? this.setAsDefault,
      workspaceId: workspaceId ?? this.workspaceId,
      workspaceName: workspaceName ?? this.workspaceName,
      workspaceType: workspaceType ?? this.workspaceType,
      workspaceLogo: workspaceLogo ?? this.workspaceLogo,
      workspaceAddress: workspaceAddress ?? this.workspaceAddress,
      workspaceContactNumber: workspaceContactNumber ?? this.workspaceContactNumber,
      workspaceEmail: workspaceEmail ?? this.workspaceEmail,
      workspaceGstNumber: workspaceGstNumber ?? this.workspaceGstNumber,
      workspaceWebsite: workspaceWebsite ?? this.workspaceWebsite,
      workspaceNotes: workspaceNotes ?? this.workspaceNotes,
    );
  }

  @override
  List<Object?> get props => [
        setAsDefault,
        workspaceId,
        workspaceName,
        workspaceType,
        workspaceLogo,
        workspaceAddress,
        workspaceContactNumber,
        workspaceEmail,
        workspaceGstNumber,
        workspaceWebsite,
        workspaceNotes,
      ];
}


*/