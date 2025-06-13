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

  NewDatabaseModel copyWith({
    String? status,
    String? msg,
    List<Database>? data,
  }) {
    return NewDatabaseModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, data, msg];
}

class Database extends Equatable {
  final String? dbName;
  final String? id;

  const Database({
    this.dbName,
    this.id,
  });

  factory Database.fromJson(Map<String, dynamic> json) => Database(
    dbName: json["db_name"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "dbName": dbName,
    "id": id,
  };

  Database copyWith({
    String? dbName,
    String? id,
  }) {
    return Database(
      dbName: dbName ?? this.dbName,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [dbName, id];
}
