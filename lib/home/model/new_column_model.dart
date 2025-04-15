import 'dart:convert';
import 'package:equatable/equatable.dart';

// JSON Helper Functions
NewColumnModel newColumnModelFromJson(String str) =>
    NewColumnModel.fromJson(json.decode(str));

String newColumnModelToJson(NewColumnModel data) =>
    json.encode(data.toJson());

// Model Class
class NewColumnModel extends Equatable {
  final String? status;
  final String? msg;
  final List<Columns>? data;

  const NewColumnModel({
    this.status,
    this.msg,
    this.data,
  });

  factory NewColumnModel.fromJson(Map<String, dynamic> json) => NewColumnModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null
        ? []
        : List<Columns>.from(json["data"].map((x) => Columns.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };

  @override
  List<Object?> get props => [status, msg, data];
}

// Columns Class
class Columns extends Equatable {
  final String? field;
  final String? type;
  final String? datumNull;
  final String? key;
  final dynamic datumDefault;
  final String? extra;
  final int? id;

  const Columns({
    this.field,
    this.type,
    this.datumNull,
    this.key,
    this.datumDefault,
    this.extra,
    this.id,
  });

  factory Columns.fromJson(Map<String, dynamic> json) => Columns(
    field: json["field"],
    type: json["type"],
    datumNull: json["null"],
    key: json["key"],
    datumDefault: json["default"],
    extra: json["extra"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "field": field,
    "type": type,
    "null": datumNull,
    "key": key,
    "default": datumDefault,
    "extra": extra,
    "id": id,
  };

  @override
  List<Object?> get props => [
    field,
    type,
    datumNull,
    key,
    datumDefault,
    extra,
    id,
  ];
}
