import 'package:equatable/equatable.dart';


// abstract class ProjectEvent {} // Old code

abstract class ProjectEvent extends Equatable {
  const ProjectEvent();

  @override
  List<Object?> get props => [];
}

class AddProject extends ProjectEvent {
  final int workspaceId;
  final int projectId;
  final String projectName;
  final String? projectDec;
  final bool? isWelcomePopup;
  const AddProject({required this.workspaceId, required this.projectId, required this.projectName, this.projectDec, this.isWelcomePopup});
  @override
  List<Object?> get props => [workspaceId, projectId, projectName, projectDec, isWelcomePopup];
}

class FetchWorkspaceProjectDataEvent extends ProjectEvent {
  final int workspaceId;
  const FetchWorkspaceProjectDataEvent(this.workspaceId);
  @override
  List<Object?> get props => [workspaceId];
}

class FetchGeneralSetupData extends ProjectEvent {
  final int? projectId;
  const FetchGeneralSetupData({required this.projectId});
  @override
  List<Object> get props => [projectId!];
}

class FetchTrashDataEvent extends ProjectEvent {}

class EditItemEvent extends ProjectEvent {
  final int index;
  final int itemId;
  final String updatedItem;

  const EditItemEvent(this.itemId, this.updatedItem, this.index);
  @override
  List<Object?> get props => [itemId, updatedItem, index];
}

class DeleteItemEvent extends ProjectEvent {
  final int itemId;
  final int index;
  final String type;

  const DeleteItemEvent(this.itemId, this.index, this.type);
  @override
  List<Object?> get props => [itemId, index, type];
}

class DeleteTrashItemEvent extends ProjectEvent {
  final int itemId;
  final int index;
  final String type;

  const DeleteTrashItemEvent(this.itemId, this.index, this.type);
  @override
  List<Object?> get props => [itemId, index, type];
}

class RestoreTrashItemEvent extends ProjectEvent {
  final int itemId;
  final int index;

  const RestoreTrashItemEvent(this.itemId, this.index);
  @override
  List<Object?> get props => [itemId, index];
}

/// search event
class SearchEvent extends ProjectEvent {
  final String searchQuery;
  const SearchEvent(this.searchQuery);
  @override
  List<Object?> get props => [searchQuery];
}

class AddDomain extends ProjectEvent {
  final String? workspaceId;
  final String? projectId;
  final String? domainName;
  final bool? isWelcomePopup;
  const AddDomain({this.domainName, this.workspaceId, this.projectId, this.isWelcomePopup});
  @override
  List<Object?> get props => [workspaceId, projectId, domainName, isWelcomePopup];
}

// class AddProject extends ProjectEvent {
//   final int workspaceId;
//   final int projectId;
//   final String projectName;
//   final String? projectDec;
//   final bool? isWelcomePopup ;
//   AddProject({required this.workspaceId, required this.projectId, required this.projectName, this.projectDec,this.isWelcomePopup});
// }
class GeneralSettings extends ProjectEvent {
  final String? projectId;
  final String? projectName;
  final String? projectDesc;
  final String? projectSettingPlatform;
  final String? projectSettingsPrefLang;
  final String? projectSettingsType;
  final String? projectLogo;
  final String? projectFavIcon;

  const GeneralSettings(
      {this.projectLogo, this.projectFavIcon, this.projectId, this.projectName, this.projectDesc, this.projectSettingPlatform, this.projectSettingsPrefLang, this.projectSettingsType});

  @override
  List<Object?> get props => [projectId, projectName, projectDesc, projectSettingPlatform, projectSettingsPrefLang, projectSettingsType, projectLogo, projectFavIcon];
}


class GetSpecificProject extends ProjectEvent{
  final int workSpaceId;

 const GetSpecificProject(this.workSpaceId);
 @override
  List<Object?> get props => [workSpaceId];
}