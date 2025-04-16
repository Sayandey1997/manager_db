import 'package:equatable/equatable.dart';
import 'package:quick_diagram/home/model/dot_pan_end_model.dart';
import 'package:quick_diagram/home/model/hover_arrow_model.dart';
import 'package:quick_diagram/home/model/new_column_model.dart';
import 'package:quick_diagram/home/model/new_database_model.dart';
import 'package:quick_diagram/home/model/new_table_model_class.dart';
import 'package:quick_diagram/home/model/node_tap_model.dart';
import 'package:quick_diagram/home/model/path_relationShip_model.dart';
import 'package:quick_diagram/home/model/position_dot_type_model.dart';
import 'package:quick_diagram/home/model/selection_arrow_model.dart';
import 'package:quick_diagram/home/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/model/table_model_class.dart';
import 'package:quick_diagram/home/model/table_position_model.dart';

class HomeState extends Equatable {
  const HomeState({
    this.selectedSchemaTableModel,
    this.expandedNodes = const {},
    this.sqlColumnSelectionNode = const {},
    this.hoverNodes = const {},
    this.tableHoverNodes = const {},
    this.selectedRowId,
    this.hoverArrowTapModel,
    this.hoverArrowPullModel,
    this.pathRelationShipModel,
    this.nodeTapModelWithRelationPath = const [],
    this.dotPanStartNotifierState = const [],
    this.dotPanEndNotifierState = const [],
    this.dotPositionsNotifierState = const [],
    this.selectionArrowTapModel,
    this.selectionArrowPullModel,
    this.isScalable = true,
    this.tableModelClassList = const [],
    this.tablePositions = const [],
    this.tableColumnHeightWidth = const [],
    this.nodeTapNotifier= const [],
    this.databaseList = const [],
    this.isDBLoading = false,
    this.tablesList= const [],
    this.tableListMap= const {},
    this.isTableLoading = false,
    this.columnList= const [],
    this.columnListMap= const {},
    this.isColumnLoading = false,
    this.databaseExpandedNodes= const {},
    this.selectedTable

  });

  final TableModelClass? selectedSchemaTableModel;
  final Map<String, bool> expandedNodes;
  final Map<String, bool> sqlColumnSelectionNode;
  final HoverArrowModel? hoverArrowTapModel;
  final HoverArrowModel? hoverArrowPullModel;
  final PathRelationShipModel? pathRelationShipModel;
  final List<List<NodeTapModel?>> nodeTapModelWithRelationPath;
  final List<DotPanEndModel?> dotPanStartNotifierState;
  final List<DotPanEndModel?> dotPanEndNotifierState;
  final List<List<PositionDotTypeModel>> dotPositionsNotifierState;
  final SelectionArrowModel? selectionArrowTapModel;
  final SelectionArrowModel? selectionArrowPullModel;
  final bool? isScalable;
  final List<TableModelClass> tableModelClassList;
  final List<TablePositionModel> tablePositions;
  final List<TableColumnHeightWidthModel> tableColumnHeightWidth;
  final List<NodeTapModel> nodeTapNotifier;

  //for database list
  final List<Database> databaseList;
  final bool? isDBLoading;
  //for  table list
  final List<Tables> tablesList;
  final Map<String, List<Tables>> tableListMap;
  final bool? isTableLoading;
  //for column list
  final List<Columns> columnList;
  final Map<String,List<Columns>> columnListMap;
  final bool? isColumnLoading;
  final Map<String, bool> databaseExpandedNodes;
  // for table selection
  final Tables? selectedTable;
  final String? selectedRowId;
  //for table hover
  final Map<String, bool> tableHoverNodes;
  //for column hover
  final Map<String, bool> hoverNodes;



  HomeState copyWith(
          {
          TableModelClass? selectedSchemaTableModel,
          Map<String, bool>? expandedNodes,
          Map<String, bool>?  sqlColumnSelectionNode,
          Map<String, bool>? hoverNodes,
          Map<String, bool>? tableHoverNodes,
          String? selectedRowId,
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
          List<TableModelClass>? tableModelClassList,
          List<TablePositionModel>? tablePositions,
          List<TableColumnHeightWidthModel>? tableColumnHeightWidth,
          List<NodeTapModel>? nodeTapNotifier,
          List<Database>? databaseList,
          bool? isDBLoading,
          List<Tables>? tablesList,
          Map<String, List<Tables>>? tableListMap,
          bool? isTableLoading,
          List<Columns>? columnList,
          Map<String, List<Columns>>? columnListMap,
          bool? isColumnLoading,
          Map<String, bool>? databaseExpandedNodes,
          Tables? selectedTable

          }
      ) =>
      HomeState(
          selectedSchemaTableModel:
              selectedSchemaTableModel ?? this.selectedSchemaTableModel,
          expandedNodes: expandedNodes ?? this.expandedNodes,
          sqlColumnSelectionNode: sqlColumnSelectionNode ?? this.sqlColumnSelectionNode,
          hoverNodes: hoverNodes ?? this.hoverNodes,
          tableHoverNodes: tableHoverNodes ?? this.tableHoverNodes,
          selectedRowId: selectedRowId ?? this.selectedRowId,
          hoverArrowTapModel: hoverArrowTapModel,
          hoverArrowPullModel: hoverArrowPullModel,
          pathRelationShipModel: pathRelationShipModel,
          nodeTapModelWithRelationPath:
              nodeTapModelWithRelationPath ?? this.nodeTapModelWithRelationPath,
          dotPanStartNotifierState:
              dotPanStartNotifierState ?? this.dotPanStartNotifierState,
          dotPanEndNotifierState:
              dotPanEndNotifierState ?? this.dotPanEndNotifierState,
          dotPositionsNotifierState:
              dotPositionsNotifierState ?? this.dotPositionsNotifierState,
          selectionArrowTapModel:
              selectionArrowTapModel ?? this.selectionArrowTapModel,
          selectionArrowPullModel:
              selectionArrowPullModel ?? this.selectionArrowPullModel,
          isScalable: isScalable ?? this.isScalable,
          tableModelClassList: tableModelClassList ?? this.tableModelClassList,
          tablePositions: tablePositions ?? this.tablePositions,
          tableColumnHeightWidth: tableColumnHeightWidth ?? this.tableColumnHeightWidth,
          nodeTapNotifier: nodeTapNotifier?? this.nodeTapNotifier,
          databaseList: databaseList?? this.databaseList,
          isDBLoading: isDBLoading?? this.isDBLoading,
          tablesList: tablesList?? this.tablesList,
          tableListMap: tableListMap?? this.tableListMap,
          isTableLoading: isTableLoading?? this.isTableLoading,
          columnList: columnList?? this.columnList,
          columnListMap: columnListMap?? this.columnListMap,
          isColumnLoading: isColumnLoading?? this.isColumnLoading,
          databaseExpandedNodes: databaseExpandedNodes?? this.databaseExpandedNodes,
          selectedTable: selectedTable?? this.selectedTable

      );

  @override
  List<Object?> get props => [selectedSchemaTableModel,expandedNodes,
        sqlColumnSelectionNode, hoverNodes, tableHoverNodes, selectedRowId, hoverArrowTapModel, hoverArrowPullModel,
        pathRelationShipModel, nodeTapModelWithRelationPath, dotPanStartNotifierState, dotPanEndNotifierState,
        dotPositionsNotifierState, selectionArrowTapModel, selectionArrowPullModel, isScalable, tableModelClassList,
        tablePositions, tableColumnHeightWidth, nodeTapNotifier, databaseList, isDBLoading, tablesList, tableListMap,
        isTableLoading, columnList,columnListMap, isColumnLoading, databaseExpandedNodes, selectedTable
  ];
}
