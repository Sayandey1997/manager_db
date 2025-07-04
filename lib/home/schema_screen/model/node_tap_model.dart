import 'dart:ui';

import 'package:equatable/equatable.dart';

class NodeTapModel extends Equatable{
  final int schemaIndex;
  final String dotType;
  final int nodeIndex;
  final Offset leftDotPosition;
  final Offset rightDotPosition;
  final String relation;
  final String tableId;
  final String columnId;
  final String tableName;
  final String columnName;

  NodeTapModel({required this.dotType, required this.schemaIndex, required this.nodeIndex,
    required this.leftDotPosition, required this.rightDotPosition, required  this.relation,
    required this.tableId, required this.columnId, required this.tableName, required this.columnName
  });

  NodeTapModel copyWith({required NodeTapModel model}){
    return NodeTapModel(dotType: model.dotType, schemaIndex: model.schemaIndex, nodeIndex: model.nodeIndex,
        leftDotPosition: model.leftDotPosition, rightDotPosition: model.rightDotPosition, relation: model.relation,
        tableId: model.tableId, columnId: model.columnId, tableName: model.tableName, columnName: model.columnName
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [dotType, schemaIndex, nodeIndex, leftDotPosition, rightDotPosition, relation, tableId, columnId, tableName, columnName];
}
