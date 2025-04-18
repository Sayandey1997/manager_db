import 'dart:convert';
import 'package:equatable/equatable.dart';

// Helper functions for JSON parsing
NewTableModelClass newtableModelClassFromJson(String str) =>
    NewTableModelClass.fromJson(json.decode(str));

String newtableModelClassToJson(NewTableModelClass data) =>
    json.encode(data.toJson());

class NewTableModelClass extends Equatable {
  final String? status;
  final String? msg;
  final List<Tables>? data;

  const NewTableModelClass({
    this.status,
    this.msg,
    this.data,
  });

  factory NewTableModelClass.fromJson(Map<String, dynamic> json) =>
      NewTableModelClass(
        status: json["status"],
        msg: json["msg"],
        data: json["data"] == null
            ? []
            : List<Tables>.from(json["data"].map((x) => Tables.fromJson(x))),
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

class Tables extends Equatable {
  final String? tablesInSqlApp;
  final String? id;

  const Tables({
    this.tablesInSqlApp,
    this.id,
  });

  factory Tables.fromJson(Map<String, dynamic> json) => Tables(
    tablesInSqlApp: json["tables_in_sql_app"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "tables_in_sql_app": tablesInSqlApp,
    "id": id,
  };

  @override
  List<Object?> get props => [tablesInSqlApp, id];
}
