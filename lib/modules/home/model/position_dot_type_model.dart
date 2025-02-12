import 'dart:ui';

class PositionDotTypeModel {
  final Offset offset;
  final String dotType;
  final int schemaIndex;
  final int nodeIndex;

  PositionDotTypeModel(this.offset, this.dotType, this.schemaIndex, this.nodeIndex);

  @override
  String toString() {
    return "{offset: $offset, dotType: $dotType, schemaIndex: $schemaIndex, nodeIndex: $nodeIndex}";
  }
}
