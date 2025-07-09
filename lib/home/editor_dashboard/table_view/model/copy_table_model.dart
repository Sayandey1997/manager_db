// To parse this JSON data, do
//
//     final copyTableModel = copyTableModelFromJson(jsonString);

import 'dart:convert';

CopyTableModel copyTableModelFromJson(String str) => CopyTableModel.fromJson(json.decode(str));

String copyTableModelToJson(CopyTableModel data) => json.encode(data.toJson());

class CopyTableModel {
  String? status;
  bool? pagination;
  String? msg;

  CopyTableModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory CopyTableModel.fromJson(Map<String, dynamic> json) => CopyTableModel(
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
