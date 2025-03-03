import 'package:equatable/equatable.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/dot_pan_end_model.dart';
import 'package:sql_manager/modules/home/model/hover_arrow_model.dart';
import 'package:sql_manager/modules/home/model/node_tap_model.dart';
import 'package:sql_manager/modules/home/model/path_relationShip_model.dart';
import 'package:sql_manager/modules/home/model/position_dot_type_model.dart';
import 'package:sql_manager/modules/home/model/selection_arrow_model.dart';


class HomeEvent extends Equatable {

  @override
  List<Object?> get props => [];
}

class GetDatabaseEvent extends HomeEvent {}

class SelectTableEvent extends HomeEvent {
  final DatabaseModel? selectedSchemaTableModel;
  SelectTableEvent({this.selectedSchemaTableModel});

  @override
  List<Object?> get props => [selectedSchemaTableModel];
}


class ToggleExpansionEvent extends HomeEvent {
  final int nodeId;
  ToggleExpansionEvent(this.nodeId);
  @override
  List<Object?> get props => [nodeId];
}

class SelectColumnEvent extends HomeEvent{
  final int? selectedRowId;
  SelectColumnEvent(this.selectedRowId);
  @override
  List<Object?> get props => [selectedRowId];
}

class SelectBothColumnAndTable extends HomeEvent{
  final int? selectedRowId;
  final DatabaseModel? selectedSchemaTableModel;
  SelectBothColumnAndTable(this.selectedRowId, this.selectedSchemaTableModel);
  @override
  List<Object?> get props => [selectedRowId,selectedSchemaTableModel];
}

class HoverArrow extends HomeEvent{
  final HoverArrowModel? hoverArrowTapModel;
  HoverArrow(this.hoverArrowTapModel);
  @override
  List<Object?> get props => [hoverArrowTapModel];
}

class HoverPullingArrow extends HomeEvent{
  final HoverArrowModel? hoverArrowPullModel;
  HoverPullingArrow(this.hoverArrowPullModel);
  @override
  List<Object?> get props => [hoverArrowPullModel];
}

class PathRelation extends HomeEvent{
  final PathRelationShipModel? pathRelationShipModel;
  PathRelation(this.pathRelationShipModel);
  @override
  List<Object?> get props => [pathRelationShipModel];
}
class NodeTapModelWithRelationPathEvent extends HomeEvent{
  final  List<List<NodeTapModel?>>? nodeTapModelWithRelationPath;
  NodeTapModelWithRelationPathEvent(this.nodeTapModelWithRelationPath);
  @override
  List<Object?> get props => [nodeTapModelWithRelationPath];
}

class UpdateRelationEvent extends HomeEvent{
  final  int relationIndex;
  final String relation;
  final String type;
  UpdateRelationEvent({
    required this.relationIndex,
    required this.relation,
    required this.type,
  });
  @override
  List<Object?> get props => [relationIndex,relation,type];
}


class DotPanEndNotifierEvent extends HomeEvent{
  final  List<DotPanEndModel?>? dotPanEndNotifierList;
  DotPanEndNotifierEvent(this.dotPanEndNotifierList);
  @override
  List<Object?> get props => [dotPanEndNotifierList];
}

class SelectionTapArrow extends HomeEvent{
  final SelectionArrowModel? selectionArrowTapModel;
  SelectionTapArrow(this.selectionArrowTapModel);
  @override
  List<Object?> get props => [selectionArrowTapModel];
}

class SelectionPullingArrow extends HomeEvent{
  final SelectionArrowModel? selectionArrowPullModel;
  SelectionPullingArrow(this.selectionArrowPullModel);
  @override
  List<Object?> get props => [selectionArrowPullModel];
}

class UpdateScalableEvent extends HomeEvent{
  final bool? isScalable;
  UpdateScalableEvent({this.isScalable});
  @override
  List<Object?> get props => [isScalable];
}






