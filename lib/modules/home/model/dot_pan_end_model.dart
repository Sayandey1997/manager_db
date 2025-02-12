import 'dart:ui';

class DotPanEndModel {
  final int schemaIndex;
  final String dotType;
  final int nodeIndex;
  final Offset leftDotPosition;
  final Offset rightDotPosition;
  final String relation;


  DotPanEndModel({required this.dotType, required this.schemaIndex, required this.nodeIndex, required this.leftDotPosition, required this.rightDotPosition, required this.relation});
}
