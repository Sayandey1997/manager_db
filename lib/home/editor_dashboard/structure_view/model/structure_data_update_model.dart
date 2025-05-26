import 'dart:convert';

StructureDataUpdateModel structureDataUpdateModelFromJson(String str) => StructureDataUpdateModel.fromJson(json.decode(str));

String structureDataUpdateModelToJson(StructureDataUpdateModel data) => json.encode(data.toJson());

class StructureDataUpdateModel {
  String? status;
  bool? pagination;
  String? msg;

  StructureDataUpdateModel({
    this.status,
    this.pagination,
    this.msg,
  });

  factory StructureDataUpdateModel.fromJson(Map<String, dynamic> json) => StructureDataUpdateModel(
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
