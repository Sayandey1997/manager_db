// To parse this JSON data, do
//
//     final renameTableModel = renameTableModelFromJson(jsonString);

import 'dart:convert';

RenameTableModel copyTableModelFromJson(String str) => RenameTableModel.fromJson(json.decode(str));

String renameTableModelToJson(RenameTableModel data) => json.encode(data.toJson());

class RenameTableModel {
  String? status;
  bool? pagination;
  String? msg;

  RenameTableModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory RenameTableModel.fromJson(Map<String, dynamic> json) => RenameTableModel(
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
