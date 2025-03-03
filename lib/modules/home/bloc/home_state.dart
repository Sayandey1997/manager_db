import 'package:equatable/equatable.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/dot_pan_end_model.dart';
import 'package:sql_manager/modules/home/model/hover_arrow_model.dart';
import 'package:sql_manager/modules/home/model/node_tap_model.dart';
import 'package:sql_manager/modules/home/model/path_relationShip_model.dart';
import 'package:sql_manager/modules/home/model/position_dot_type_model.dart';
import 'package:sql_manager/modules/home/model/selection_arrow_model.dart';

class HomeState extends Equatable {
  const HomeState({this.successMessage, this.errorMessage, this.databaseModel, this.selectedSchemaTableModel, this.isFetchingData,
    this.expandedNodes = const {}, this.selectedRowId, this.hoverArrowTapModel, this.hoverArrowPullModel, this.pathRelationShipModel,
    this.nodeTapModelWithRelationPath= const [], this.dotPanEndNotifierState= const [], this.selectionArrowTapModel, this.selectionArrowPullModel,
    this.isScalable = true
  });

  final String? successMessage;
  final String? errorMessage;
  final List<DatabaseModel>? databaseModel;
  final DatabaseModel? selectedSchemaTableModel;
  final bool? isFetchingData;
  final Map<int, bool> expandedNodes;
  final int? selectedRowId;
  final HoverArrowModel? hoverArrowTapModel;
  final HoverArrowModel? hoverArrowPullModel;
  final PathRelationShipModel? pathRelationShipModel;
  final List<List<NodeTapModel?>> nodeTapModelWithRelationPath;
  final List<DotPanEndModel?> dotPanEndNotifierState;
  final SelectionArrowModel? selectionArrowTapModel;
  final SelectionArrowModel? selectionArrowPullModel;
  final bool? isScalable;




  HomeState copyWith({
    String? successMessage,
    String? errorMessage,
    List<DatabaseModel>? databaseModel,
    DatabaseModel? selectedSchemaTableModel,
    bool? isFetchingData,
    Map<int, bool>? expandedNodes,
    int? selectedRowId,
    HoverArrowModel? hoverArrowTapModel,
    HoverArrowModel? hoverArrowPullModel,
    PathRelationShipModel? pathRelationShipModel,
    List<List<NodeTapModel?>>? nodeTapModelWithRelationPath,
    List<DotPanEndModel?>? dotPanEndNotifierState,
    List<List<PositionDotTypeModel>>? dotPositionsNotifierState,
    SelectionArrowModel? selectionArrowTapModel,
    SelectionArrowModel? selectionArrowPullModel,
    bool? isScalable
  }) => HomeState(
      successMessage: successMessage ?? this.successMessage,
      errorMessage: errorMessage ?? this.errorMessage,
      databaseModel: databaseModel ?? this.databaseModel,
      selectedSchemaTableModel: selectedSchemaTableModel ?? this.selectedSchemaTableModel ,
      isFetchingData: isFetchingData ?? this.isFetchingData,
      expandedNodes: expandedNodes ?? this.expandedNodes,
      selectedRowId: selectedRowId ?? this.selectedRowId,
      hoverArrowTapModel: hoverArrowTapModel,
      hoverArrowPullModel: hoverArrowPullModel,
      pathRelationShipModel: pathRelationShipModel,
      nodeTapModelWithRelationPath: nodeTapModelWithRelationPath ?? this.nodeTapModelWithRelationPath,
      dotPanEndNotifierState: dotPanEndNotifierState ?? this.dotPanEndNotifierState,
      selectionArrowTapModel: selectionArrowTapModel ?? this.selectionArrowTapModel,
      selectionArrowPullModel: selectionArrowPullModel ?? this.selectionArrowPullModel,
      isScalable: isScalable ?? this.isScalable
  );

  @override
  List<Object?> get props => [successMessage, errorMessage, databaseModel, selectedSchemaTableModel, isFetchingData,
    expandedNodes, selectedRowId, hoverArrowTapModel, hoverArrowPullModel, pathRelationShipModel, nodeTapModelWithRelationPath,
    dotPanEndNotifierState, selectionArrowTapModel, selectionArrowPullModel, isScalable];
}

