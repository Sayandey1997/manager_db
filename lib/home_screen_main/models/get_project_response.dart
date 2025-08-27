import 'dart:convert';

class GetProjectResponse {
  String? status;
  Data? data;
  String? msg;

  GetProjectResponse({
    this.status,
    this.data,
    this.msg,
  });

  factory GetProjectResponse.fromJson(String str) => GetProjectResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory GetProjectResponse.fromMap(Map<String, dynamic> json) => GetProjectResponse(
    status: json["status"],
    data: json["data"] == null ? null : Data.fromMap(json["data"]),
    msg: json["msg"],
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "data": data?.toMap(),
    "msg": msg,
  };
}

class Data {
  List<Project>? project;
  List<Project>? trsproject;

  Data({
    this.project,
    this.trsproject,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    project: json["project"] == null ? [] : List<Project>.from(json["project"]!.map((x) => Project.fromMap(x))),
    trsproject: json["trsproject"] == null ? [] : List<Project>.from(json["trsproject"]!.map((x) => Project.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "project": project == null ? [] : List<dynamic>.from(project!.map((x) => x)),
    "trsproject": trsproject == null ? [] : List<dynamic>.from(trsproject!.map((x) => x.toMap())),
  };
}

class Project {
  int? cmsProjectId;
  String? cmsProjectName;
  String? created;
  String? modified;
  int? defaultPage;
  String? defaultPageName;
  String? defaultPagePreviewImage;
  String? link;

  Project({
    this.cmsProjectId,
    this.cmsProjectName,
    this.created,
    this.modified,
    this.defaultPage,
    this.defaultPageName,
    this.defaultPagePreviewImage,
    this.link,
  });

  factory Project.fromJson(String str) => Project.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Project.fromMap(Map<String, dynamic> json) => Project(
    cmsProjectId:int.tryParse( json["cms_project_Id"])??0,
    cmsProjectName: json["cms_project_Name"],
    created: json["created"],
    modified: json["modified"] ,
    defaultPage: int.tryParse(json["default_page"])??0,
    defaultPageName: json["default_page_name"],
    defaultPagePreviewImage: json["default_page_previewImage"],
    link: json["link"],
  );

  Map<String, dynamic> toMap() => {
    "cms_project_Id": cmsProjectId,
    "cms_project_Name": cmsProjectName,
    "created": created,
    "modified": modified,
    "default_page": defaultPage,
    "default_page_name": defaultPageName,
    "default_page_previewImage": defaultPagePreviewImage,
    "link": link,
  };
}