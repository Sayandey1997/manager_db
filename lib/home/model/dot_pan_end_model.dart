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
  final String firstTableId;
  final String firstColumnId;


  DotPanEndModel({required this.dotType, required this.schemaIndex, required this.nodeIndex,
    required this.leftDotPosition, required this.rightDotPosition, required this.relation,
    required this.tableId, required this.columnId, required this.firstTableId, required this.firstColumnId});

  DotPanEndModel copyWith({required DotPanEndModel model}){
    return DotPanEndModel(dotType: model.dotType, schemaIndex: model.schemaIndex, nodeIndex: model.nodeIndex,
        leftDotPosition: model.leftDotPosition, rightDotPosition: model.rightDotPosition, relation: model.relation,
        tableId: model.tableId, columnId: model.columnId, firstTableId: model.firstTableId, firstColumnId: model.firstColumnId
    );
  }
  @override
  List<Object?> get props => [schemaIndex, dotType, nodeIndex, leftDotPosition, rightDotPosition, relation, tableId, columnId,
    firstTableId, firstColumnId];
}
