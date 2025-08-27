class NewWorkSpaceModel {
  String status;
  String msg;
  List<WorkSpaceData> data;

  NewWorkSpaceModel({
    required this.status,
    required this.msg,
    required this.data,
  });

  factory NewWorkSpaceModel.fromJson(Map<String, dynamic> json) {
    return NewWorkSpaceModel(
      status: json['status'] ?? '',
      msg: json['msg'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => WorkSpaceData.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class WorkSpaceData {
  String cmsWorkspaceId;
  String? loginUserId;
  String cmsWorkspaceName;
  String cmsWorkspaceType;
  String? cmsWorkspaceLogo;
  String cmsWorkspaceWebsite;
  String projectCount;
  String? createdAt;
  String? teamSize;
  String cmsDefaultWorkspace;

  WorkSpaceData({
    required this.cmsWorkspaceId,
    this.loginUserId,
    required this.cmsWorkspaceName,
    required this.cmsWorkspaceType,
    this.cmsWorkspaceLogo,
    required this.cmsWorkspaceWebsite,
    required this.projectCount,
    this.createdAt,
    this.teamSize,
    required this.cmsDefaultWorkspace,
  });

  factory WorkSpaceData.fromJson(Map<String, dynamic> json) {
    return WorkSpaceData(
      cmsWorkspaceId: json['cms_workspace_Id'] ?? '',
      loginUserId: json['login_user_Id'],
      cmsWorkspaceName: json['cms_workspace_Name'] ?? '',
      cmsWorkspaceType: json['cms_workspace_Type'] ?? '',
      cmsWorkspaceLogo: json['cms_workspace_Logo'],
      cmsWorkspaceWebsite: json['cms_workspace_Website'] ?? '',
      projectCount: json['projectCount'] ?? '0',
      createdAt: json['created_at'],
      teamSize: json['team_size'],
      cmsDefaultWorkspace: json['cms_defult_Workspace'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cms_workspace_Id': cmsWorkspaceId,
      'login_user_Id': loginUserId,
      'cms_workspace_Name': cmsWorkspaceName,
      'cms_workspace_Type': cmsWorkspaceType,
      'cms_workspace_Logo': cmsWorkspaceLogo,
      'cms_workspace_Website': cmsWorkspaceWebsite,
      'projectCount': projectCount,
      'created_at': createdAt,
      'team_size': teamSize,
      'cms_defult_Workspace': cmsDefaultWorkspace,
    };
  }
}
