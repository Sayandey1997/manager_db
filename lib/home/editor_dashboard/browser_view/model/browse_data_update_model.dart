// To parse this JSON data, do
//
//     final browserDataUpdateModel = browserDataUpdateModelFromJson(jsonString);

import 'dart:convert';

BrowserDataUpdateModel browserDataUpdateModelFromJson(String str) => BrowserDataUpdateModel.fromJson(json.decode(str));

String browserDataUpdateModelToJson(BrowserDataUpdateModel data) => json.encode(data.toJson());

class BrowserDataUpdateModel {
  String? status;
  bool? pagination;
  String? msg;

  BrowserDataUpdateModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory BrowserDataUpdateModel.fromJson(Map<String, dynamic> json) => BrowserDataUpdateModel(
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
