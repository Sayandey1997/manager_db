import 'dart:convert';
import 'package:equatable/equatable.dart';

// Top-level JSON parsing
NewDatabaseModel newDatabaseModelFromJson(String str) =>
    NewDatabaseModel.fromJson(json.decode(str));

String newDatabaseModelToJson(NewDatabaseModel data) =>
    json.encode(data.toJson());

class NewDatabaseModel extends Equatable {
  final String? status;
  final List<Database>? data;
  final String? msg;

  const NewDatabaseModel({
    this.status,
    this.data,
    this.msg,
  });

  factory NewDatabaseModel.fromJson(Map<String, dynamic> json) =>
      NewDatabaseModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<Database>.from(json["data"].map((x) => Database.fromJson(x))),
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "msg": msg,
  };

  @override
  List<Object?> get props => [status, data, msg];
}

class Database extends Equatable {
  final String? database;
  final String? id;

  const Database({
    this.database,
    this.id,
  });

  factory Database.fromJson(Map<String, dynamic> json) => Database(
    database: json["database"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "database": database,
    "id": id,
  };

  @override
  List<Object?> get props => [database, id];
}
