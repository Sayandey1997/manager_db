import 'dart:convert';

class WorkspaceTypeDataModel {
  String? status;
  String? msg;
  List<Datum>? data;

  WorkspaceTypeDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory WorkspaceTypeDataModel.fromJson(String str) => WorkspaceTypeDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory WorkspaceTypeDataModel.fromMap(Map<String, dynamic> json) => WorkspaceTypeDataModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
  };
}

class Datum {
  int? id;
  String? type;

  Datum({
    this.id,
    this.type,
  });

  factory Datum.fromJson(String str) => Datum.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Datum.fromMap(Map<String, dynamic> json) => Datum(
    id:int.tryParse( json["id"]),
    type: json["type"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "type": type,
  };
}
