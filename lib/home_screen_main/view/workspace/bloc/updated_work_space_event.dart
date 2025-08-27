part of 'updated_work_space_bloc.dart';

sealed class UpdatedWorkSpaceEvent extends Equatable {
  const UpdatedWorkSpaceEvent();

  @override
  List<Object> get props => [];
}

class UpdatedWorkSpaceGetEvent extends UpdatedWorkSpaceEvent {
  final int cmsprojectId;
  final int cmsWorkspaceId;

  const UpdatedWorkSpaceGetEvent({required this.cmsprojectId, required this.cmsWorkspaceId});
  @override
  List<Object> get props => [cmsWorkspaceId, cmsWorkspaceId];
}

class UpdatedWorkSpacePostEvent extends UpdatedWorkSpaceEvent {
  final String cmsWorkspaceAddress;
  final String cmsWorkspaceContactNumber;
  final String cmsWorkspaceEmail;
  final String cmsWorkspaceGstNumber;
  final String cmsWorkspaceId;
  final String cmsWorkspaceLogo;
  final String cmsWorkspaceName;
  final String cmsWorkspaceNotes;
  final String cmsWorkspaceType;
  final String cmsWorkspaceWebsite;
  final String setWorkspaceDefault;

  const UpdatedWorkSpacePostEvent({
    required this.cmsWorkspaceAddress,
    required this.cmsWorkspaceContactNumber,
    required this.cmsWorkspaceEmail,
    required this.cmsWorkspaceGstNumber,
    required this.cmsWorkspaceId,
    required this.cmsWorkspaceLogo,
    required this.cmsWorkspaceName,
    required this.cmsWorkspaceNotes,
    required this.cmsWorkspaceType,
    required this.cmsWorkspaceWebsite,
    required this.setWorkspaceDefault,
  });

  @override
  List<Object> get props => [
        cmsWorkspaceAddress,
        cmsWorkspaceContactNumber,
        cmsWorkspaceEmail,
        cmsWorkspaceGstNumber,
        cmsWorkspaceId,
        cmsWorkspaceLogo,
        cmsWorkspaceName,
        cmsWorkspaceNotes,
        cmsWorkspaceType,
        cmsWorkspaceWebsite,
        setWorkspaceDefault,
      ];
}

class UpdatedWorkSpaceUpdateEvent extends UpdatedWorkSpaceEvent{}
/*

{
  "inputData": {
    "cms_workspace_address": null,
    "cms_workspace_contactNumber": null,
    "cms_workspace_email": null,
    "cms_workspace_gstNumber": null,
    "cms_workspace_id": 138,
    "cms_workspace_logo": "https://filecdn.dinetest.com/cms/branding/163/1038/download.jpeg",
    "cms_workspace_name": "nnnfff",
    "cms_workspace_notes": null,
    "cms_workspace_type": "Agency",
    "cms_workspace_website": "google.com",
    "set_workspace_default": 1
  }
}

*/
