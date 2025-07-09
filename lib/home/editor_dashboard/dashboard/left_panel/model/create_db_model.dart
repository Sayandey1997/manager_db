// To parse this JSON data, do
//
//     final createDBModel = createDBModelFromJson(jsonString);

import 'dart:convert';

CreateDBModel createDBModelFromJson(String str) => CreateDBModel.fromJson(json.decode(str));

String createDBModelToJson(CreateDBModel data) => json.encode(data.toJson());

class CreateDBModel {
  String? status;
  bool? pagination;
  String? msg;

  CreateDBModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory CreateDBModel.fromJson(Map<String, dynamic> json) => CreateDBModel(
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
