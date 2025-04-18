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
  final String? countRows;
  final String? limit;
  final String? offset;
  final List<BrowseData>? data;

  const BrowseDataModel({
    this.status,
    this.msg,
    this.countRows,
    this.limit,
    this.offset,
    this.data,
  });

  factory BrowseDataModel.fromJson(Map<String, dynamic> json) => BrowseDataModel(
    status: json["status"],
    msg: json["msg"],
    countRows: json["count_rows"],
    limit: json["limit"],
    offset: json["offset"],
    data: json["data"] == null
        ? []
        : List<BrowseData>.from(json["data"].map((x) => BrowseData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "count_rows": countRows,
    "limit": limit,
    "offset": offset,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };

  BrowseDataModel copyWith({
    String? status,
    String? msg,
    String? countRows,
    String? limit,
    String? offset,
    List<BrowseData>? data,
  }) {
    return BrowseDataModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      countRows: countRows ?? this.countRows,
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, msg, countRows, limit, offset, data];
}

class BrowseData extends Equatable {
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
}
