import 'dart:convert';

class AddSetupProjectsDataModel {
  String? status;
  String? msg;
  List<ProjectSettingData>? data;

  AddSetupProjectsDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory AddSetupProjectsDataModel.fromJson(String str) => AddSetupProjectsDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory AddSetupProjectsDataModel.fromMap(Map<String, dynamic> json) => AddSetupProjectsDataModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? [] : List<ProjectSettingData>.from(json["data"]!.map((x) => ProjectSettingData.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
  };
}

class ProjectSettingData {
  String? projectSettingId;
  String? projectId;
  List<String>? projectSettingPlatform;
  List<String>? projectSettingPerferredLanguage;
  String? projectSettingType;

  ProjectSettingData({
    this.projectSettingId,
    this.projectId,
    this.projectSettingPlatform,
    this.projectSettingPerferredLanguage,
    this.projectSettingType,
  });

  factory ProjectSettingData.fromJson(String str) => ProjectSettingData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProjectSettingData.fromMap(Map<String, dynamic> json) => ProjectSettingData(
    projectSettingId: json["project_setting_id"],
    projectId: json["project_id"],
    projectSettingPlatform: json["project_setting_platform"] == null ? [] : List<String>.from(json["project_setting_platform"]!.map((x) => x)),
    projectSettingPerferredLanguage: json["project_setting_perferred_language"] == null ? [] : List<String>.from(json["project_setting_perferred_language"]!.map((x) => x)),
    projectSettingType: json["project_setting_type"],
  );

  Map<String, dynamic> toMap() => {
    "project_setting_id": projectSettingId,
    "project_id": projectId,
    "project_setting_platform": projectSettingPlatform == null ? [] : List<dynamic>.from(projectSettingPlatform!.map((x) => x)),
    "project_setting_perferred_language": projectSettingPerferredLanguage == null ? [] : List<dynamic>.from(projectSettingPerferredLanguage!.map((x) => x)),
    "project_setting_type": projectSettingType,
  };
}
