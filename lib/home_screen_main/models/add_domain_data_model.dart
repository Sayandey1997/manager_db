import 'dart:convert';

class AddDomainDataModel {
  String? status;
  String? msg;
  Data? data;

  AddDomainDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory AddDomainDataModel.fromJson(String str) => AddDomainDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory AddDomainDataModel.fromMap(Map<String, dynamic> json) => AddDomainDataModel(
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
  String? cmsProjectDomainId;
  String? cmsProjectId;
  String? cmsProjectDomainName;

  Data({
    this.cmsProjectDomainId,
    this.cmsProjectId,
    this.cmsProjectDomainName,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    cmsProjectDomainId: json["cms_project_domain_Id"],
    cmsProjectId: json["cms_project_Id"],
    cmsProjectDomainName: json["cms_project_domain_Name"],
  );

  Map<String, dynamic> toMap() => {
    "cms_project_domain_Id": cmsProjectDomainId,
    "cms_project_Id": cmsProjectId,
    "cms_project_domain_Name": cmsProjectDomainName,
  };
}
