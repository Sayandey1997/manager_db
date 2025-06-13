import 'dart:convert';
import 'package:equatable/equatable.dart';

// JSON Helper Functions
NewColumnModel newColumnModelFromJson(String str) =>
    NewColumnModel.fromJson(json.decode(str));

String newColumnModelToJson(NewColumnModel data) =>
    json.encode(data.toJson());

// Main Model
class NewColumnModel extends Equatable {
  final String? status;
  final String? msg;
  final NewColumnData? data;

  const NewColumnModel({
    this.status,
    this.msg,
    this.data,
  });

  factory NewColumnModel.fromJson(Map<String, dynamic> json) => NewColumnModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? null : NewColumnData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };

  NewColumnModel copyWith({
    String? status,
    String? msg,
    NewColumnData? data,
  }) {
    return NewColumnModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, msg, data];
}

// NewColumnData Class
class NewColumnData extends Equatable {
  final List<Columns>? columns;
  final List<Index>? indexes;
  final List<PrimaryKeys>? primaryKeys;
  final List<dynamic>? foreignKeys;
  final List<dynamic>? triggers;
  final List<Constraint>? constraints;

  const NewColumnData({
    this.columns,
    this.indexes,
    this.primaryKeys,
    this.foreignKeys,
    this.triggers,
    this.constraints,
  });

  factory NewColumnData.fromJson(Map<String, dynamic> json) => NewColumnData(
    columns: json["columns"] == null
        ? []
        : List<Columns>.from(json["columns"].map((x) => Columns.fromJson(x))),
    indexes: json["indexes"] == null
        ? []
        : List<Index>.from(json["indexes"].map((x) => Index.fromJson(x))),
    primaryKeys: json["primaryKeys"] == null
        ? []
        : List<PrimaryKeys>.from(json["primaryKeys"].map((x) => PrimaryKeys.fromJson(x))),
    foreignKeys: json["foreignKeys"] == null
        ? []
        : List<dynamic>.from(json["foreignKeys"]),
    triggers: json["triggers"] == null
        ? []
        : List<dynamic>.from(json["triggers"]),
    constraints: json["constraints"] == null
        ? []
        : List<Constraint>.from(json["constraints"].map((x) => Constraint.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "columns": columns?.map((x) => x.toJson()).toList(),
    "indexes": indexes?.map((x) => x.toJson()).toList(),
    "primaryKeys": primaryKeys?.map((x) => x.toJson()).toList(),
    "foreignKeys": foreignKeys,
    "triggers": triggers,
    "constraints": constraints?.map((x) => x.toJson()).toList(),
  };

  NewColumnData copyWith({
    List<Columns>? columns,
    List<Index>? indexes,
    List<PrimaryKeys>? primaryKeys,
    List<dynamic>? foreignKeys,
    List<dynamic>? triggers,
    List<Constraint>? constraints,
  }) {
    return NewColumnData(
      columns: columns ?? this.columns,
      indexes: indexes ?? this.indexes,
      primaryKeys: primaryKeys ?? this.primaryKeys,
      foreignKeys: foreignKeys ?? this.foreignKeys,
      triggers: triggers ?? this.triggers,
      constraints: constraints ?? this.constraints,
    );
  }

  @override
  List<Object?> get props => [columns, indexes,primaryKeys, foreignKeys, triggers, constraints];
}

// Columns Class
class Columns extends Equatable {
  final String? name;
  final String? type;
  final String? collation;
  final String? columnNull;
  final String? key;
  final String? columnDefault;
  final String? extra;
  final String? privileges;
  final String? comment;
  final String? id;

  const Columns({
    this.name,
    this.type,
    this.collation,
    this.columnNull,
    this.key,
    this.columnDefault,
    this.extra,
    this.privileges,
    this.comment,
    this.id,
  });


  factory Columns.fromJson(Map<String, dynamic> json) => Columns(
    name: json["name"],
    type: json["type"],
    collation: json["collation"],
    columnNull: json["null"],
    key: json["key"],
    columnDefault: json["default"],
    extra: json["extra"],
    privileges: json["privileges"],
    comment: json["comment"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "type": type,
    "collation": collation,
    "null": columnNull,
    "key": key,
    "default": columnDefault,
    "extra": extra,
    "privileges": privileges,
    "comment": comment,
    "id": id,
  };

  Columns copyWith({
    String? name,
    String? type,
    String? collation,
    String? columnNull,
    String? key,
    String? columnDefault,
    String? extra,
    String? privileges,
    String? comment,
    String? id,
  }) {
    return Columns(
      name: name ?? this.name,
      type: type ?? this.type,
      collation: collation ?? this.collation,
      columnNull: columnNull ?? this.columnNull,
      key: key ?? this.key,
      columnDefault: columnDefault ?? this.columnDefault,
      extra: extra ?? this.extra,
      privileges: privileges ?? this.privileges,
      comment: comment ?? this.comment,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [
    name,
    type,
    collation,
    columnNull,
    key,
    columnDefault,
    extra,
    privileges,
    comment,
    id,
  ];
}

// Index Class
class Index extends Equatable {
  final String? table;
  final String? nonUnique;
  final String? keyName;
  final String? seqInIndex;
  final String? columnName;
  final String? collation;
  final String? cardinality;
  final dynamic subPart;
  final dynamic packed;
  final String? indexNull;
  final String? indexType;
  final String? comment;
  final String? indexComment;
  final String? visible;
  final dynamic expression;
  final String? id;

  const Index({
    this.table,
    this.nonUnique,
    this.keyName,
    this.seqInIndex,
    this.columnName,
    this.collation,
    this.cardinality,
    this.subPart,
    this.packed,
    this.indexNull,
    this.indexType,
    this.comment,
    this.indexComment,
    this.visible,
    this.expression,
    this.id,
  });

  factory Index.fromJson(Map<String, dynamic> json) => Index(
    table: json["table"],
    nonUnique: json["non_unique"],
    keyName: json["key_name"],
    seqInIndex: json["seq_in_index"],
    columnName: json["column_name"],
    collation: json["collation"],
    cardinality: json["cardinality"],
    subPart: json["sub_part"],
    packed: json["packed"],
    indexNull: json["null"],
    indexType: json["index_type"],
    comment: json["comment"],
    indexComment: json["index_comment"],
    visible: json["visible"],
    expression: json["expression"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "table": table,
    "non_unique": nonUnique,
    "key_name": keyName,
    "seq_in_index": seqInIndex,
    "column_name": columnName,
    "collation": collation,
    "cardinality": cardinality,
    "sub_part": subPart,
    "packed": packed,
    "null": indexNull,
    "index_type": indexType,
    "comment": comment,
    "index_comment": indexComment,
    "visible": visible,
    "expression": expression,
    "id": id,
  };

  Index copyWith({
    String? table,
    String? nonUnique,
    String? keyName,
    String? seqInIndex,
    String? columnName,
    String? collation,
    String? cardinality,
    dynamic subPart,
    dynamic packed,
    String? indexNull,
    String? indexType,
    String? comment,
    String? indexComment,
    String? visible,
    dynamic expression,
    String? id,
  }) {
    return Index(
      table: table ?? this.table,
      nonUnique: nonUnique ?? this.nonUnique,
      keyName: keyName ?? this.keyName,
      seqInIndex: seqInIndex ?? this.seqInIndex,
      columnName: columnName ?? this.columnName,
      collation: collation ?? this.collation,
      cardinality: cardinality ?? this.cardinality,
      subPart: subPart ?? this.subPart,
      packed: packed ?? this.packed,
      indexNull: indexNull ?? this.indexNull,
      indexType: indexType ?? this.indexType,
      comment: comment ?? this.comment,
      indexComment: indexComment ?? this.indexComment,
      visible: visible ?? this.visible,
      expression: expression ?? this.expression,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [
    table,
    nonUnique,
    keyName,
    seqInIndex,
    columnName,
    collation,
    cardinality,
    subPart,
    packed,
    indexNull,
    indexType,
    comment,
    indexComment,
    visible,
    expression,
    id,
  ];
}

class PrimaryKeys extends Equatable {
  final String? columnName;
  final String? id;

  const PrimaryKeys({
    this.columnName,
    this.id,
  });

  factory PrimaryKeys.fromJson(Map<String, dynamic> json) => PrimaryKeys(
    columnName: json['column_name'],
    id: json['id'],
  );

  Map<String, dynamic> toJson() => {
    'column_name': columnName,
    'id': id,
  };

  PrimaryKeys copyWith({
    String? columnName,
    String? id,
  }) {
    return PrimaryKeys(
      columnName: columnName ?? this.columnName,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [columnName, id];
}
// Constraint Class
class Constraint extends Equatable {
  final String? constraintName;
  final String? constraintType;
  final String? id;

  const Constraint({
    this.constraintName,
    this.constraintType,
    this.id,
  });

  factory Constraint.fromJson(Map<String, dynamic> json) => Constraint(
    constraintName: json["constraint_name"],
    constraintType: json["constraint_type"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "constraint_name": constraintName,
    "constraint_type": constraintType,
    "id": id,
  };

  Constraint copyWith({
    String? constraintName,
    String? constraintType,
    String? id,
  }) {
    return Constraint(
      constraintName: constraintName ?? this.constraintName,
      constraintType: constraintType ?? this.constraintType,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [constraintName, constraintType, id];
}
