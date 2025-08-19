import 'dart:convert';
import 'package:equatable/equatable.dart';

// Top-level JSON parsing
BrowseDataModel browseDataModelFromJson(String str) =>
    BrowseDataModel.fromJson(json.decode(str));

String browseDataModelToJson(BrowseDataModel data) =>
    json.encode(data.toJson());

class BrowseDataModel extends Equatable {
  final String? status;
  final String? msg;
  final String? limit;
  final String? offset;
  final bool? pagination;
  final String? query;
  final String? query_type;
  final String? db;
  final String? table;
  final String? table_id;
  final String? totalRows;
  final String? page;

  final List<BrowseData>? data;

  const BrowseDataModel({
    this.status,
    this.msg,
    this.limit,
    this.offset,
    this.pagination,
    this.query,
    this.query_type,
    this.db,
    this.table,
    this.table_id,
    this.totalRows,
    this.page,
    this.data,
  });

  factory BrowseDataModel.fromJson(Map<String, dynamic> json) => BrowseDataModel(
    status: json["status"],
    msg: json["msg"],
    limit: json["limit"],
    offset: json["offset"],
    pagination: json["pagination"],
    query: json["query"],
    query_type: json["query_type"],
    db: json["db"],
    table: json["table"],
    table_id: json["table_id"],
    totalRows: json["total_rows"],
    page: json["page"],
    data: json["data"] == null
        ? []
        : List<BrowseData>.from(json["data"].map((x) => BrowseData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "limit": limit,
    "offset": offset,
    "pagination": pagination,
    "query": query,
    "query_type": query_type,
    "db": db,
    "table": table,
    "table_id": table_id,
    "total_rows": totalRows,
    "page": page,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };

  BrowseDataModel copyWith({
    String? status,
    String? msg,
    String? limit,
    String? offset,
    bool? pagination,
    String? query,
    String? query_type,
    String? db,
    String? table,
    String? table_id,
    String? totalRows,
    String? page,
    List<BrowseData>? data,
  }) {
    return BrowseDataModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
      pagination: pagination ?? this.pagination,
      query: query ?? this.query,
      query_type: query_type ?? this.query_type,
      db: db ?? this.db,
      table: table ?? this.table,
      table_id: table_id ?? this.table_id,
      totalRows: totalRows ?? this.totalRows,
      page: page ?? this.page,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, msg, limit, offset, pagination, query, query_type, db, table,table_id, totalRows, page, data];
}

/*class BrowseData extends Equatable {
  final String? userId;
  final String? name;
  final String? gender;
  final String? age;

  const BrowseData({
    this.userId,
    this.name,
    this.gender,
    this.age,
  });

  factory BrowseData.fromJson(Map<String, dynamic> json) => BrowseData(
    userId: json["user_id"],
    name: json["name"],
    gender: json["gender"],
    age: json["age"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "name": name,
    "gender": gender,
    "age": age,
  };

  BrowseData copyWith({
    String? userId,
    String? name,
    String? gender,
    String? age,
  }) {
    return BrowseData(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      age: age ?? this.age,
    );
  }

  @override
  List<Object?> get props => [userId, name, gender, age];
}*/
class BrowseData {
  final Map<String, dynamic> data;

  BrowseData({required this.data});

  factory BrowseData.fromJson(Map<String, dynamic> json) {
    return BrowseData(data: json);
  }

  Map<String, dynamic> toJson() {
    return data;
  }

  dynamic get(String key) => data[key];

}

