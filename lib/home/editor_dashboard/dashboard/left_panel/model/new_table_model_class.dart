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
  NewTableModelClass copyWith({
    String? status,
    String? msg,
    List<Tables>? data,
  }) {
    return NewTableModelClass(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, msg, data];
}

class Tables extends Equatable {
  final String? table_name;
  final String? id;

  const Tables({
    this.table_name,
    this.id,
  });

  factory Tables.fromJson(Map<String, dynamic> json) => Tables(
    table_name: json["table_name"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "table_name": table_name,
    "id": id,
  };

  Tables copyWith({
    String? table_name,
    String? id,
  }) {
    return Tables(
      table_name: table_name ?? this.table_name,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [table_name, id];
}
