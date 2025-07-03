// To parse this JSON data, do
//
//     final createTableModel = createTableModelFromJson(jsonString);

import 'dart:convert';

CreateTableModel createTableModelFromJson(String str) => CreateTableModel.fromJson(json.decode(str));

String createTableModelToJson(CreateTableModel data) => json.encode(data.toJson());

class CreateTableModel {
  String? status;
  bool? pagination;
  String? msg;

  CreateTableModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory CreateTableModel.fromJson(Map<String, dynamic> json) => CreateTableModel(
    status: json["status"],
    pagination: json["pagination"],
    msg: json["msg"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "pagination": pagination,
    "msg": msg,
  };
}
