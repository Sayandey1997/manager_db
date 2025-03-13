import 'package:equatable/equatable.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/dot_pan_end_model.dart';
import 'package:sql_manager/modules/home/model/hover_arrow_model.dart';
import 'package:sql_manager/modules/home/model/node_tap_model.dart';
import 'package:sql_manager/modules/home/model/path_relationShip_model.dart';
import 'package:sql_manager/modules/home/model/position_dot_type_model.dart';
import 'package:sql_manager/modules/home/model/selection_arrow_model.dart';
import 'package:sql_manager/modules/home/model/table_model_class.dart';

class HomeState extends Equatable {
  const HomeState({
    this.successMessage,
    this.errorMessage,
    this.selectedSchemaTableModel,
    this.isFetchingData,
    this.expandedNodes = const {},
    this.hoverNodes = const {},
    this.tableHoverNodes = const {},
    this.selectedRowId,
    this.selectedTableIndex,
    this.hoverArrowTapModel,
    this.hoverArrowPullModel,
    this.pathRelationShipModel,
    this.nodeTapModelWithRelationPath = const [],
    this.dotPanStartNotifierState = const [],
    this.dotPanEndNotifierState = const [],
    this.selectionArrowTapModel,
    this.selectionArrowPullModel,
    this.isScalable = true,
    this.tableModelClassList = const [],
  });

  final String? successMessage;
  final String? errorMessage;
  final TableModelClass? selectedSchemaTableModel;
  final bool? isFetchingData;
  final Map<int, bool> expandedNodes;
  final Map<int, bool> hoverNodes;
  final Map<int, bool> tableHoverNodes;
  final int? selectedRowId;
  final int? selectedTableIndex;
  final HoverArrowModel? hoverArrowTapModel;
  final HoverArrowModel? hoverArrowPullModel;
  final PathRelationShipModel? pathRelationShipModel;
  final List<List<NodeTapModel?>> nodeTapModelWithRelationPath;
  final List<DotPanEndModel?> dotPanStartNotifierState;
  final List<DotPanEndModel?> dotPanEndNotifierState;
  final SelectionArrowModel? selectionArrowTapModel;
  final SelectionArrowModel? selectionArrowPullModel;
  final bool? isScalable;
  final List<TableModelClass> tableModelClassList;

  HomeState copyWith(
          {String? successMessage,
          String? errorMessage,
            TableModelClass? selectedSchemaTableModel,
          bool? isFetchingData,
          Map<int, bool>? expandedNodes,
          Map<int, bool>? hoverNodes,
          Map<int, bool>? tableHoverNodes,
          int? selectedRowId,
          int? selectedTableIndex,
          HoverArrowModel? hoverArrowTapModel,
          HoverArrowModel? hoverArrowPullModel,
          PathRelationShipModel? pathRelationShipModel,
          List<List<NodeTapModel?>>? nodeTapModelWithRelationPath,
          List<DotPanEndModel?>? dotPanStartNotifierState,
          List<DotPanEndModel?>? dotPanEndNotifierState,
          List<List<PositionDotTypeModel>>? dotPositionsNotifierState,
          SelectionArrowModel? selectionArrowTapModel,
          SelectionArrowModel? selectionArrowPullModel,
          bool? isScalable,
          List<TableModelClass>? tableModelClassList}) =>
      HomeState(
          successMessage: successMessage ?? this.successMessage,
          errorMessage: errorMessage ?? this.errorMessage,
          selectedSchemaTableModel:
              selectedSchemaTableModel ?? this.selectedSchemaTableModel,
          isFetchingData: isFetchingData ?? this.isFetchingData,
          expandedNodes: expandedNodes ?? this.expandedNodes,
          hoverNodes: hoverNodes ?? this.hoverNodes,
          tableHoverNodes: tableHoverNodes ?? this.tableHoverNodes,
          selectedRowId: selectedRowId ?? this.selectedRowId,
          selectedTableIndex: selectedTableIndex ?? this.selectedTableIndex,
          hoverArrowTapModel: hoverArrowTapModel,
          hoverArrowPullModel: hoverArrowPullModel,
          pathRelationShipModel: pathRelationShipModel,
          nodeTapModelWithRelationPath:
              nodeTapModelWithRelationPath ?? this.nodeTapModelWithRelationPath,
          dotPanStartNotifierState:
              dotPanStartNotifierState ?? this.dotPanStartNotifierState,
          dotPanEndNotifierState:
              dotPanEndNotifierState ?? this.dotPanEndNotifierState,
          selectionArrowTapModel:
              selectionArrowTapModel ?? this.selectionArrowTapModel,
          selectionArrowPullModel:
              selectionArrowPullModel ?? this.selectionArrowPullModel,
          isScalable: isScalable ?? this.isScalable,
          tableModelClassList: tableModelClassList ?? this.tableModelClassList);

  @override
  List<Object?> get props => [
        successMessage,
        errorMessage,
        selectedSchemaTableModel,
        isFetchingData,
        expandedNodes,
        hoverNodes,
        tableHoverNodes,
        selectedRowId,
        selectedTableIndex,
        hoverArrowTapModel,
        hoverArrowPullModel,
        pathRelationShipModel,
        nodeTapModelWithRelationPath,
        dotPanStartNotifierState,
        dotPanEndNotifierState,
        selectionArrowTapModel,
        selectionArrowPullModel,
        isScalable,
        tableModelClassList
      ];
}
