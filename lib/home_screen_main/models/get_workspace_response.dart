/* class GetWorkspaceResponse {
  GetWorkspaceResponse({
    this.status,
    this.msg,
    this.workspace,
   });

  final String? status;
  final String? msg;
  final List<Workspace>? workspace;

  GetWorkspaceResponse copyWith({
    String? status,
    String? msg,
    List<Workspace>? workspace,
    List<Workspace>? trsworkspace,
  }) {
    return GetWorkspaceResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      workspace: workspace ?? this.workspace,
     );
  }

  factory GetWorkspaceResponse.fromJson(Map<String, dynamic> json){
    return GetWorkspaceResponse(
      status: json["status"],
      msg: json["msg"],
      workspace: json["data"] == null ? [] : List<Workspace>.from(json["data"]!.map((x) => Workspace.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": workspace!.map((x) => x.toJson()).toList(),
  };

  @override
  String toString(){
    return "$status, $msg, $workspace, ";
  }
}

class Workspace {
  String? workspaceName;
  String? workspaceType;
  String? workspaceUrl;
  String? workspaceLogo;
  int? workspaceProjectCount;
  int? workspaceId;

  Workspace({
    this.workspaceName,
    this.workspaceType,
    this.workspaceUrl,
    this.workspaceLogo,
    this.workspaceProjectCount,
    this.workspaceId,
  });
  Workspace copyWith({
    int? workspaceId,
    String? workspaceName,
    String? workspaceType,
    String? workspaceUrl,
    String? workspaceLogo,
    int? workspaceProjectCount,
  }) {
    return Workspace(
      workspaceId: workspaceId ?? this.workspaceId,
      workspaceName: workspaceName ?? this.workspaceName,
      workspaceType: workspaceType ?? this.workspaceType,
      workspaceUrl: workspaceUrl ?? this.workspaceUrl,
      workspaceLogo: workspaceLogo ?? this.workspaceLogo,
      workspaceProjectCount: workspaceProjectCount ?? this.workspaceProjectCount,
    );
  }

  factory Workspace.fromJson(Map<String, dynamic> json) => Workspace(
    workspaceName: json["cms_workspace_Name"],
    workspaceType: json["cms_workspace_Type"],
    workspaceUrl: json["cms_workspace_Website"],
    workspaceLogo: json["cms_workspace_Logo"],
    workspaceProjectCount:int.tryParse( json["projectCount"])??0,
    workspaceId: int.tryParse(json["cms_workspace_Id"])??0,
  );

  Map<String, dynamic> toJson() => {
    "cms_workspace_name": workspaceName,
    "cms_workspace_type": workspaceType,
    "cms_workspace_Website": workspaceUrl,
    "cms_workspace_logo": workspaceLogo,
    "projectCount": workspaceProjectCount,
    "cms_workspace_Id": workspaceId,
  };
} */

class GetWorkspaceResponse {
  GetWorkspaceResponse({
    this.status,
    this.msg,
    this.workspace,
  });

  final String? status;
  final String? msg;
  final List<Workspace>? workspace;

  GetWorkspaceResponse copyWith({
    String? status,
    String? msg,
    List<Workspace>? workspace,
  }) {
    return GetWorkspaceResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      workspace: workspace ?? this.workspace,
    );
  }

  factory GetWorkspaceResponse.fromJson(Map<String, dynamic> json) {
    return GetWorkspaceResponse(
      status: json["status"],
      msg: json["msg"],
      workspace: json["data"] == null ? [] : List<Workspace>.from(json["data"].map((x) => Workspace.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
        "data": workspace?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$status, $msg, $workspace";
  }
}

/*
class Workspace {
  String? workspaceName;
  String? workspaceType;
  String? workspaceUrl;
  String? workspaceLogo;
  int? workspaceProjectCount;
  int? workspaceId;
  String? loginUserId;
  String? createdAt;
  int? teamSize;
  int? isDefaultWorkspace;

  Workspace({
    this.workspaceName,
    this.workspaceType,
    this.workspaceUrl,
    this.workspaceLogo,
    this.workspaceProjectCount,
    this.workspaceId,
    this.loginUserId,
    this.createdAt,
    this.teamSize,
    this.isDefaultWorkspace,
  });

  Workspace copyWith({
    int? workspaceId,
    String? workspaceName,
    String? workspaceType,
    String? workspaceUrl,
    String? workspaceLogo,
    int? workspaceProjectCount,
    String? loginUserId,
    String? createdAt,
    int? teamSize,
    int? isDefaultWorkspace,
  }) {
    return Workspace(
      workspaceId: workspaceId ?? this.workspaceId,
      workspaceName: workspaceName ?? this.workspaceName,
      workspaceType: workspaceType ?? this.workspaceType,
      workspaceUrl: workspaceUrl ?? this.workspaceUrl,
      workspaceLogo: workspaceLogo ?? this.workspaceLogo,
      workspaceProjectCount: workspaceProjectCount ?? this.workspaceProjectCount,
      loginUserId: loginUserId ?? this.loginUserId,
      createdAt: createdAt ?? this.createdAt,
      teamSize: teamSize ?? this.teamSize,
      isDefaultWorkspace: isDefaultWorkspace ?? this.isDefaultWorkspace,
    );
  }

  factory Workspace.fromJson(Map<String, dynamic> json) => Workspace(
    workspaceName: json["cms_workspace_Name"],
    workspaceType: json["cms_workspace_Type"],
    workspaceUrl: json["cms_workspace_Website"],
    workspaceLogo: json["cms_workspace_Logo"],
    workspaceProjectCount: int.tryParse(json["projectCount"] ?? '0'),
    workspaceId: int.tryParse(json["cms_workspace_Id"] ?? '0'),
    loginUserId: json["login_user_Id"],
    createdAt: json["created_at"],
    teamSize: int.tryParse(json["team_size"] ?? '0'),
    isDefaultWorkspace: int.tryParse(json["cms_defult_Workspace"] ?? '0'),
  );

  Map<String, dynamic> toJson() => {
    "cms_workspace_Name": workspaceName,
    "cms_workspace_Type": workspaceType,
    "cms_workspace_Website": workspaceUrl,
    "cms_workspace_Logo": workspaceLogo,
    "projectCount": workspaceProjectCount?.toString(),
    "cms_workspace_Id": workspaceId?.toString(),
    "login_user_Id": loginUserId,
    "created_at": createdAt,
    "team_size": teamSize?.toString(),
    "cms_defult_Workspace": isDefaultWorkspace?.toString(),
  };
}
*/
class Workspace {
  String? workspaceName;
  String? workspaceType;
  String? workspaceUrl;
  String? workspaceLogo;
  int workspaceProjectCount;
  int workspaceId;
  String? loginUserId;
  String? createdAt;
  int teamSize;
  int defaultWorkspace;

  Workspace({
    this.workspaceName,
    this.workspaceType,
    this.workspaceUrl,
    this.workspaceLogo,
    this.workspaceProjectCount = 0,
    this.workspaceId = 0,
    this.loginUserId,
    this.createdAt,
    this.teamSize = 0,
    this.defaultWorkspace = 0,
  });

  Workspace copyWith({
    String? workspaceName,
    String? workspaceType,
    String? workspaceUrl,
    String? workspaceLogo,
    int? workspaceProjectCount,
    int? workspaceId,
    String? loginUserId,
    String? createdAt,
    int? teamSize,
    int? defaultWorkspace,
  }) {
    return Workspace(
      workspaceName: workspaceName ?? this.workspaceName,
      workspaceType: workspaceType ?? this.workspaceType,
      workspaceUrl: workspaceUrl ?? this.workspaceUrl,
      workspaceLogo: workspaceLogo ?? this.workspaceLogo,
      workspaceProjectCount: workspaceProjectCount ?? this.workspaceProjectCount,
      workspaceId: workspaceId ?? this.workspaceId,
      loginUserId: loginUserId ?? this.loginUserId,
      createdAt: createdAt ?? this.createdAt,
      teamSize: teamSize ?? this.teamSize,
      defaultWorkspace: defaultWorkspace ?? this.defaultWorkspace,
    );
  }

  factory Workspace.fromJson(Map<String, dynamic> json) => Workspace(
        workspaceName: json["cms_workspace_Name"],
        workspaceType: json["cms_workspace_Type"],
        workspaceUrl: json["cms_workspace_Website"],
         workspaceLogo: json["cms_workspace_Logo"],
        workspaceProjectCount: int.tryParse(json["projectCount"] ?? '') ?? 0,
        workspaceId: int.tryParse(json["cms_workspace_Id"] ?? '') ?? 0,
        loginUserId: json["login_user_Id"],
        createdAt: json["created_at"],
        teamSize: int.tryParse(json["team_size"] ?? '') ?? 0,
        defaultWorkspace: int.tryParse(json["cms_defult_Workspace"] ?? '') ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "cms_workspace_Name": workspaceName,
        "cms_workspace_Type": workspaceType,
        "cms_workspace_Website": workspaceUrl,
        "cms_workspace_Logo": workspaceLogo,
        "projectCount": workspaceProjectCount.toString(),
        "cms_workspace_Id": workspaceId.toString(),
        "login_user_Id": loginUserId,
        "created_at": createdAt,
        "team_size": teamSize.toString(),
        "cms_defult_Workspace": defaultWorkspace.toString(),
      };
}

// Optional utility class if you're categorizing workspace lists
class WorkspaceListPair {
  final List<Workspace> activeWorkspaces;
  final List<Workspace> trashWorkspaces;

  WorkspaceListPair({
    required this.activeWorkspaces,
    required this.trashWorkspaces,
  });
}