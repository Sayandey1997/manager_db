// To parse this JSON data, do
//
//     final deleteTableModel = deleteTableModelFromJson(jsonString);

import 'dart:convert';

DeleteTableModel deleteTableModelFromJson(String str) => DeleteTableModel.fromJson(json.decode(str));

String deleteTableModelToJson(DeleteTableModel data) => json.encode(data.toJson());

class DeleteTableModel {
  String? status;
  bool? pagination;
  String? msg;

  DeleteTableModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory DeleteTableModel.fromJson(Map<String, dynamic> json) => DeleteTableModel(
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
