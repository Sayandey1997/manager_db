// To parse this JSON data, do
//
//     final databaseDetailsModel = databaseDetailsModelFromJson(jsonString);

import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_details_model.dart';

DatabaseDetailsModel databaseDetailsModelFromJson(String str) => DatabaseDetailsModel.fromJson(json.decode(str));

String databaseDetailsModelToJson(DatabaseDetailsModel data) => json.encode(data.toJson());

class DatabaseDetailsModel extends Equatable {
  final String? status;
  final String? msg;
  final DatabaseDetails? data;

  DatabaseDetailsModel({
    this.status,
    this.msg,
    this.data,
  });

  factory DatabaseDetailsModel.fromJson(Map<String, dynamic> json) => DatabaseDetailsModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? null : DatabaseDetails.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };

  DatabaseDetailsModel copyWith({
    String? status,
    String? msg,
    DatabaseDetails? data,
  }) {
    return DatabaseDetailsModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, msg, data];
}

class DatabaseDetails extends Equatable {
  String? dbName;
  String? id;
  List<TableDetails>? tables;

  DatabaseDetails({
    this.dbName,
    this.id,
    this.tables,
  });

  factory DatabaseDetails.fromJson(Map<String, dynamic> json) => DatabaseDetails(
    dbName: json["db_name"],
    id: json["id"],
    tables: json["tables"] == null ? [] : List<TableDetails>.from(json["tables"]!.map((x) => TableDetails.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "db_name": dbName,
    "id": id,
    "tables": tables == null ? [] : List<dynamic>.from(tables!.map((x) => x.toJson())),
  };

  DatabaseDetails copyWith({
    String? dbName,
    String? id,
    List<TableDetails>? tables,
  }) {
    return DatabaseDetails(
      dbName: dbName ?? this.dbName,
      id: id ?? this.id,
      tables: tables ?? this.tables,
    );
  }

  @override
  List<Object?> get props => [dbName, id, tables];
}
