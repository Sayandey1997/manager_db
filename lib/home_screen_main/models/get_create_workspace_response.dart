import 'dart:convert';

class GetCreateWorkspaceResponse {
  String? status;
  String? msg;
  Data? data;
  String? nextStp;
  String? nextStpn;

  GetCreateWorkspaceResponse({
    this.status,
    this.msg,
    this.data,
    this.nextStp,
    this.nextStpn,
  });

  factory GetCreateWorkspaceResponse.fromJson(String str) => GetCreateWorkspaceResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory GetCreateWorkspaceResponse.fromMap(Map<String, dynamic> json) => GetCreateWorkspaceResponse(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? null : Data.fromMap(json["data"]),
    nextStp: json["next_stp"],
    nextStpn: json["next_stpn"],
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data?.toMap(),
    "next_stp": nextStp,
    "next_stpn": nextStpn,
  };
}

class Data {
  int? cmsWorkspaceId;
  String? cmsWorkspaceName;
  String? cmsWorkspaceType;
  String? cmsWorkspaceLogo;
  String? cmsWorkspaceWebsite;
  int? projectCount;

  Data({
    this.cmsWorkspaceId,
    this.cmsWorkspaceName,
    this.cmsWorkspaceType,
    this.cmsWorkspaceLogo,
    this.cmsWorkspaceWebsite,
    this.projectCount,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    cmsWorkspaceId: int.tryParse(json["cms_workspace_Id"]),
    cmsWorkspaceName: json["cms_workspace_Name"],
    cmsWorkspaceType: json["cms_workspace_Type"].toString(),
    cmsWorkspaceLogo: json["cms_workspace_Logo"],
    cmsWorkspaceWebsite: json["cms_workspace_Website"],
    projectCount:int.tryParse(json["projectCount"]) ,
  );

  Map<String, dynamic> toMap() => {
    "cms_workspace_Id": cmsWorkspaceId,
    "cms_workspace_Name": cmsWorkspaceName,
    "cms_workspace_Type": cmsWorkspaceType,
    "cms_workspace_Logo": cmsWorkspaceLogo,
    "cms_workspace_Website": cmsWorkspaceWebsite,
    "projectCount": projectCount,
  };
}
