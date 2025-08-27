import 'dart:convert';
import 'package:equatable/equatable.dart';

/// Parse JSON string to ConnectionModel
ConnectionModel connectionModelFromJson(String str) =>
    ConnectionModel.fromJson(json.decode(str));

/// Convert ConnectionModel to JSON string
String connectionModelToJson(ConnectionModel data) =>
    json.encode(data.toJson());

class ConnectionModel extends Equatable {
  final ConnectionData? inputData;

  const ConnectionModel({this.inputData});

  factory ConnectionModel.fromJson(Map<String, dynamic> json) =>
      ConnectionModel(
        inputData: json["inputData"] == null
            ? null
            : ConnectionData.fromJson(json["inputData"]),
      );

  Map<String, dynamic> toJson() => {
    "inputData": inputData?.toJson(),
  };

  ConnectionModel copyWith({ConnectionData? inputData}) => ConnectionModel(
    inputData: inputData ?? this.inputData,
  );

  @override
  List<Object?> get props => [inputData];
}

class ConnectionData extends Equatable {
  final String? status;
  final String? msg;
  final String? connectionId;
  final String? connectionName;
  final String? connectionMethod;
  final String? host;
  final String? port;
  final String? user;
  final String? password;
  final String? database;
  final String? connectionLimit;
  final dynamic ssl;
  final bool? multipleStatements;
  final String? charset;
  final String? timezone;
  final String? schemaName;

  const ConnectionData({
    this.status,
    this.msg,
    this.connectionId,
    this.connectionName,
    this.connectionMethod,
    this.host,
    this.port,
    this.user,
    this.password,
    this.database,
    this.connectionLimit,
    this.ssl,
    this.multipleStatements,
    this.charset,
    this.timezone,
    this.schemaName
  });

  factory ConnectionData.fromJson(Map<String, dynamic> json) => ConnectionData(
    status: json["status"],
    msg: json["msg"],
    connectionId: json["connection_id"],
    connectionName: json["connection_name"],
    connectionMethod: json["connection_method"],
    host: json["host"],
    port: json["port"],
    user: json["user"],
    password: json["password"],
    database: json["database"],
    connectionLimit: json["connectionLimit"],
    ssl: json["ssl"],
    multipleStatements: json["multipleStatements"],
    charset: json["charset"],
    timezone: json["timezone"],
    schemaName: json["schemaName"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "connection_id": connectionId,
    "connection_name": connectionName,
    "connection_method": connectionMethod,
    "host": host,
    "port": port,
    "user": user,
    "password": password,
    "database": database,
    "connectionLimit": connectionLimit,
    "ssl": ssl,
    "multipleStatements": multipleStatements,
    "charset": charset,
    "timezone": timezone,
    "schemaName": schemaName
  };

  ConnectionData copyWith({
    String? status,
    String? msg,
    String? connectionId,
    String? connectionName,
    String? connectionMethod,
    String? host,
    String? port,
    String? user,
    String? password,
    String? database,
    String? connectionLimit,
    dynamic ssl,
    bool? multipleStatements,
    String? charset,
    String? timezone,
    String? schemaName
  }) =>
      ConnectionData(
        status: status ?? this.status,
          msg: msg ?? this.msg,
        connectionId: connectionId ?? this.connectionId,
        connectionName: connectionName ?? this.connectionName,
        connectionMethod: connectionMethod ?? this.connectionMethod,
        host: host ?? this.host,
        port: port ?? this.port,
        user: user ?? this.user,
        password: password ?? this.password,
        database: database ?? this.database,
        connectionLimit: connectionLimit ?? this.connectionLimit,
        ssl: ssl ?? this.ssl,
        multipleStatements: multipleStatements ?? this.multipleStatements,
        charset: charset ?? this.charset,
        timezone: timezone ?? this.timezone,
        schemaName: schemaName ?? this.schemaName
      );

  @override
  List<Object?> get props => [
    status,
    msg,
    connectionId,
    connectionName,
    connectionMethod,
    host,
    port,
    user,
    password,
    database,
    connectionLimit,
    ssl,
    multipleStatements,
    charset,
    timezone,
    schemaName
  ];
}
