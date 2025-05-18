import 'dart:convert';
import 'package:equatable/equatable.dart';

BrowserSortKeyList browserSortKeyListFromJson(String str) =>
    BrowserSortKeyList.fromJson(json.decode(str));

String browserSortKeyListToJson(BrowserSortKeyList data) =>
    json.encode(data.toJson());

class BrowserSortKeyList extends Equatable {
  final String? status;
  final bool? pagination;
  final String? msg;
  final List<SortKey>? data;

  const BrowserSortKeyList({
    this.status,
    this.pagination,
    this.msg,
    this.data,
  });

  factory BrowserSortKeyList.fromJson(Map<String, dynamic> json) =>
      BrowserSortKeyList(
        status: json["status"],
        pagination: json["pagination"],
        msg: json["msg"],
        data: json["data"] == null
            ? []
            : List<SortKey>.from(json["data"].map((x) => SortKey.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "pagination": pagination,
    "msg": msg,
    "data": data?.map((x) => x.toJson()).toList(),
  };

  BrowserSortKeyList copyWith({
    String? status,
    bool? pagination,
    String? msg,
    List<SortKey>? data,
  }) {
    return BrowserSortKeyList(
      status: status ?? this.status,
      pagination: pagination ?? this.pagination,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, pagination, msg, data];
}

class SortKey extends Equatable {
  final String? keyName;
  final String? query;

  const SortKey({
    this.keyName,
    this.query,
  });

  factory SortKey.fromJson(Map<String, dynamic> json) => SortKey(
    keyName: json["key_name"],
    query: json["query"],
  );

  Map<String, dynamic> toJson() => {
    "key_name": keyName,
    "query": query,
  };

  SortKey copyWith({
    String? keyName,
    String? query,
  }) {
    return SortKey(
      keyName: keyName ?? this.keyName,
      query: query ?? this.query,
    );
  }

  @override
  List<Object?> get props => [keyName, query];
}
