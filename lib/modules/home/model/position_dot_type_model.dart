import 'dart:ui';
import 'package:equatable/equatable.dart';

class PositionDotTypeModel extends Equatable{
  final Offset offset;
  final String dotType;
  final int schemaIndex;
  final int nodeIndex;
  final String tableId;
  final String columnId;

  PositionDotTypeModel(
      { required this.offset,
        required this.dotType,
        required this.schemaIndex,
        required this.nodeIndex,
        required this.tableId,
        required this.columnId
      }
  );

  PositionDotTypeModel copyWith({
    Offset? offset,
    String? dotType,
    int? schemaIndex,
    int? nodeIndex,
    String? tableId,
    String? columnId
  }){
    return PositionDotTypeModel(
      offset: offset ?? this.offset,
      dotType: dotType ?? this.dotType,
      schemaIndex: schemaIndex ?? this.schemaIndex,
      nodeIndex: nodeIndex ?? this.nodeIndex,
      tableId: tableId ?? this.tableId,
      columnId: columnId ?? this.columnId
    );
  }

  @override
  List<Object?> get props => [offset, dotType, schemaIndex, nodeIndex, tableId, columnId];


}
