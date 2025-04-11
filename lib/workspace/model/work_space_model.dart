import 'dart:convert';

WorkSpaceModel workSpaceModelFromJson(String str) => WorkSpaceModel.fromJson(json.decode(str));

String workSpaceModelToJson(WorkSpaceModel data) => json.encode(data.toJson());

class WorkSpaceModel {
  String? status;
  String? msg;
  String? token;
  Data? data;

  WorkSpaceModel({
    this.status,
    this.msg,
    this.token,
    this.data,
  });

  factory WorkSpaceModel.fromJson(Map<String, dynamic> json) => WorkSpaceModel(
    status: json["status"],
    msg: json["msg"],
    token: json["token"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "token": token,
    "data": data?.toJson(),
  };
}

class Data {
  List<Workspace>? workspace;
  User? user;

  Data({
    this.workspace,
    this.user,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    workspace: json["workspace"] == null ? [] : List<Workspace>.from(json["workspace"]!.map((x) => Workspace.fromJson(x))),
    user: json["user"] == null ? null : User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "workspace": workspace == null ? [] : List<dynamic>.from(workspace!.map((x) => x.toJson())),
    "user": user?.toJson(),
  };
}

class User {
  int? id;
  String? name;

  User({
    this.id,
    this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}

class Workspace {
  int? cmsWorkspaceId;
  String? cmsWorkspaceName;

  Workspace({
    this.cmsWorkspaceId,
    this.cmsWorkspaceName,
  });

  factory Workspace.fromJson(Map<String, dynamic> json) => Workspace(
    cmsWorkspaceId: json["cms_workspace_Id"],
    cmsWorkspaceName: json["cms_workspace_Name"],
  );

  Map<String, dynamic> toJson() => {
    "cms_workspace_Id": cmsWorkspaceId,
    "cms_workspace_Name": cmsWorkspaceName,
  };
}
