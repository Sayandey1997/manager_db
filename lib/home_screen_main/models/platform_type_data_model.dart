import 'dart:convert';

class ProjectPlatformTypeDataModel {
  String? status;
  String? msg;
  List<PlatformTypeData>? data;

  ProjectPlatformTypeDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory ProjectPlatformTypeDataModel.fromJson(String str) => ProjectPlatformTypeDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProjectPlatformTypeDataModel.fromMap(Map<String, dynamic> json) => ProjectPlatformTypeDataModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? [] : List<PlatformTypeData>.from(json["data"]!.map((x) => PlatformTypeData.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
  };
}

class PlatformTypeData {
  int? id;
  String? type;
  String? icon;

  PlatformTypeData({
    this.id,
    this.type,
    this.icon,
  });

  factory PlatformTypeData.fromJson(String str) => PlatformTypeData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory PlatformTypeData.fromMap(Map<String, dynamic> json) => PlatformTypeData(
    id: int.tryParse(json["id"]),
    type: json["type"],
    icon: json["icon"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "type": type,
    "icon": icon,
  };
}
