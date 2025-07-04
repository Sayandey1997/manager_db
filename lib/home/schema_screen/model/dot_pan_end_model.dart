import 'dart:ui';

import 'package:equatable/equatable.dart';

class DotPanEndModel extends Equatable{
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
  final String firstTableId;
  final String firstColumnId;
  final String firstTableName;
  final String firstColumnName;


  DotPanEndModel({required this.dotType, required this.schemaIndex, required this.nodeIndex,
    required this.leftDotPosition, required this.rightDotPosition, required this.relation,
    required this.tableId, required this.columnId,required this.tableName, required this.columnName,
    required this.firstTableId, required this.firstColumnId,required this.firstTableName, required this.firstColumnName});

  DotPanEndModel copyWith({required DotPanEndModel model}){
    return DotPanEndModel(dotType: model.dotType, schemaIndex: model.schemaIndex, nodeIndex: model.nodeIndex,
        leftDotPosition: model.leftDotPosition, rightDotPosition: model.rightDotPosition, relation: model.relation,
        tableId: model.tableId, columnId: model.columnId,tableName: model.tableName, columnName: model.columnName,
        firstTableId: model.firstTableId, firstColumnId: model.firstColumnId,firstTableName: model.firstTableName, firstColumnName: model.firstColumnName
    );
  }
  @override
  List<Object?> get props => [schemaIndex, dotType, nodeIndex, leftDotPosition, rightDotPosition, relation, tableId, columnId, tableName, columnName,
    firstTableId, firstColumnId,firstTableName, firstColumnName];
}
