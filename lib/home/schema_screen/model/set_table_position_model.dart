// To parse this JSON data, do
//
//     final setTablePositionModel = setTablePositionModelFromJson(jsonString);

import 'dart:convert';

SetTablePositionModel setTablePositionModelFromJson(String str) => SetTablePositionModel.fromJson(json.decode(str));

String setTablePositionModelToJson(SetTablePositionModel data) => json.encode(data.toJson());

class SetTablePositionModel {
  String? status;
  List<Datum>? data;
  String? msg;

  SetTablePositionModel({
    this.status,
    this.data,
    this.msg,
  });

  factory SetTablePositionModel.fromJson(Map<String, dynamic> json) => SetTablePositionModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    msg: json["msg"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "msg": msg,
  };
}

class Datum {
  String? dbName;
  String? dbId;
  String? tableName;
  String? tableId;
  PositionOffset? positionOffset;

  Datum({
    this.dbName,
    this.dbId,
    this.tableName,
    this.tableId,
    this.positionOffset,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    dbName: json["db_name"],
    dbId: json["db_id"],
    tableName: json["table_name"],
    tableId: json["table_id"],
    positionOffset: json["position_offset"] == null ? null : PositionOffset.fromJson(json["position_offset"]),
  );

  Map<String, dynamic> toJson() => {
    "db_name": dbName,
    "db_id": dbId,
    "table_name": tableName,
    "table_id": tableId,
    "position_offset": positionOffset?.toJson(),
  };
}

class PositionOffset {
  double? dx;
  double? dy;

  PositionOffset({
    this.dx,
    this.dy,
  });

  /*factory PositionOffset.fromJson(Map<String, dynamic> json) => PositionOffset(
    dx: json["dx"],
    dy: json["dy"],
  );*/
  factory PositionOffset.fromJson(Map<String, dynamic> json) => PositionOffset(
    dx: json["dx"] == null ? null : (json["dx"] as num).toDouble(),
    dy: json["dy"] == null ? null : (json["dy"] as num).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "dx": dx,
    "dy": dy,
  };
}
