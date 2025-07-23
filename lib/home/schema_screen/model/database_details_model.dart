// To parse this JSON data, do
//
//     final databaseDetailsModel = databaseDetailsModelFromJson(jsonString);

import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_details_model.dart';

DatabaseDetailsModel databaseDetailsModelFromJson(String str) => DatabaseDetailsModel.fromJson(json.decode(str));

String databaseDetailsModelToJson(DatabaseDetailsModel data) => json.encode(data.toJson());

class DatabaseDetailsModel extends Equatable {
  final String? status;
  final String? msg;
  final DatabaseDetails? data;

  DatabaseDetailsModel({
    this.status,
    this.msg,
    this.data,
  });

  factory DatabaseDetailsModel.fromJson(Map<String, dynamic> json) => DatabaseDetailsModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? null : DatabaseDetails.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };

  DatabaseDetailsModel copyWith({
    String? status,
    String? msg,
    DatabaseDetails? data,
  }) {
    return DatabaseDetailsModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [status, msg, data];
}

class DatabaseDetails extends Equatable {
  String? dbName;
  String? id;
  List<TableDetails>? tables;
  final List<TablePosition>? tablePositions;
  final List<TapArrow>? tapArrow;
  final List<PullArrow>? pullArrow;

  DatabaseDetails({
    this.dbName,
    this.id,
    this.tables,
    this.tablePositions,
    this.tapArrow,
    this.pullArrow,
  });

  factory DatabaseDetails.fromJson(Map<String, dynamic> json) => DatabaseDetails(
    dbName: json["db_name"],
    id: json["id"],
    tables: json["tables"] == null ? [] : List<TableDetails>.from(json["tables"]!.map((x) => TableDetails.fromJson(x))),
    tablePositions: json["table_positions"] == null
        ? []
        : List<TablePosition>.from(
        json["table_positions"].map((x) => TablePosition.fromJson(x))),
    tapArrow: json["tap_arrow"] == null
        ? []
        : List<TapArrow>.from(
        json["tap_arrow"].map((x) => TapArrow.fromJson(x))),
    pullArrow: json["pull_arrow"] == null
        ? []
        : List<PullArrow>.from(
        json["pull_arrow"].map((x) => PullArrow.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "db_name": dbName,
    "id": id,
    "tables": tables == null ? [] : List<dynamic>.from(tables!.map((x) => x.toJson())),
    "table_positions": tablePositions == null
        ? []
        : List<dynamic>.from(tablePositions!.map((x) => x.toJson())),
    "tap_arrow": tapArrow == null
        ? []
        : List<dynamic>.from(tapArrow!.map((x) => x.toJson())),
    "pull_arrow": pullArrow == null
        ? []
        : List<dynamic>.from(pullArrow!.map((x) => x.toJson())),
  };

  DatabaseDetails copyWith({
    String? dbName,
    String? id,
    List<TableDetails>? tables,
    List<TablePosition>? tablePositions,
    List<TapArrow>? tapArrow,
    List<PullArrow>? pullArrow,
  }) {
    return DatabaseDetails(
      dbName: dbName ?? this.dbName,
      id: id ?? this.id,
      tables: tables ?? this.tables,
      tablePositions: tablePositions ?? this.tablePositions,
      tapArrow: tapArrow ?? this.tapArrow,
      pullArrow: pullArrow ?? this.pullArrow,
    );
  }

  @override
  List<Object?> get props => [dbName, id, tables,tablePositions, tapArrow, pullArrow];
}

class PullArrow extends Equatable {
  final TapArrow? pullUpdate;
  final PullEnd? pullEnd;

  const PullArrow({
    this.pullUpdate,
    this.pullEnd,
  });

  factory PullArrow.fromJson(Map<String, dynamic> json) => PullArrow(
    pullUpdate: json["pull_update"] == null
        ? null
        : TapArrow.fromJson(json["pull_update"]),
    pullEnd: json["pull_end"] == null
        ? null
        : PullEnd.fromJson(json["pull_end"]),
  );

  Map<String, dynamic> toJson() => {
    "pull_update": pullUpdate?.toJson(),
    "pull_end": pullEnd?.toJson(),
  };

  PullArrow copyWith({
    TapArrow? pullUpdate,
    PullEnd? pullEnd,
  }) {
    return PullArrow(
      pullUpdate: pullUpdate ?? this.pullUpdate,
      pullEnd: pullEnd ?? this.pullEnd,
    );
  }

  @override
  List<Object?> get props => [pullUpdate, pullEnd];
}
class PullEnd extends Equatable {
  final String? dbId;
  final String? dbName;
  final String? dotType;
  final String? relation;
  final String? tableId;
  final String? columnId;
  final int? nodeIndex;
  final String? tableName;
  final String? columnName;
  final int? schemaIndex;
  final String? firstTableId;
  final String? firstColumnId;
  final String? firstTableName;
  final String? firstColumnName;
  final PositionOffset? leftDotPosition;
  final PositionOffset? rightDotPosition;

  const PullEnd({
    this.dbId,
    this.dbName,
    this.dotType,
    this.relation,
    this.tableId,
    this.columnId,
    this.nodeIndex,
    this.tableName,
    this.columnName,
    this.schemaIndex,
    this.firstTableId,
    this.firstColumnId,
    this.firstTableName,
    this.firstColumnName,
    this.leftDotPosition,
    this.rightDotPosition,
  });

  factory PullEnd.fromJson(Map<String, dynamic> json) => PullEnd(
    dbId: json["db_id"],
    dbName: json["db_name"],
    dotType: json["dot_type"],
    relation: json["relation"],
    tableId: json["table_id"],
    columnId: json["column_id"],
    nodeIndex: json["node_index"],
    tableName: json["table_name"],
    columnName: json["column_name"],
    schemaIndex: json["schema_index"],
    firstTableId: json["first_table_id"],
    firstColumnId: json["first_column_id"],
    firstTableName: json["first_table_name"],
    firstColumnName: json["first_column_name"],
    leftDotPosition: json["left_dot_position"] == null
        ? null
        : PositionOffset.fromJson(json["left_dot_position"]),
    rightDotPosition: json["right_dot_position"] == null
        ? null
        : PositionOffset.fromJson(json["right_dot_position"]),
  );

  Map<String, dynamic> toJson() => {
    "db_id": dbId,
    "db_name": dbName,
    "dot_type": dotType,
    "relation": relation,
    "table_id": tableId,
    "column_id": columnId,
    "node_index": nodeIndex,
    "table_name": tableName,
    "column_name": columnName,
    "schema_index": schemaIndex,
    "first_table_id": firstTableId,
    "first_column_id": firstColumnId,
    "first_table_name": firstTableName,
    "first_column_name": firstColumnName,
    "left_dot_position": leftDotPosition?.toJson(),
    "right_dot_position": rightDotPosition?.toJson(),
  };

  PullEnd copyWith({
    String? dbId,
    String? dbName,
    String? dotType,
    String? relation,
    String? tableId,
    String? columnId,
    int? nodeIndex,
    String? tableName,
    String? columnName,
    int? schemaIndex,
    String? firstTableId,
    String? firstColumnId,
    String? firstTableName,
    String? firstColumnName,
    PositionOffset? leftDotPosition,
    PositionOffset? rightDotPosition,
  }) {
    return PullEnd(
      dbId: dbId ?? this.dbId,
      dbName: dbName ?? this.dbName,
      dotType: dotType ?? this.dotType,
      relation: relation ?? this.relation,
      tableId: tableId ?? this.tableId,
      columnId: columnId ?? this.columnId,
      nodeIndex: nodeIndex ?? this.nodeIndex,
      tableName: tableName ?? this.tableName,
      columnName: columnName ?? this.columnName,
      schemaIndex: schemaIndex ?? this.schemaIndex,
      firstTableId: firstTableId ?? this.firstTableId,
      firstColumnId: firstColumnId ?? this.firstColumnId,
      firstTableName: firstTableName ?? this.firstTableName,
      firstColumnName: firstColumnName ?? this.firstColumnName,
      leftDotPosition: leftDotPosition ?? this.leftDotPosition,
      rightDotPosition: rightDotPosition ?? this.rightDotPosition,
    );
  }

  @override
  List<Object?> get props => [
    dbId,
    dbName,
    dotType,
    relation,
    tableId,
    columnId,
    nodeIndex,
    tableName,
    columnName,
    schemaIndex,
    firstTableId,
    firstColumnId,
    firstTableName,
    firstColumnName,
    leftDotPosition,
    rightDotPosition,
  ];
}
class PositionOffset extends Equatable {
  final double? dx;
  final double? dy;

  const PositionOffset({
    this.dx,
    this.dy,
  });

  factory PositionOffset.fromJson(Map<String, dynamic> json) => PositionOffset(
    dx: json["dx"]?.toDouble(),
    dy: json["dy"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "dx": dx,
    "dy": dy,
  };

  PositionOffset copyWith({
    double? dx,
    double? dy,
  }) {
    return PositionOffset(
      dx: dx ?? this.dx,
      dy: dy ?? this.dy,
    );
  }

  @override
  List<Object?> get props => [dx, dy];
}
class TapArrow extends Equatable {
  final String? dbId;
  final String? dbName;
  final TapArrowTable? endTable;
  final TapArrowTable? startTable;

  const TapArrow({
    this.dbId,
    this.dbName,
    this.endTable,
    this.startTable,
  });

  factory TapArrow.fromJson(Map<String, dynamic> json) => TapArrow(
    dbId: json["db_id"],
    dbName: json["db_name"],
    endTable: json["end_table"] == null
        ? null
        : TapArrowTable.fromJson(json["end_table"]),
    startTable: json["start_table"] == null
        ? null
        : TapArrowTable.fromJson(json["start_table"]),
  );

  Map<String, dynamic> toJson() => {
    "db_id": dbId,
    "db_name": dbName,
    "end_table": endTable?.toJson(),
    "start_table": startTable?.toJson(),
  };

  TapArrow copyWith({
    String? dbId,
    String? dbName,
    TapArrowTable? endTable,
    TapArrowTable? startTable,
  }) {
    return TapArrow(
      dbId: dbId ?? this.dbId,
      dbName: dbName ?? this.dbName,
      endTable: endTable ?? this.endTable,
      startTable: startTable ?? this.startTable,
    );
  }

  @override
  List<Object?> get props => [dbId, dbName, endTable, startTable];
}
class TapArrowTable extends Equatable {
  final PositionOffset? offset;
  final String? dotType;
  final String? relation;
  final String? tableId;
  final String? columnId;
  final int? nodeIndex;
  final String? tableName;
  final String? columnName;
  final int? schemaIndex;
  final PositionOffset? endLeftOffset;
  final PositionOffset? endRightOffset;
  final PositionOffset? startLeftOffset;
  final PositionOffset? startRightOffset;

  const TapArrowTable({
    this.offset,
    this.dotType,
    this.relation,
    this.tableId,
    this.columnId,
    this.nodeIndex,
    this.tableName,
    this.columnName,
    this.schemaIndex,
    this.endLeftOffset,
    this.endRightOffset,
    this.startLeftOffset,
    this.startRightOffset,
  });

  factory TapArrowTable.fromJson(Map<String, dynamic> json) => TapArrowTable(
    offset: json["offset"] == null
        ? null
        : PositionOffset.fromJson(json["offset"]),
    dotType: json["dot_type"],
    relation: json["relation"],
    tableId: json["table_id"],
    columnId: json["column_id"],
    nodeIndex: json["node_index"],
    tableName: json["table_name"],
    columnName: json["column_name"],
    schemaIndex: json["schema_index"],
    endLeftOffset: json["end_left_offset"] == null
        ? null
        : PositionOffset.fromJson(json["end_left_offset"]),
    endRightOffset: json["end_right_offset"] == null
        ? null
        : PositionOffset.fromJson(json["end_right_offset"]),
    startLeftOffset: json["start_left_offset"] == null
        ? null
        : PositionOffset.fromJson(json["start_left_offset"]),
    startRightOffset: json["start_right_offset"] == null
        ? null
        : PositionOffset.fromJson(json["start_right_offset"]),
  );

  Map<String, dynamic> toJson() => {
    "offset": offset?.toJson(),
    "dot_type": dotType,
    "relation": relation,
    "table_id": tableId,
    "column_id": columnId,
    "node_index": nodeIndex,
    "table_name": tableName,
    "column_name": columnName,
    "schema_index": schemaIndex,
    "end_left_offset": endLeftOffset?.toJson(),
    "end_right_offset": endRightOffset?.toJson(),
    "start_left_offset": startLeftOffset?.toJson(),
    "start_right_offset": startRightOffset?.toJson(),
  };

  TapArrowTable copyWith({
    PositionOffset? offset,
    String? dotType,
    String? relation,
    String? tableId,
    String? columnId,
    int? nodeIndex,
    String? tableName,
    String? columnName,
    int? schemaIndex,
    PositionOffset? endLeftOffset,
    PositionOffset? endRightOffset,
    PositionOffset? startLeftOffset,
    PositionOffset? startRightOffset,
  }) {
    return TapArrowTable(
      offset: offset ?? this.offset,
      dotType: dotType ?? this.dotType,
      relation: relation ?? this.relation,
      tableId: tableId ?? this.tableId,
      columnId: columnId ?? this.columnId,
      nodeIndex: nodeIndex ?? this.nodeIndex,
      tableName: tableName ?? this.tableName,
      columnName: columnName ?? this.columnName,
      schemaIndex: schemaIndex ?? this.schemaIndex,
      endLeftOffset: endLeftOffset ?? this.endLeftOffset,
      endRightOffset: endRightOffset ?? this.endRightOffset,
      startLeftOffset: startLeftOffset ?? this.startLeftOffset,
      startRightOffset: startRightOffset ?? this.startRightOffset,
    );
  }

  @override
  List<Object?> get props => [
    offset,
    dotType,
    relation,
    tableId,
    columnId,
    nodeIndex,
    tableName,
    columnName,
    schemaIndex,
    endLeftOffset,
    endRightOffset,
    startLeftOffset,
    startRightOffset,
  ];
}
class TablePosition extends Equatable {
  final String? dbName;
  final String? dbId;
  final String? tableName;
  final String? tableId;
  final PositionOffset? positionOffset;

  const TablePosition({
    this.dbName,
    this.dbId,
    this.tableName,
    this.tableId,
    this.positionOffset,
  });

  factory TablePosition.fromJson(Map<String, dynamic> json) => TablePosition(
    dbName: json["db_name"],
    dbId: json["db_id"],
    tableName: json["table_name"],
    tableId: json["table_id"],
    positionOffset: json["position_offset"] == null
        ? null
        : PositionOffset.fromJson(json["position_offset"]),
  );

  Map<String, dynamic> toJson() => {
    "db_name": dbName,
    "db_id": dbId,
    "table_name": tableName,
    "table_id": tableId,
    "position_offset": positionOffset?.toJson(),
  };

  TablePosition copyWith({
    String? dbName,
    String? dbId,
    String? tableName,
    String? tableId,
    PositionOffset? positionOffset,
  }) {
    return TablePosition(
      dbName: dbName ?? this.dbName,
      dbId: dbId ?? this.dbId,
      tableName: tableName ?? this.tableName,
      tableId: tableId ?? this.tableId,
      positionOffset: positionOffset ?? this.positionOffset,
    );
  }

  @override
  List<Object?> get props => [dbName, dbId, tableName, tableId, positionOffset];
}