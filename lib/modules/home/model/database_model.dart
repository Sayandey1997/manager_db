// To parse this JSON data, do
//
//     final databaseModel = databaseModelFromJson(jsonString);

import 'dart:convert';

List<DatabaseModel> databaseModelFromJson(String str) => List<DatabaseModel>.from(json.decode(str).map((x) => DatabaseModel.fromJson(x)));

String databaseModelToJson(List<DatabaseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class DatabaseModel {
  String? name;
  String? icon;
  String? type;
  String? bg_color;
  int? id;
  List<DatabaseModel>? json;

  DatabaseModel({
    this.name,
    this.icon,
    this.type,
    this.bg_color,
    this.id,
    this.json,
  });

  factory DatabaseModel.fromJson(Map<String, dynamic> json) => DatabaseModel(
    name: json["name"]??"",
    icon: json["icon"]??"",
    type: json["type"]??"",
    bg_color: json["bg_color"]??"",
    id: json["id"]??"",
    json: json["json"] == null ? [] : List<DatabaseModel>.from(json["json"]!.map((x) => DatabaseModel.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "icon": icon,
    "type": type,
    "bg_color": bg_color,
    "id": id,
    "json": json == null ? [] : List<dynamic>.from(json!.map((x) => x.toJson())),
  };
}
