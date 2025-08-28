import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browser_sort_key_list.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/model/NewDashboardSearchDataModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_dropdown_value.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/database_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/hover_arrow_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_database_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/path_relationShip_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/position_dot_type_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/selection_arrow_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_position_model.dart';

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
    this.tablePositions = const {},
    this.tableColumnHeightWidth = const [],
    this.nodeTapNotifier= const [],
    this.databaseList = const [],
    this.isDBLoading = false,
    this.tableListMap= const {},
    this.isTableLoadingMap= const {},
    this.columnListMap= const {},
    this.structureListMap= const {},
    this.indexesListMap= const {},
    this.isColumnLoadingMap= const {},
    this.databaseExpandedNodes= const {},
    this.selectedTable,
    this.isBrowseLoadingMap= const {},
    this.isStructureLoadingMap= const {},
    this.browseDataMap= const {},
    this.bottomPanelHeight= 200.0,
    this.shortByBrowserKeyListMap= const {},
    this.isShortByBrowserKeyLoadingMap= const {},
    this.newDashboardInsertModelList= const [],
    this.isInsertDataLoading=false,
    this.primaryKeyListMap= const {},
    this.addTableModelClassList= const [],
    this.createTableColumnLoading= false,
    this.editStructureModelClassList= const [],
    this.isStructureEditErrorMap= const {},
    this.isStructurePreviewErrorMap= const {},
    this.isStructurePreviewLoadingMap= const {},
    this.editStructureLoading= false,
    this.createTableDropdownList,
    this.createTableDropdownListLoading=false,
    this.newDashboardSearchModelList= const [],
    this.isSearchDataLoading=false,
    this.isEditStructurePreviewErrorMap= const {},
    this.isEditStructurePreviewLoadingMap= const {},
    this.databaseDetails,
    this.isSchemaLoading=false,
    this.isSchemaSaveLoading=false,
    this.isCreateTableLoading=false,
    this.isCreateTableQueryLoading=false,
    this.isCreateTableErrorQueryLoading=false,
    this.isDbCreateLoading=false,
    this.renameTableLoading=false,
    this.tableDeleteLoading=false,
    this.isCreateTableError=true,
    this.isDbCreateErrorLoading=true,
    this.isExportLoading=false,
    this.isTableImportLoading=false,
    this.createNewTable=false

  });

  final TableDetails? selectedSchemaTableModel;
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
  final Map<String,List<TablePositionModel>> tablePositions;


  final List<TableColumnHeightWidthModel>  tableColumnHeightWidth;
  final List<NodeTapModel> nodeTapNotifier;

  //for schema
  final DatabaseDetails? databaseDetails;
  final bool? isSchemaLoading;
  final bool? isSchemaSaveLoading;
  //for database list
  final List<Database> databaseList;
  final bool? isDBLoading;
  final Map<String, bool> databaseExpandedNodes;
  //for  table list
  final Map<String, List<Tables>> tableListMap;
  final Map<String, bool> isTableLoadingMap;
  final Map<String, bool> expandedNodes;
  final bool isCreateTableLoading;
  final bool isCreateTableQueryLoading;
  final bool isCreateTableErrorQueryLoading;
  //for column list
  final Map<String,List<Columns>> columnListMap;
  final Map<String,List<Index>> indexesListMap;
  final Map<String,List<PrimaryKeys>> primaryKeyListMap;
  final Map<String, bool> isColumnLoadingMap;
  // for table selection
  final Tables? selectedTable;
  final String? selectedRowId;
  //for table hover
  final Map<String, bool> tableHoverNodes;
  //for column hover
  final Map<String, bool> hoverNodes;
  // for browse list
  final Map<String,BrowseDataModel> browseDataMap;
  final Map<String, bool> isBrowseLoadingMap;
  final Map<String, List<SortKey>> shortByBrowserKeyListMap;
  final Map<String, bool> isShortByBrowserKeyLoadingMap;
  // for structure list loading
  final Map<String, bool> isStructureLoadingMap;
  final Map<String,List<Columns>> structureListMap;
  // for edit view
  final List<ColumnModelClass> editStructureModelClassList;
  final Map<String, bool> isStructureEditErrorMap;
  final Map<String,bool> isStructurePreviewErrorMap;
  final Map<String,bool> isStructurePreviewLoadingMap;

  final Map<String,bool> isEditStructurePreviewErrorMap;
  final Map<String,bool> isEditStructurePreviewLoadingMap;
  final bool editStructureLoading;
  final bool isDbCreateLoading;
  final bool isDbCreateErrorLoading;
  final bool renameTableLoading;
  final bool tableDeleteLoading;
  final bool? isCreateTableError;

  // for insert view
  final List<List<NewDashboardInsertDataModel>> newDashboardInsertModelList;
  final bool isInsertDataLoading;
  // for table creation
  final List<TableModelClass> addTableModelClassList;
  final bool createTableColumnLoading;
  final List<CreateTableDropdownList>? createTableDropdownList;
  final bool createTableDropdownListLoading;
  // for search view
  final List<List<NewDashboardSearchDataModel>> newDashboardSearchModelList;
  final bool isSearchDataLoading;

  final double bottomPanelHeight;

  final bool isExportLoading;
  final bool isTableImportLoading;
  final createNewTable;


  HomeState copyWith(
          {
          TableDetails? selectedSchemaTableModel,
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
          Map<String,List<TablePositionModel>>? tablePositions,
          List<TableColumnHeightWidthModel>? tableColumnHeightWidth,
          List<NodeTapModel>? nodeTapNotifier,
          DatabaseDetails? databaseDetails,
          bool? isSchemaLoading,
          bool? isSchemaSaveLoading,
          List<Database>? databaseList,
          bool? isDBLoading,
          Map<String, List<Tables>>? tableListMap,
          Map<String, bool>? isTableLoadingMap,
          Map<String, List<Columns>>? columnListMap,
          Map<String, List<Columns>>? structureListMap,
          Map<String,List<Index>>? indexesListMap,
          Map<String,List<PrimaryKeys>>? primaryKeyListMap,
          Map<String, bool>? isColumnLoadingMap,
          Map<String, bool>? databaseExpandedNodes,
          Tables? selectedTable,
          Map<String,List<BrowseData>>? browseDataListMap,
          Map<String, bool>? isBrowseLoadingMap,
          Map<String, bool>? isStructureLoadingMap,
          Map<String,BrowseDataModel>? browseDataMap,
          double? bottomPanelHeight,
          Map<String, List<SortKey>>? shortByBrowserKeyListMap,
          Map<String, bool>? isShortByBrowserKeyLoadingMap,
          List<List<NewDashboardInsertDataModel>>? newDashboardInsertModelList,
          bool? isInsertDataLoading,
          List<TableModelClass>? addTableModelClassList,
          bool? createTableColumnLoading,
          List<ColumnModelClass>? editStructureModelClassList,
          bool? editStructureLoading,
          List<CreateTableDropdownList>? createTableDropdownList,
          bool? createTableDropdownListLoading,
          Map<String, bool>? isStructureEditErrorMap,
          Map<String,bool>? isStructurePreviewErrorMap,
          Map<String,bool>? isStructurePreviewLoadingMap,
          List<List<NewDashboardSearchDataModel>>? newDashboardSearchModelList,
          bool? isSearchDataLoading,
          Map<String,bool>? isEditStructurePreviewErrorMap,
          Map<String,bool>? isEditStructurePreviewLoadingMap,
          bool? isCreateTableLoading,
          bool? isCreateTableError,
          bool? isCreateTableQueryLoading,
          bool? isCreateTableErrorQueryLoading,
          bool? isDbCreateLoading,
          bool? renameTableLoading,
          bool? tableDeleteLoading,
          bool? isDbCreateErrorLoading,
          bool? isExportLoading,
          bool? isTableImportLoading,
          bool? createNewTable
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
          nodeTapModelWithRelationPath: nodeTapModelWithRelationPath ?? this.nodeTapModelWithRelationPath,
          dotPanStartNotifierState: dotPanStartNotifierState ?? this.dotPanStartNotifierState,
          dotPanEndNotifierState: dotPanEndNotifierState ?? this.dotPanEndNotifierState,
          dotPositionsNotifierState: dotPositionsNotifierState ?? this.dotPositionsNotifierState,
          selectionArrowTapModel: selectionArrowTapModel ?? this.selectionArrowTapModel,
          selectionArrowPullModel: selectionArrowPullModel ?? this.selectionArrowPullModel,
          isScalable: isScalable ?? this.isScalable,
          tableModelClassList: tableModelClassList ?? this.tableModelClassList,
          tablePositions: tablePositions ?? this.tablePositions,
          tableColumnHeightWidth: tableColumnHeightWidth ?? this.tableColumnHeightWidth,
          nodeTapNotifier: nodeTapNotifier?? this.nodeTapNotifier,
          databaseList: databaseList?? this.databaseList,
          isDBLoading: isDBLoading?? this.isDBLoading,
          tableListMap: tableListMap?? this.tableListMap,
          isTableLoadingMap: isTableLoadingMap?? this.isTableLoadingMap,
          columnListMap: columnListMap?? this.columnListMap,
          structureListMap: structureListMap?? this.structureListMap,
          indexesListMap: indexesListMap?? this.indexesListMap,
          primaryKeyListMap: primaryKeyListMap?? this.primaryKeyListMap,
          isColumnLoadingMap: isColumnLoadingMap?? this.isColumnLoadingMap,
          databaseExpandedNodes: databaseExpandedNodes?? this.databaseExpandedNodes,
          selectedTable: selectedTable?? this.selectedTable,
          isBrowseLoadingMap: isBrowseLoadingMap?? this.isBrowseLoadingMap,
          isStructureLoadingMap: isStructureLoadingMap?? this.isStructureLoadingMap,
          browseDataMap: browseDataMap?? this.browseDataMap,
          bottomPanelHeight: bottomPanelHeight?? this.bottomPanelHeight,
          shortByBrowserKeyListMap: shortByBrowserKeyListMap?? this.shortByBrowserKeyListMap,
          isShortByBrowserKeyLoadingMap: isShortByBrowserKeyLoadingMap?? this.isShortByBrowserKeyLoadingMap,
          newDashboardInsertModelList: newDashboardInsertModelList?? this.newDashboardInsertModelList,
          isInsertDataLoading: isInsertDataLoading?? this.isInsertDataLoading,
          addTableModelClassList: addTableModelClassList?? this.addTableModelClassList,
          createTableColumnLoading: createTableColumnLoading?? this.createTableColumnLoading,
          editStructureModelClassList: editStructureModelClassList?? this.editStructureModelClassList,
          editStructureLoading: editStructureLoading?? this.editStructureLoading,
          createTableDropdownList: createTableDropdownList?? this.createTableDropdownList,
          createTableDropdownListLoading: createTableDropdownListLoading?? this.createTableDropdownListLoading,
          isStructureEditErrorMap: isStructureEditErrorMap?? this.isStructureEditErrorMap,
          isStructurePreviewErrorMap: isStructurePreviewErrorMap?? this.isStructurePreviewErrorMap,
          isStructurePreviewLoadingMap: isStructurePreviewLoadingMap?? this.isStructurePreviewLoadingMap,
          newDashboardSearchModelList: newDashboardSearchModelList?? this.newDashboardSearchModelList,
          isSearchDataLoading: isSearchDataLoading?? this.isSearchDataLoading,
          isEditStructurePreviewErrorMap: isEditStructurePreviewErrorMap?? this.isEditStructurePreviewErrorMap,
          isEditStructurePreviewLoadingMap: isEditStructurePreviewLoadingMap?? this.isEditStructurePreviewLoadingMap,
          databaseDetails:databaseDetails?? this.databaseDetails,
          isSchemaLoading: isSchemaLoading?? this.isSchemaLoading,
          isSchemaSaveLoading: isSchemaSaveLoading?? this.isSchemaSaveLoading,
          isCreateTableLoading: isCreateTableLoading?? this.isCreateTableLoading,
          isCreateTableQueryLoading: isCreateTableQueryLoading?? this.isCreateTableQueryLoading,
          isCreateTableErrorQueryLoading: isCreateTableErrorQueryLoading?? this.isCreateTableErrorQueryLoading,
          isDbCreateLoading: isDbCreateLoading?? this.isDbCreateLoading,
          renameTableLoading: renameTableLoading?? this.renameTableLoading,
          tableDeleteLoading: tableDeleteLoading?? this.tableDeleteLoading,
          isCreateTableError: isCreateTableError?? this.isCreateTableError,
          isDbCreateErrorLoading: isDbCreateErrorLoading?? this.isDbCreateErrorLoading,
          isExportLoading: isExportLoading?? this.isExportLoading,
        isTableImportLoading: isTableImportLoading?? this.isTableImportLoading,
        createNewTable: createNewTable?? this.createNewTable,
      );

  @override
  List<Object?> get props => [selectedSchemaTableModel,expandedNodes,
    sqlColumnSelectionNode, hoverNodes, tableHoverNodes, selectedRowId, hoverArrowTapModel, hoverArrowPullModel,
    pathRelationShipModel, nodeTapModelWithRelationPath, dotPanStartNotifierState, dotPanEndNotifierState,
    dotPositionsNotifierState, selectionArrowTapModel, selectionArrowPullModel, isScalable, tableModelClassList,
    tablePositions, tableColumnHeightWidth, nodeTapNotifier, databaseList, isDBLoading, tableListMap,
    isTableLoadingMap, columnListMap,structureListMap,indexesListMap,primaryKeyListMap,isColumnLoadingMap,
    databaseExpandedNodes, selectedTable, isBrowseLoadingMap,isStructureLoadingMap, browseDataMap, bottomPanelHeight,
    shortByBrowserKeyListMap, isShortByBrowserKeyLoadingMap, newDashboardInsertModelList, isInsertDataLoading,
    addTableModelClassList, createTableColumnLoading, editStructureModelClassList, editStructureLoading,
    createTableDropdownList, createTableDropdownListLoading, isStructureEditErrorMap,isStructurePreviewErrorMap,
    isStructurePreviewLoadingMap, newDashboardSearchModelList, isSearchDataLoading,isEditStructurePreviewErrorMap,
    isEditStructurePreviewLoadingMap,databaseDetails,isSchemaLoading,isSchemaSaveLoading,isCreateTableLoading,
    isCreateTableQueryLoading,isCreateTableErrorQueryLoading, isDbCreateLoading, renameTableLoading, tableDeleteLoading,
    isCreateTableError,isDbCreateErrorLoading,isExportLoading,isTableImportLoading,createNewTable
  ];
}
