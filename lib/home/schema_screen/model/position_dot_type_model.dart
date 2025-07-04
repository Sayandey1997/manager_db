import 'dart:ui';
import 'package:equatable/equatable.dart';

class PositionDotTypeModel extends Equatable{
  final Offset offset;
  final String dotType;
  final int schemaIndex;
  final int nodeIndex;
  final String tableId;
  final String tableName;
  final String columnId;
  final String columnName;
  final String relation;

  PositionDotTypeModel(
      { required this.offset,
        required this.dotType,
        required this.schemaIndex,
        required this.nodeIndex,
        required this.tableId,
        required this.tableName,
        required this.columnId,
        required this.columnName,
        required this.relation
      }
  );

  PositionDotTypeModel copyWith({
    Offset? offset,
    String? dotType,
    int? schemaIndex,
    int? nodeIndex,
    String? tableId,
    String? tableName,
    String? columnId,
    String? columnName,
    String? relation
  }){
    return PositionDotTypeModel(
      offset: offset ?? this.offset,
      dotType: dotType ?? this.dotType,
      schemaIndex: schemaIndex ?? this.schemaIndex,
      nodeIndex: nodeIndex ?? this.nodeIndex,
      tableId: tableId ?? this.tableId,
      tableName: tableName ?? this.tableName,
      columnId: columnId ?? this.columnId,
      columnName: columnName ?? this.columnName,
      relation: relation ?? this.relation
    );
  }

  @override
  List<Object?> get props => [offset, dotType, schemaIndex, nodeIndex, tableId, columnId, tableName, columnName, relation];


}
