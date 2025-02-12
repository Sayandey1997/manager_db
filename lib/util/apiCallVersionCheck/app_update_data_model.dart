
// To parse this JSON data, do
//
//     final appVersionDataModel = appVersionDataModelFromJson(jsonString);

import 'dart:convert';

AppVersionDataModel appVersionDataModelFromJson(String str) => AppVersionDataModel.fromJson(json.decode(str));

String appVersionDataModelToJson(AppVersionDataModel data) => json.encode(data.toJson());

class AppVersionDataModel {
  String? status;
  String? msg;
  VersionData? versionData;

  AppVersionDataModel({
    this.status,
    this.msg,
    this.versionData,
  });

  factory AppVersionDataModel.fromJson(Map<String, dynamic> json) => AppVersionDataModel(
    status: json["status"],
    msg: json["msg"],
    versionData: json["versionData"] == null ? null : VersionData.fromJson(json["versionData"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "versionData": versionData?.toJson(),
  };
}

class VersionData {
  String? name;
  String? versionName;
  String? versionCode;
  List<String>? description;
  int? isForce;

  VersionData({
    this.name,
    this.versionName,
    this.versionCode,
    this.description,
    this.isForce,
  });

  factory VersionData.fromJson(Map<String, dynamic> json) => VersionData(
    name: json["name"],
    versionName: json["versionName"],
    versionCode: json["versionCode"],
    description: json["description"] == null ? [] : List<String>.from(json["description"]!.map((x) => x)),
    isForce: json["is_force"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "versionName": versionName,
    "versionCode": versionCode,
    "description": description == null ? [] : List<dynamic>.from(description!.map((x) => x)),
    "is_force": isForce,
  };
}



/*
import 'dart:convert';

AppVersionDataModel appVersionDataModelFromJson(String str) =>
    AppVersionDataModel.fromJson(json.decode(str));

String appVersionDataModelToJson(AppVersionDataModel data) =>
    json.encode(data.toJson());

class AppVersionDataModel {
  AppVersionDataModel({
    this.status,
    this.msg,
    this.currentVersions,
  });

  String? status;
  String? msg;
  CurrentVersions? currentVersions;

  factory AppVersionDataModel.fromJson(Map<String, dynamic> json) =>
      AppVersionDataModel(
        status: json["status"],
        msg: json["msg"],
        currentVersions: CurrentVersions.fromJson(json["current_versions"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
        "current_versions": currentVersions?.toJson(),
      };
}

class CurrentVersions {
  CurrentVersions({
    this.android,
    this.iOs,
    this.pax,
    this.macOs,
    this.web,
    this.linux,
    this.kuickccapp,
  });

  Android? android;
  Android? iOs;
  Android? pax;
  Android? macOs;
  Android? web;
  Android? linux;
  CurrentVersions? kuickccapp;

  factory CurrentVersions.fromJson(Map<String, dynamic> json) =>
      CurrentVersions(
        android: Android.fromJson(json["Android"]),
        iOs: Android.fromJson(json["iOS"]),
        pax: Android.fromJson(json["pax"]),
        macOs: Android.fromJson(json["macOS"]),
        web: Android.fromJson(json["web"]),
        linux: Android.fromJson(json["linux"]),
        kuickccapp: json["kuickccapp"] == null
            ? null
            : CurrentVersions.fromJson(json["kuickccapp"]),
      );

  Map<String, dynamic> toJson() => {
        "Android": android?.toJson(),
        "iOS": iOs?.toJson(),
        "pax": pax?.toJson(),
        "macOS": macOs?.toJson(),
        "web": web?.toJson(),
        "linux": linux?.toJson(),
        "kuickccapp": kuickccapp == null ? null : kuickccapp?.toJson(),
      };
}

class Android {
  Android({
    this.version,
    this.force,
  });

  String? version;
  bool? force;

  factory Android.fromJson(Map<String, dynamic> json) => Android(
        version: json["version"],
        force: json["force"],
      );

  Map<String, dynamic> toJson() => {
        "version": version,
        "force": force,
      };
}
*/
