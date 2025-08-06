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

  factory ConnectionModel.fromJson(Map<String, dynamic> json) => ConnectionModel(
    inputData:
    json["inputData"] == null ? null : ConnectionData.fromJson(json["inputData"]),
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
  final String? host;
  final int? port;
  final String? user;
  final String? password;
  final String? database;
  final int? connectionLimit;
  final dynamic ssl;
  final bool? multipleStatements;
  final String? charset;
  final String? timezone;

  const ConnectionData({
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
  });

  /// ✅ Mock static list for testing
  static List<ConnectionData> connectionList = [
    ConnectionData(
      host: "localhost",
      port: 3306,
      user: "root",
      password: "123456",
      database: "flutter_db",
      connectionLimit: 10,
      ssl: null,
      multipleStatements: true,
      charset: "utf8mb4",
      timezone: "+05:30",
    ),
    ConnectionData(
      host: "192.168.1.100",
      port: 3307,
      user: "admin",
      password: "admin123",
      database: "test_db",
      connectionLimit: 5,
      ssl: null,
      multipleStatements: false,
      charset: "latin1",
      timezone: "+05:30",
    ),
  ];

  factory ConnectionData.fromJson(Map<String, dynamic> json) => ConnectionData(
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
  );

  Map<String, dynamic> toJson() => {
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
  };

  ConnectionData copyWith({
    String? host,
    int? port,
    String? user,
    String? password,
    String? database,
    int? connectionLimit,
    dynamic ssl,
    bool? multipleStatements,
    String? charset,
    String? timezone,
  }) =>
      ConnectionData(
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
      );

  @override
  List<Object?> get props => [
    host,
    port,
    user,
    password,
    database,
    connectionLimit,
    ssl,
    multipleStatements,
    charset,
    timezone
  ];
}
