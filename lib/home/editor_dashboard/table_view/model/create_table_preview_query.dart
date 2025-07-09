// To parse this JSON data, do
//
//     final createTablePreviewQuery = createTablePreviewQueryFromJson(jsonString);

import 'dart:convert';

CreateTableQuery createTablePreviewQueryFromJson(String str) => CreateTableQuery.fromJson(json.decode(str));

String createTablePreviewQueryToJson(CreateTableQuery data) => json.encode(data.toJson());

class CreateTableQuery {
  String? status;
  bool? pagination;
  String? msg;
  Query? query;

  CreateTableQuery({
    this.status,
    this.pagination,
    this.msg,
    this.query,
  });

  factory CreateTableQuery.fromJson(Map<String, dynamic> json) => CreateTableQuery(
    status: json["status"],
    pagination: json["pagination"],
    msg: json["msg"],
    query: json["query"] == null ? null : Query.fromJson(json["query"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "pagination": pagination,
    "msg": msg,
    "query": query?.toJson(),
  };
}

class Query {
  String? query;

  Query({
    this.query,
  });

  factory Query.fromJson(Map<String, dynamic> json) => Query(
    query: json["query"],
  );

  Map<String, dynamic> toJson() => {
    "query": query,
  };
}
