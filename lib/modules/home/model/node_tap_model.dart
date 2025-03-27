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

  NodeTapModel({required this.dotType, required this.schemaIndex, required this.nodeIndex,
    required this.leftDotPosition, required this.rightDotPosition, required  this.relation,
    required this.tableId, required this.columnId
  });

  NodeTapModel copyWith({required NodeTapModel model}){
    return NodeTapModel(dotType: model.dotType, schemaIndex: model.schemaIndex, nodeIndex: model.nodeIndex,
        leftDotPosition: model.leftDotPosition, rightDotPosition: model.rightDotPosition, relation: model.relation,
        tableId: model.tableId, columnId: model.columnId
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [dotType, schemaIndex, nodeIndex, leftDotPosition, rightDotPosition, relation, tableId, columnId];
}
