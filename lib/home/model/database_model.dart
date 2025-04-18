import 'dart:convert';

List<DatabaseModel> databaseModelFromJson(String str) =>
    List<DatabaseModel>.from(json.decode(str).map((x) => DatabaseModel.fromJson(x)));

String databaseModelToJson(List<DatabaseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class DatabaseModel {
  String? name;
  String? icon;
  String? type;
  String? bg_color;
  int? id;
  List<DatabaseModel>? json;
  List<DatabaseModel>? indexes;

  DatabaseModel({
    this.name,
    this.icon,
    this.type,
    this.bg_color,
    this.id,
    this.json,
    this.indexes,
  });

  factory DatabaseModel.fromJson(Map<String, dynamic> json) => DatabaseModel(
    name: json["name"] ?? "",
    icon: json["icon"] ?? "",
    type: json["type"] ?? "",
    bg_color: json["bg_color"] ?? "",
    id: json["id"] ?? 0,
    json: json["json"] == null
        ? []
        : List<DatabaseModel>.from(json["json"].map((x) => DatabaseModel.fromJson(x))),
    indexes: json["indexes"] == null
        ? []
        : List<DatabaseModel>.from(json["indexes"].map((x) => DatabaseModel.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "icon": icon,
    "type": type,
    "bg_color": bg_color,
    "id": id,
    "json": json == null ? [] : List<dynamic>.from(json!.map((x) => x.toJson())),
    "indexes": indexes == null ? [] : List<dynamic>.from(indexes!.map((x) => x.toJson())),
  };
}
