import 'dart:convert';

class CreatePrjDataModel {
  String? status;
  String? msg;
  Data? data;

  CreatePrjDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory CreatePrjDataModel.fromJson(String str) => CreatePrjDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory CreatePrjDataModel.fromMap(Map<String, dynamic> json) => CreatePrjDataModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? null : Data.fromMap(json["data"]),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data?.toMap(),
  };
}

class Data {
  String? cmsProjectId;
  String? cmsProjectName;
  String? link;

  Data({
    this.cmsProjectId,
    this.cmsProjectName,
    this.link,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    cmsProjectId: json["cms_project_Id"],
    cmsProjectName: json["cms_project_Name"],
    link: json["link"],
  );

  Map<String, dynamic> toMap() => {
    "cms_project_Id": cmsProjectId,
    "cms_project_Name": cmsProjectName,
    "link": link,
  };
}
