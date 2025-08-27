// To parse this JSON data, do
//
//     final arrowCreationModel = arrowCreationModelFromJson(jsonString);

import 'dart:convert';

ArrowCreationModel arrowCreationModelFromJson(String str) => ArrowCreationModel.fromJson(json.decode(str));

String arrowCreationModelToJson(ArrowCreationModel data) => json.encode(data.toJson());

class ArrowCreationModel {
  String? status;
  bool? pagination;
  String? msg;

  ArrowCreationModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory ArrowCreationModel.fromJson(Map<String, dynamic> json) => ArrowCreationModel(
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
