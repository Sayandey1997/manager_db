import 'dart:async';
import 'dart:ui';
//import 'dart:js_interop' as js;
import 'package:flutter/foundation.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
//import 'package:web/web.dart' as web;
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_update_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browser_sort_key_list.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/DeleteTableModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/create_db_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/model/NewDashboardSearchDataModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/model/structure_data_update_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/new_dashboard_structure_view.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/copy_table_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_dropdown_value.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_preview_query.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/rename_table_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/arrow_creation_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/database_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_database_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/position_dot_type_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/schema_design_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/selection_arrow_model.dart';
import 'package:kuick_diagram/home/repositories/home_repo.dart';
import 'package:kuick_diagram/home/schema_screen/model/set_table_position_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:kuick_diagram/home/schema_screen/schema_screen.dart';

import '../../Common/helper/navigation_history/nav_history.dart';


class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepo _homeRepo = HomeRepo();
  HomeBloc() : super(const HomeState()) {
    on<SelectTableEvent>(_onSelect);
    on<ToggleExpansionEvent>(_onExpandedTile);
    on<SqlColumnSelectionEvent>(_onSqlColumnSelection);
    on<HoverNodeEvent>(_onHoverTile);
    on<HoverTableEvent>(_onHoverTable);
    on<SelectColumnEvent>(_onRowSelect);
    on<SelectBothColumnAndTable>(_onRowTableSelect);
    on<HoverArrow>(_onArrowHover);
    on<HoverPullingArrow>(_onArrowPullHover);
    on<PathRelation>(_onPathRelation);
    on<NodeTapModelWithRelationPathEvent>(_onNodeTapModelWithRelationPath);
    on<UpdateRelationEvent>(_onUpdateTapRelation);
    on<DotPanStartNotifierEvent>(_onDotPanStartNotifier);
    on<DotPanEndNotifierEvent>(_onDotPanEndNotifier);
    on<DotPositionsNotifierEvent>(_onDotPositionsNotifier);

    on<SelectionTapArrow>(_onArrowTapSelect);
    on<SelectionPullingArrow>(_onArrowPullSelect);
    on<UpdateScalableEvent>(_onScalableUpdate);
    on<TablePositionsEvent>(_onTablePositions);
    on<UpdateSingleTablePositionEvent>(_onUpdateSingleTablePositionEvent);
    on<RemoveTablePosition>(_onRemoveTablePosition);
    on<TableColumnHeightWidthEvent>(_onTableColumnHeightWidthEvent);
    on<RemoveTableColumnHeightWidth>(_onRemoveTableColumnHeightWidth);
    on<RemoveTableNodeTapModelWithRelationPath>(_onRemoveTableNodeTapModelWithRelationPath);
    on<RemoveColumnNodeTapModelWithRelationPath>(_onRemoveColumnNodeTapModelWithRelationPath);


    on<CreateNewTable>(_onCreateNewTable);
    on<UpdateTableColumn>(_onUpdateColumn);
    on<RemoveTable>(_onRemoveTable);
    on<RemoveTableColumn>(_onRemoveColumn);
    on<UpdateTable>(_onUpdateTable);

    on<DatabaseSchemaEvent>(_onDatabaseSchemaEvent);
    on<DatabaseDetailsRefreshEvent>(_onDatabaseDetailsRefreshEvent);
    on<DatabaseDetailsEvent>(_onDatabaseDetailsEvent);
    on<DatabaseListEvent>(_onDatabaseListEvent);
    on<DatabaseLoadingEvent>(_onDatabaseLoadingEvent);
    on<TablesListEvent>(_onTablesListEvent);
    on<ColumnsListEvent>(_onColumnsListEvent);
    on<BrowseDataEvent>(_onBrowseDataEvent);
    on<BrowseSearchDataEvent>(_onBrowseSearchDataEvent);
    on<SQLDataEvent>(_onSQLDataEvent);
    on<NewDashboardInsertListEvent>(_onNewDashboardInsertListEvent);
    on<NewDashboardInsertListUpdateEvent>(_onNewDashboardInsertListUpdateEvent);
    on<NewDashboardColumnInsertListEvent>(_onNewDashboardColumnInsertListEvent);
    on<BrowserEditEvent>(_onBrowserEditEvent);
    on<BrowserCellEditEvent>(_onBrowserCellEditEvent);
    on<BrowserDeleteEvent>(_onNewDashboardBrowserDeleteEvent);
    on<AddNewTable>(_onAddNewTable);
    on<UpdateNewTable>(_onUpdateNewTable);
    on<NewDashboardSelectEditListEvent>(_onNewDashboardSelectEditListEvent);
    on<NewDashboardUpdateSelectEditListEvent>(_onNewDashboardUpdateSelectEditListEvent);
    on<CreateTableDropDownListEvent>(_onCreateTableDropDownListEvent);
    on<StructurePreviewSQLEvent>(_onStructurePreviewSQLEvent);
    on<CreateTableEvent>(_onCreateTableEvent);
    on<CreateTablePreviewQuery>(_onCreateTablePreviewQuery);
    on<CopyTableEvent>(_onCopyTableEvent);
    on<TableDeleteEvent>(_onTableDeleteEvent);
    on<RenameTableEvent>(_onRenameTableEvent);
    on<EditTableEvent>(_onEditTableEvent);
    on<CreateDBEvent>(_onCreateDBEvent);

    on<StructureListEvent>(_onStructureListEvent);
    on<StructureColumnDeleteEvent>(_onStructureColumnDeleteEvent);
    on<StructureColumnEditEvent>(_onStructureColumnEditEvent);
    on<StructureMoveColumnEvent>(_onStructureMoveColumnEvent);
    on<StructureMoveColumnPreviewEvent>(_onStructureMoveColumnPreviewEvent);
    on<DatabaseToggleExpansionEvent>(_onDatabaseToggleExpansionEvent);
    on<SelectNewTableEvent>(_onSelectNewTable);
    on<SelectBothNewColumnAndTable>(_onSelectBothNewColumnAndTable);
    on<BottomPanelHeight>(_onBottomPanelHeight);
    on<NewDashboardSearchListEvent>(_onNewDashboardSearchListEvent);
    on<SearchDataEvent>(_onSearchDataEvent);

    on<ExportDatabaseEvent>(_onExportDatabaseEvent); //ExportDatabaseEvent
    on<ExportTableEvent>(_onExportTableEvent);//ExportTableEvent
    on<ImportTableEvent>(_onImportTableEvent);

    on<ArrowCreationEvent>(_onArrowCreationEvent);
  }


  FutureOr<void> _onSelect(SelectTableEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedSchemaTableModel: event.selectedSchemaTableModel));
  }
  FutureOr<void> _onExpandedTile(ToggleExpansionEvent event, Emitter<HomeState> emit) {
    final updatedExpansionState = Map<String, bool>.from(state.expandedNodes);
    updatedExpansionState[event.nodeId] = !(updatedExpansionState[event.nodeId] ?? false);

    emit(state.copyWith(expandedNodes: updatedExpansionState));
  }
  FutureOr<void> _onSqlColumnSelection(SqlColumnSelectionEvent event, Emitter<HomeState> emit) {
    final updatedSqlColumnSelectionState = Map<String, bool>.from(state.sqlColumnSelectionNode);
    updatedSqlColumnSelectionState[event.nodeId] = event.nodeValue??false;
    emit(state.copyWith(sqlColumnSelectionNode: updatedSqlColumnSelectionState));
  }
  FutureOr<void> _onHoverTile(HoverNodeEvent event, Emitter<HomeState> emit) {
    final updatedHoverState = Map<String, bool>.from(state.hoverNodes);
    updatedHoverState[event.nodeId] = event.isEntering; /*!(updatedHoverState[event.nodeId] ?? false);*/

    emit(state.copyWith(hoverNodes: updatedHoverState));
  }
  FutureOr<void> _onHoverTable(HoverTableEvent event, Emitter<HomeState> emit) {
    final updatedHoverState = Map<String, bool>.from(state.tableHoverNodes);
    updatedHoverState[event.tableId] = event.isEntering; /*!(updatedHoverState[event.nodeId] ?? false);*/
    emit(state.copyWith(tableHoverNodes: updatedHoverState));
  }
  FutureOr<void> _onRowSelect(SelectColumnEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedRowId: event.selectedRowId));
  }
  FutureOr<void> _onRowTableSelect(SelectBothColumnAndTable event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedRowId: event.selectedRowId, selectedSchemaTableModel: event.selectedSchemaTableModel));
  }
  FutureOr<void> _onArrowHover(HoverArrow event, Emitter<HomeState> emit) {
    emit(state.copyWith(hoverArrowTapModel: event.hoverArrowTapModel));
  }
  FutureOr<void> _onArrowPullHover(HoverPullingArrow event, Emitter<HomeState> emit) {
    emit(state.copyWith(hoverArrowPullModel: event.hoverArrowPullModel));
  }
  FutureOr<void> _onPathRelation(PathRelation event, Emitter<HomeState> emit) {
    emit(state.copyWith(pathRelationShipModel: event.pathRelationShipModel));
    if (event.pathRelationShipModel != null) {
      add(UpdateRelationEvent(relation: event.pathRelationShipModel!.relation, relationIndex: event.pathRelationShipModel!.relationIndex, type: event.pathRelationShipModel!.type, dbId: event.dbId));
    }
  }
  FutureOr<void> _onNodeTapModelWithRelationPath(NodeTapModelWithRelationPathEvent event, Emitter<HomeState> emit) {
    //nodeTapModelWithRelationPaths[event.dbId] = event.nodeTapModelWithRelationPath!;
    emit(state.copyWith(nodeTapModelWithRelationPath: event.nodeTapModelWithRelationPath));
  }
  FutureOr<void> _onUpdateTapRelation(UpdateRelationEvent event, Emitter<HomeState> emit) {
    if(event.type=="tapConnect"){
      List<List<NodeTapModel?>>? tempList = [...state.nodeTapModelWithRelationPath ?? []];

      List<NodeTapModel?> tempTapModelList = [];
      if (tempList.length > event.relationIndex) {
        var nodeTapModelList = tempList[event.relationIndex];

        for (var model in nodeTapModelList) {
          if (model != null) {
            NodeTapModel tempModel = NodeTapModel(
              schemaIndex: model.schemaIndex,
              dotType: model.dotType,
              nodeIndex: model.nodeIndex,
              leftDotPosition: model.leftDotPosition,
              rightDotPosition: model.rightDotPosition,
              relation: event.relation,
              tableId: model.tableId,
              columnId: model.columnId,
              tableName: model.tableName,
              columnName: model.columnName
            );
            tempTapModelList.add(tempModel);
          }
        }
      }
      tempList[event.relationIndex] = tempTapModelList;
      //nodeTapModelWithRelationPaths[event.dbId] = tempList;
      emit(state.copyWith(nodeTapModelWithRelationPath: tempList));
    }else{
      final updatedPanEnds = List<DotPanEndModel?>.from(dotPanEndNotifier.value);
      if(updatedPanEnds.isNotEmpty){
        var item = updatedPanEnds[event.relationIndex];
        if(item!=null){
          DotPanEndModel tempItem = DotPanEndModel(dotType: item.dotType,
              schemaIndex: item.schemaIndex,
              nodeIndex: item.nodeIndex,
              leftDotPosition: item.leftDotPosition,
              rightDotPosition: item.rightDotPosition,
              relation: event.relation,
              tableId: item.tableId,
              columnId: item.columnId,
              firstTableId: item.firstTableId,
              firstColumnId: item.firstColumnId,
              tableName: item.tableName,
              columnName: item.columnName,
              firstTableName: item.firstTableName,
              firstColumnName: item.firstColumnName
          );

          updatedPanEnds[event.relationIndex] = tempItem;
          dotPanEndNotifier.value=updatedPanEnds;
        }
      }

      List<DotPanEndModel?>? tempList = [...state.dotPanEndNotifierState ?? []];
      if(tempList.isNotEmpty){
        var item = tempList[event.relationIndex];
        if(item!=null){
          DotPanEndModel tempItem = DotPanEndModel(dotType: item.dotType,
              schemaIndex: item.schemaIndex,
              nodeIndex: item.nodeIndex,
              leftDotPosition: item.leftDotPosition,
              rightDotPosition: item.rightDotPosition,
              relation: event.relation,
              tableId: item.tableId,
              columnId: item.columnId,
              firstTableId: item.firstTableId,
              firstColumnId: item.firstColumnId,
              tableName: item.tableName,
              columnName: item.columnName,
              firstTableName: item.firstTableName,
              firstColumnName: item.firstColumnName
          );

          tempList[event.relationIndex] = tempItem;
          emit(state.copyWith(dotPanEndNotifierState: tempList));
        }
      }


    }

  }
  FutureOr<void> _onDotPositionsNotifier(DotPositionsNotifierEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(dotPositionsNotifierState: event.dotPositionsNotifierList));
  }
  FutureOr<void> _onDotPanEndNotifier(DotPanEndNotifierEvent event, Emitter<HomeState> emit) async{
    emit(state.copyWith(dotPanEndNotifierState: event.dotPanEndNotifierList));
  }
  FutureOr<void> _onDotPanStartNotifier(DotPanStartNotifierEvent event, Emitter<HomeState> emit) async{
    emit(state.copyWith(dotPanStartNotifierState: event.dotPanStartNotifierList));
  }
  FutureOr<void> _onArrowTapSelect(SelectionTapArrow event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectionArrowTapModel: event.selectionArrowTapModel));
  }
  FutureOr<void> _onArrowPullSelect(SelectionPullingArrow event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectionArrowPullModel: event.selectionArrowPullModel));
  }
  FutureOr<void> _onScalableUpdate(UpdateScalableEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(isScalable: event.isScalable));
  }
  FutureOr<void> _onCreateNewTable(CreateNewTable event, Emitter<HomeState> emit) {
    final newList = [...state.tableModelClassList, event.tableModelClass];
    emit(state.copyWith(tableModelClassList: []));
    emit(state.copyWith(tableModelClassList: newList));
  }
  FutureOr<void> _onUpdateColumn(UpdateTableColumn event, Emitter<HomeState> emit) {
    var tempList = [...state.tableModelClassList];

    for (int i = 0; i < tempList.length; i++) {
      for (int j = 0; j < tempList[i].columnModelClass.length; j++) {
        if(tempList[i].columnModelClass[j].columnId==event.columnModelClass.columnId){
          tempList[i].columnModelClass[j] = event.columnModelClass;
          break;
        }
      }
    }
    emit(state.copyWith(tableModelClassList: []));
    emit(state.copyWith(tableModelClassList: [...tempList]));
  }
  FutureOr<void> _onRemoveTable(RemoveTable event, Emitter<HomeState> emit) {
    var tempList = [...state.tableModelClassList];
    int index = tempList.indexWhere((element) => element.tableId == event.tableModelClass.tableId);
    if(index != -1){
      tempList.removeAt(index);
      emit(state.copyWith(tableModelClassList: [...tempList]));
    }
  }
  FutureOr<void> _onRemoveColumn(RemoveTableColumn event, Emitter<HomeState> emit) {
    var tempList = [...state.tableModelClassList];

    for (int i = 0; i < tempList.length; i++) {
      var index = tempList[i].columnModelClass.indexWhere((element) => element.columnId == event.columnId);
      if(index != -1){
        tempList[i].columnModelClass.removeAt(index);
        break;
      }
    }
    emit(state.copyWith(tableModelClassList: []));
    emit(state.copyWith(tableModelClassList: [...tempList]));
  }
  FutureOr<void> _onUpdateTable(UpdateTable event, Emitter<HomeState> emit) {
    var tempList = [...state.tableModelClassList];
    for (int i = 0; i < tempList.length; i++) {
      if(tempList[i].tableId==event.tableModelClass.tableId){
        tempList[i] = event.tableModelClass;
        break;
      }
    }
    emit(state.copyWith(tableModelClassList: [...tempList]));
  }
  //important
  FutureOr<void> _onTablePositions(TablePositionsEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(tablePositions: event.tablePositions));
  }
  FutureOr<void> _onUpdateSingleTablePositionEvent(UpdateSingleTablePositionEvent event, Emitter<HomeState> emit) {
    final Map<String, List<TablePositionModel>> currentPosition = Map.from(state.tablePositions);
    final tablePositionList = currentPosition[event.dbId];

    if (tablePositionList != null) {
      final updatedPositionList = List<TablePositionModel>.from(tablePositionList);
      final index = updatedPositionList.indexWhere((pos) => pos.tableId == event.tableId);

      if (index != -1) {
        final updatedPosition = updatedPositionList[index].copyWith(positionOffset: event.newOffset);
        updatedPositionList[index] = updatedPosition;
        // Update the map with the new list for the specific dbId
        currentPosition[event.dbId] = updatedPositionList;
        emit(state.copyWith(tablePositions: currentPosition));
      }

    }
  }
  //important
  /*FutureOr<void> _onRemoveTablePosition(RemoveTablePosition event, Emitter<HomeState> emit) {
    var tempList = [...state.tablePositions];
    int index = tempList.indexWhere((element) => element.tableId == event.tablePositionModel.tableId);
    if(index != -1){
      tempList.removeAt(index);
      emit(state.copyWith(tablePositions: [...tempList]));
    }
  }*/
  FutureOr<void> _onRemoveTablePosition(RemoveTablePosition event, Emitter<HomeState> emit) {
    final currentPositions = Map<String, List<TablePositionModel>>.from(state.tablePositions);

    // Find the key (e.g., dbName) that contains the table
    final targetKey = currentPositions.entries.firstWhere(
          (entry) => entry.value.any((item) => item.tableId == event.tablePositionModel.tableId),
      orElse: () => const MapEntry('', []),
    ).key;

    if (targetKey.isNotEmpty) {
      final updatedList = [...currentPositions[targetKey]!]
        ..removeWhere((element) => element.tableId == event.tablePositionModel.tableId);

      currentPositions[targetKey] = updatedList;

      emit(state.copyWith(tablePositions: currentPositions));
    }
  }
  //important
  FutureOr<void> _onTableColumnHeightWidthEvent(TableColumnHeightWidthEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(tableColumnHeightWidth: event.tableColumnHeightWidth));
  }
  //important
  FutureOr<void> _onRemoveTableColumnHeightWidth(RemoveTableColumnHeightWidth event, Emitter<HomeState> emit) {
    var tempList = [...state.tableColumnHeightWidth];
    int index = tempList.indexWhere((element) => element.tableId == event.tableColumnHeightWidthModel.tableId);
    if(index != -1){
      tempList.removeAt(index);
      emit(state.copyWith(tableColumnHeightWidth: [...tempList]));
    }
  }
  FutureOr<void> _onRemoveColumnNodeTapModelWithRelationPath(RemoveColumnNodeTapModelWithRelationPath event, Emitter<HomeState> emit) {

    var tempList = [...state.nodeTapModelWithRelationPath];

    // Collect all tableIds from the event list for comparison
    Set<String> columnIdsToRemove = event.nodeTapModelWithRelationPath
        .map((e) => e.columnId)
        .toSet();

    for (int i = tempList.length - 1; i >= 0; i--) {
      if (tempList[i].any((node) => columnIdsToRemove.contains(node!.columnId))) {
        add(SelectionTapArrow(SelectionArrowModel(1, false)));
      }
    }


    // Remove elements where any node in the list has a matching tableId
    tempList.removeWhere((element) =>
        element.any((node) => columnIdsToRemove.contains(node!.columnId))
    );

    // Emit the updated state only if a change occurs
    if (tempList.length != state.nodeTapModelWithRelationPath.length) {
      emit(state.copyWith(nodeTapModelWithRelationPath: tempList));
    }
  }
  FutureOr<void> _onRemoveTableNodeTapModelWithRelationPath(RemoveTableNodeTapModelWithRelationPath event, Emitter<HomeState> emit) {

    var tempList = [...state.nodeTapModelWithRelationPath];

    // Collect all tableIds from the event list for comparison
    Set<String> tableIdsToRemove = event.nodeTapModelWithRelationPath
        .map((e) => e.tableId)
        .toSet();

    // Remove elements where any node in the list has a matching tableId
    tempList.removeWhere((element) =>
        element.any((node) => tableIdsToRemove.contains(node!.tableId))
    );

    // Emit the updated state only if a change occurs
    if (tempList.length != state.nodeTapModelWithRelationPath.length) {
      emit(state.copyWith(nodeTapModelWithRelationPath: tempList));
    }
  }
  Future<FutureOr<void>> _onDatabaseDetailsRefreshEvent(DatabaseDetailsRefreshEvent event, Emitter<HomeState> emit) async {
    try {
      _onSchemaLoadingEvent(SchemaLoadingEvent(false), emit);

      SetTablePositionModel setTablePositionModel = await _homeRepo.setTablePositions(event.params);
      if(setTablePositionModel.status == "success"){
        DatabaseDetailsModel databaseDetailsModel = await _homeRepo.getDBDetails(event.params);
        List<TableColumnHeightWidthModel> tableColumnHeightWidth = [];
        Map<String, List<TablePositionModel>> currentPositions  = {};
        Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
        Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
        Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
        if (databaseDetailsModel.status == "success") {
          if(databaseDetailsModel.data!=null && databaseDetailsModel.data!.tables!=null && databaseDetailsModel.data!.tables!.isNotEmpty){
            var dbId = databaseDetailsModel.data!.id;
            transformationController.value = Matrix4.identity();

            var tablePositions=databaseDetailsModel.data!.tablePositions;
            var tapArrow=databaseDetailsModel.data!.tapArrow;
            var pullArrow=databaseDetailsModel.data!.pullArrow;

            List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
            List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
            List<DotPanEndModel?> dotPanEndModelList=[];



            if (tablePositions != null && tablePositions.isNotEmpty) {
              if(tablePositions.isNotEmpty){
                for (int i = 0; i < tablePositions.length; i++) {
                  var tablePositionModel = tablePositions[i];
                  currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);
                  TablePositionModel newTablePositionModel = TablePositionModel(
                    positionOffset: Offset(
                      tablePositionModel.positionOffset!.dx ?? 0.0,
                      tablePositionModel.positionOffset!.dy ?? 0.0,
                    ),
                    tableId: tablePositionModel.tableId ?? "",
                    dbId: tablePositionModel.dbId ?? "",
                    tableName: tablePositionModel.tableName ?? "",
                  );

                  currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);

                  var tableId = tablePositionModel.tableId;
                  TableColumnHeightWidthModel tableColumnHeightWidthModel =
                  TableColumnHeightWidthModel(
                    tableColumnHeightWidth: const Size(202, 202),
                    tableId: tableId ?? "",
                    dbId: dbId ?? "",
                  );
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }
              }else{

              }


              initialTablePositions = initialCurrentPositions;
              initialTablePositions = currentPositions;
            }

            else{
              if (!currentPositions.containsKey(dbId)){
                for(int i=0;i<databaseDetailsModel.data!.tables!.length;i++){
                  var tableId = databaseDetailsModel.data!.tables![i].id;
                  var tableName = databaseDetailsModel.data!.tables![i].table_name;
                  currentPositions.putIfAbsent(dbId??"", () => []);
                  currentPositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );
                  initialTablePositions.putIfAbsent(dbId??"", () => []);
                  initialTablePositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );

                  TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableId??"", dbId: dbId??"");
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }
                initialTablePositions= initialCurrentPositions;
                initialTablePositions=currentPositions;
              }
            }
            if(tapArrow!=null && tapArrow.isNotEmpty){
              for(int i=0;i<tapArrow.length;i++){
                List<NodeTapModel?> nodeTapNotifier= [];
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].startTable?.dotType??"",
                    schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].startTable?.relation??"",
                    tableId: tapArrow[i].startTable?.tableId??"",
                    columnId: tapArrow[i].startTable?.columnId??"",
                    tableName: tapArrow[i].startTable?.tableName??"",
                    columnName: tapArrow[i].startTable?.columnName??""
                ));
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].endTable?.dotType??"",
                    schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].endTable?.relation??"",
                    tableId: tapArrow[i].endTable?.tableId??"",
                    columnId: tapArrow[i].endTable?.columnId??"",
                    tableName: tapArrow[i].endTable?.tableName??"",
                    columnName: tapArrow[i].endTable?.columnName??""
                ));
                updatedNodeAllTapNotifier.add(nodeTapNotifier);
              }
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            }
            else{
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            }
            if(pullArrow!=null && pullArrow.isNotEmpty){
              for(int i=0;i<pullArrow.length;i++){
                List<PositionDotTypeModel> positionDotTypeModelList=[];
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelListList.add(positionDotTypeModelList);
                dotPanEndModelList.add(
                    DotPanEndModel(
                        dotType: pullArrow[i].pullEnd?.dotType??"",
                        schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                        nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                        leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                        rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                        relation: pullArrow[i].pullEnd?.relation??"1:N",
                        tableId: pullArrow[i].pullEnd?.tableId??"",
                        columnId: pullArrow[i].pullEnd?.columnId??"",
                        tableName: pullArrow[i].pullEnd?.tableName??"",
                        columnName:pullArrow[i].pullEnd?.columnName??"",
                        firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                        firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                        firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                        firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                    )
                );
              }
              initialDotPanEndNotifierState=initialPanEndNotifierState;
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
              initialDotPanEndNotifierState=initialPanEndNotifierState;

            }
            else{
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialDotPanEndNotifierState=initialPanEndNotifierState;
            }

            for (final table in currentPositions[dbId]!) {
              liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
            }
            liveTablePositions.value=currentPositions[dbId]!;

            dotPositionsNotifier.value=positionDotTypeModelListList;
            dotPanEndNotifier.value=dotPanEndModelList;

            emit(state.copyWith(isSchemaLoading: false, databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
                tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
                dotPanEndNotifierState: dotPanEndModelList
            ));
          }
          else{
            var dbId = Constants.schemaDbId;
            transformationController.value = Matrix4.identity();
            currentPositions.putIfAbsent(dbId??"", () => []);
            initialTablePositions.putIfAbsent(dbId??"", () => []);
            initialTablePositions= initialCurrentPositions;
            initialTablePositions=currentPositions;

            initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

            initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialDotPanEndNotifierState=initialPanEndNotifierState;

            liveTableOffsets.clear();
            liveTablePositions.value = [];
            dotPositionsNotifier.value = [];
            dotPanEndNotifier.value = [];

            emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
                tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
                dotPanEndNotifierState: []
            ));
          }
        }
        else{
          var dbId = Constants.schemaDbId;
          transformationController.value = Matrix4.identity();
          currentPositions.putIfAbsent(dbId??"", () => []);
          initialTablePositions.putIfAbsent(dbId??"", () => []);
          initialTablePositions= initialCurrentPositions;
          initialTablePositions=currentPositions;

          initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
          initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

          initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
          initialDotPanEndNotifierState=initialPanEndNotifierState;

          liveTableOffsets.clear();
          liveTablePositions.value = [];
          dotPositionsNotifier.value = [];
          dotPanEndNotifier.value = [];

          emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
              tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
              dotPanEndNotifierState: []
          ));
        }
      }
      else{
        Map<String, List<TablePositionModel>> currentPositions  = {};
        Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
        Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
        Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
        var dbId = Constants.schemaDbId;
        transformationController.value = Matrix4.identity();
        currentPositions.putIfAbsent(dbId??"", () => []);
        initialTablePositions.putIfAbsent(dbId??"", () => []);
        initialTablePositions= initialCurrentPositions;
        initialTablePositions=currentPositions;

        initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
        initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

        initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
        initialDotPanEndNotifierState=initialPanEndNotifierState;

        liveTableOffsets.clear();
        liveTablePositions.value = [];
        dotPositionsNotifier.value = [];
        dotPanEndNotifier.value = [];

        emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
            tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
            dotPanEndNotifierState: []
        ));
      }

    } catch (e) {
      Map<String, List<TablePositionModel>> currentPositions  = {};
      Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
      Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
      Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
      var dbId = Constants.schemaDbId;
      transformationController.value = Matrix4.identity();
      currentPositions.putIfAbsent(dbId??"", () => []);
      initialTablePositions.putIfAbsent(dbId??"", () => []);
      initialTablePositions= initialCurrentPositions;
      initialTablePositions=currentPositions;

      initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
      initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

      initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
      initialDotPanEndNotifierState=initialPanEndNotifierState;

      liveTableOffsets.clear();
      liveTablePositions.value = [];
      dotPositionsNotifier.value = [];
      dotPanEndNotifier.value = [];

      emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
          tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
          dotPanEndNotifierState: []
      ));
    }

  }
  Future<FutureOr<void>> _onDatabaseDetailsEvent(DatabaseDetailsEvent event, Emitter<HomeState> emit) async {
    try {
      _onSchemaLoadingEvent(SchemaLoadingEvent(true), emit);

      SetTablePositionModel setTablePositionModel = await _homeRepo.setTablePositions(event.params);
      if(setTablePositionModel.status == "success"){
        DatabaseDetailsModel databaseDetailsModel = await _homeRepo.getDBDetails(event.params);
        List<TableColumnHeightWidthModel> tableColumnHeightWidth = [];
        Map<String, List<TablePositionModel>> currentPositions  = {};
        Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
        Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
        Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
        if (databaseDetailsModel.status == "success") {
          if(databaseDetailsModel.data!=null && databaseDetailsModel.data!.tables!=null && databaseDetailsModel.data!.tables!.isNotEmpty){
            var dbId = databaseDetailsModel.data!.id;
            transformationController.value = Matrix4.identity();

            var tablePositions=databaseDetailsModel.data!.tablePositions;
            var tapArrow=databaseDetailsModel.data!.tapArrow;
            var pullArrow=databaseDetailsModel.data!.pullArrow;

            List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
            List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
            List<DotPanEndModel?> dotPanEndModelList=[];



            if (tablePositions != null && tablePositions.isNotEmpty) {
              if(tablePositions.isNotEmpty){
                for (int i = 0; i < tablePositions.length; i++) {
                  var tablePositionModel = tablePositions[i];
                  currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);
                  TablePositionModel newTablePositionModel = TablePositionModel(
                    positionOffset: Offset(
                      tablePositionModel.positionOffset!.dx ?? 0.0,
                      tablePositionModel.positionOffset!.dy ?? 0.0,
                    ),
                    tableId: tablePositionModel.tableId ?? "",
                    dbId: tablePositionModel.dbId ?? "",
                    tableName: tablePositionModel.tableName ?? "",
                  );

                  currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);

                  var tableId = tablePositionModel.tableId;
                  TableColumnHeightWidthModel tableColumnHeightWidthModel =
                  TableColumnHeightWidthModel(
                    tableColumnHeightWidth: const Size(202, 202),
                    tableId: tableId ?? "",
                    dbId: dbId ?? "",
                  );
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }
              }else{

              }


              initialTablePositions = initialCurrentPositions;
              initialTablePositions = currentPositions;
            }

            else{
              if (!currentPositions.containsKey(dbId)){
                for(int i=0;i<databaseDetailsModel.data!.tables!.length;i++){
                  var tableId = databaseDetailsModel.data!.tables![i].id;
                  var tableName = databaseDetailsModel.data!.tables![i].table_name;
                  currentPositions.putIfAbsent(dbId??"", () => []);
                  currentPositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );
                  initialTablePositions.putIfAbsent(dbId??"", () => []);
                  initialTablePositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );

                  TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableId??"", dbId: dbId??"");
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }
                initialTablePositions= initialCurrentPositions;
                initialTablePositions=currentPositions;
              }
            }
            if(tapArrow!=null && tapArrow.isNotEmpty){
              for(int i=0;i<tapArrow.length;i++){
                List<NodeTapModel?> nodeTapNotifier= [];
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].startTable?.dotType??"",
                    schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].startTable?.relation??"",
                    tableId: tapArrow[i].startTable?.tableId??"",
                    columnId: tapArrow[i].startTable?.columnId??"",
                    tableName: tapArrow[i].startTable?.tableName??"",
                    columnName: tapArrow[i].startTable?.columnName??""
                ));
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].endTable?.dotType??"",
                    schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].endTable?.relation??"",
                    tableId: tapArrow[i].endTable?.tableId??"",
                    columnId: tapArrow[i].endTable?.columnId??"",
                    tableName: tapArrow[i].endTable?.tableName??"",
                    columnName: tapArrow[i].endTable?.columnName??""
                ));
                updatedNodeAllTapNotifier.add(nodeTapNotifier);
              }
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            }
            else{
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            }
            if(pullArrow!=null && pullArrow.isNotEmpty){
              for(int i=0;i<pullArrow.length;i++){
                List<PositionDotTypeModel> positionDotTypeModelList=[];
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelListList.add(positionDotTypeModelList);
                dotPanEndModelList.add(
                    DotPanEndModel(
                        dotType: pullArrow[i].pullEnd?.dotType??"",
                        schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                        nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                        leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                        rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                        relation: pullArrow[i].pullEnd?.relation??"1:N",
                        tableId: pullArrow[i].pullEnd?.tableId??"",
                        columnId: pullArrow[i].pullEnd?.columnId??"",
                        tableName: pullArrow[i].pullEnd?.tableName??"",
                        columnName:pullArrow[i].pullEnd?.columnName??"",
                        firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                        firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                        firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                        firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                    )
                );
              }
              initialDotPanEndNotifierState=initialPanEndNotifierState;
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
              initialDotPanEndNotifierState=initialPanEndNotifierState;

            }
            else{
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialDotPanEndNotifierState=initialPanEndNotifierState;
            }

            for (final table in currentPositions[dbId]!) {
              liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
            }
            liveTablePositions.value=currentPositions[dbId]!;

            dotPositionsNotifier.value=positionDotTypeModelListList;
            dotPanEndNotifier.value=dotPanEndModelList;


            emit(state.copyWith(isSchemaLoading: false, databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
                tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
                dotPanEndNotifierState: dotPanEndModelList
            ));
          }
          else{
            var dbId = Constants.schemaDbId;
            transformationController.value = Matrix4.identity();
            currentPositions.putIfAbsent(dbId??"", () => []);
            initialTablePositions.putIfAbsent(dbId??"", () => []);
            initialTablePositions= initialCurrentPositions;
            initialTablePositions=currentPositions;

            initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

            initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialDotPanEndNotifierState=initialPanEndNotifierState;

            liveTableOffsets.clear();
            liveTablePositions.value = [];
            dotPositionsNotifier.value = [];
            dotPanEndNotifier.value = [];

            emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
                tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
                dotPanEndNotifierState: []
            ));
          }
        }
        else{
          var dbId = Constants.schemaDbId;
          transformationController.value = Matrix4.identity();
          currentPositions.putIfAbsent(dbId??"", () => []);
          initialTablePositions.putIfAbsent(dbId??"", () => []);
          initialTablePositions= initialCurrentPositions;
          initialTablePositions=currentPositions;

          initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
          initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

          initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
          initialDotPanEndNotifierState=initialPanEndNotifierState;

          liveTableOffsets.clear();
          liveTablePositions.value = [];
          dotPositionsNotifier.value = [];
          dotPanEndNotifier.value = [];

          emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
              tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
              dotPanEndNotifierState: []
          ));
        }
      }
      else{
        Map<String, List<TablePositionModel>> currentPositions  = {};
        Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
        Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
        Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
        var dbId = Constants.schemaDbId;
        transformationController.value = Matrix4.identity();
        currentPositions.putIfAbsent(dbId??"", () => []);
        initialTablePositions.putIfAbsent(dbId??"", () => []);
        initialTablePositions= initialCurrentPositions;
        initialTablePositions=currentPositions;

        initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
        initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

        initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
        initialDotPanEndNotifierState=initialPanEndNotifierState;

        liveTableOffsets.clear();
        liveTablePositions.value = [];
        dotPositionsNotifier.value = [];
        dotPanEndNotifier.value = [];

        emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
            tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
            dotPanEndNotifierState: []
        ));
      }

    } catch (e) {
      Map<String, List<TablePositionModel>> currentPositions  = {};
      Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
      Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
      Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
      var dbId = Constants.schemaDbId;
      transformationController.value = Matrix4.identity();
      currentPositions.putIfAbsent(dbId??"", () => []);
      initialTablePositions.putIfAbsent(dbId??"", () => []);
      initialTablePositions= initialCurrentPositions;
      initialTablePositions=currentPositions;

      initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
      initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;

      initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
      initialDotPanEndNotifierState=initialPanEndNotifierState;

      liveTableOffsets.clear();
      liveTablePositions.value = [];
      dotPositionsNotifier.value = [];
      dotPanEndNotifier.value = [];

      emit(state.copyWith(isSchemaLoading: false, databaseDetails: null,tablePositions: currentPositions,
          tableColumnHeightWidth: [], nodeTapModelWithRelationPath: [],
          dotPanEndNotifierState: []
      ));
    }

  }
  Future<FutureOr<void>> _onDatabaseListEvent(DatabaseListEvent event, Emitter<HomeState> emit) async {
    try {
      _onDatabaseLoadingEvent(DatabaseLoadingEvent(true), emit);
      NewDatabaseModel newDatabaseModel = await _homeRepo.getDB(event.params);
      if (newDatabaseModel.status == "success") {
        _onDatabaseLoadingEvent(DatabaseLoadingEvent(false), emit);
        emit(state.copyWith(databaseList: newDatabaseModel.data));
      }else{
        _onDatabaseLoadingEvent(DatabaseLoadingEvent(false), emit);
      }
    } catch (e) {
      _onDatabaseLoadingEvent(DatabaseLoadingEvent(false), emit);
    }

  }
  FutureOr<void> _onDatabaseLoadingEvent(DatabaseLoadingEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(isDBLoading: event.isDBLoading));
  }
  FutureOr<void> _onSchemaLoadingEvent(SchemaLoadingEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(isSchemaLoading: event.isSchemaLoading));
  }
  FutureOr<void> _onSchemaSaveLoadingEvent(SchemaSaveLoadingEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(isSchemaSaveLoading: event.isSchemaSaveLoading));
  }
  Future<FutureOr<void>> _onTablesListEvent(TablesListEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
      _isTableLoadingMap[event.params['inputData']['db_id']] = true;
      emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));

      NewTableModelClass newTableModelClass = await _homeRepo.getTable(event.params);
      if (newTableModelClass.status == "success") {
        Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
        _tableListMap[event.params['inputData']['db_id']] = newTableModelClass.data??[];
        emit(state.copyWith(tableListMap: _tableListMap ));

        Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
        _isTableLoadingMap[event.params['inputData']['db_id']] = false;
        emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));

      }else{
        Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
        _isTableLoadingMap[event.params['inputData']['db_id']] = false;
        emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
      _isTableLoadingMap[event.params['inputData']['db_id']] = false;
      emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));
    }
  }
  Future<FutureOr<void>> _onColumnsListEvent(ColumnsListEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isColumnLoadingMap = Map<String, bool>.from(state.isColumnLoadingMap);
      _isColumnLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isColumnLoadingMap: _isColumnLoadingMap));

      NewColumnModel newColumnModel = await _homeRepo.getColumn(event.params);
      if (newColumnModel.status == "success") {
        Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.columnListMap);
        _columnListMap[event.params['inputData']['table_id']] = newColumnModel.data!.columns??[];

        Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
        _indexListMap[event.params['inputData']['table_id']] = newColumnModel.data!.indexes??[];

        Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
        _primaryKeyListMap[event.params['inputData']['table_id']] = newColumnModel.data!.primaryKeys??[];


        List<TableDetails>? updatedTables;
        final databaseDetails = state.databaseDetails;
        if (databaseDetails != null && databaseDetails.tables != null) {
          for (int i = 0; i < databaseDetails.tables!.length; i++) {
            if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
              final updatedTable = databaseDetails.tables![i].copyWith(
                columns: newColumnModel.data!.columns ?? [],
                indexes: newColumnModel.data!.indexes ?? [],
                primaryKeys: newColumnModel.data!.primaryKeys ?? [],
              );

              updatedTables = List.from(databaseDetails.tables!);
              updatedTables[i] = updatedTable;

              break;
            }
          }
        }


        emit(state.copyWith(columnListMap:_columnListMap, indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,  databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));
        Map<String, bool> _isColumnLoadingMap = Map<String, bool>.from(state.isColumnLoadingMap);
        _isColumnLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isColumnLoadingMap: _isColumnLoadingMap));
      }else{
        Map<String, bool> _isColumnLoadingMap = Map<String, bool>.from(state.isColumnLoadingMap);
        _isColumnLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isColumnLoadingMap: _isColumnLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isColumnLoadingMap = Map<String, bool>.from(state.isColumnLoadingMap);
      _isColumnLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isColumnLoadingMap: _isColumnLoadingMap));
    }
  }
  Future<FutureOr<void>> _onStructureListEvent(StructureListEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));

      NewColumnModel newColumnModel = await _homeRepo.getColumn(event.params);
      if (newColumnModel.status == "success") {
        Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.structureListMap);
        _columnListMap[event.params['inputData']['table_id']] = newColumnModel.data!.columns??[];

        Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
        _indexListMap[event.params['inputData']['table_id']] = newColumnModel.data!.indexes??[];

        Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
        _primaryKeyListMap[event.params['inputData']['table_id']] = newColumnModel.data!.primaryKeys??[];

        List<TableDetails>? updatedTables;
        final databaseDetails = state.databaseDetails;
        if (databaseDetails != null && databaseDetails.tables != null) {
          for (int i = 0; i < databaseDetails.tables!.length; i++) {
            if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
              final updatedTable = databaseDetails.tables![i].copyWith(
                columns: newColumnModel.data!.columns ?? [],
                indexes: newColumnModel.data!.indexes ?? [],
                primaryKeys: newColumnModel.data!.primaryKeys ?? [],
              );

              updatedTables = List.from(databaseDetails.tables!);
              updatedTables[i] = updatedTable;

              break;
            }
          }
        }



        emit(state.copyWith(structureListMap:_columnListMap, indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,
            databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));
        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
      }else{
        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
    }
  }
  FutureOr<void> _onDatabaseToggleExpansionEvent(DatabaseToggleExpansionEvent event, Emitter<HomeState> emit) {
    final updatedExpansionState = Map<String, bool>.from(state.databaseExpandedNodes);
    updatedExpansionState[event.nodeId] = !(updatedExpansionState[event.nodeId] ?? false);

    emit(state.copyWith(databaseExpandedNodes: updatedExpansionState));
  }
  FutureOr<void> _onSelectNewTable(SelectNewTableEvent event, Emitter<HomeState> emit) {
    for (var entry in state.columnListMap.entries) {
      final matchingColumns = entry.value.where((column) => column.id == state.selectedRowId);

      if (matchingColumns.isNotEmpty) {
        _onSelectBothNewColumnAndTable(
          SelectBothNewColumnAndTable("-1", event.selectedTable),
          emit,
        );
        break;
      }
    }

    emit(state.copyWith(selectedTable: event.selectedTable));
  }
  FutureOr<void> _onSelectBothNewColumnAndTable(SelectBothNewColumnAndTable event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedRowId: event.selectedRowId, selectedTable: event.selectedTable));
  }
  Future<FutureOr<void>> _onBrowseDataEvent(BrowseDataEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));

      BrowseDataModel browseDataModel = await _homeRepo.getBrowseData(event.params);
      if (browseDataModel.status == "success") {
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));

        var queryType = browseDataModel.query_type?.toLowerCase() ?? "";
        if (queryType == "drop" || queryType == "delete") {
          isBottomPanel.value=false;
          return 0;
        }
        Constants.dbName = browseDataModel.db??Constants.dbName;
        Constants.dbId = (browseDataModel.db==null?Constants.dbId:"db:${browseDataModel.db}");
        Constants.tableName = browseDataModel.table??Constants.tableName;
        Constants.tableId = browseDataModel.table_id??Constants.tableId;
        QueryConstants.queryController.text = browseDataModel.query??QueryConstants.queryController.text;

        Map<String, BrowseDataModel> _browseDataMap = Map<String, BrowseDataModel>.from(state.browseDataMap);
        _browseDataMap[Constants.tableId] = browseDataModel;
        emit(state.copyWith(browseDataMap: _browseDataMap));
        add(SelectNewTableEvent(
            selectedTable: Tables(
              id: Constants.tableId,
              table_name: Constants.tableName,
            )
        ),
        );

        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };

        if(Constants.schemaDbName!="dbName"){
          add(
              DatabaseDetailsRefreshEvent(
                  params: {
                    "inputData": {
                      "db_name": Constants.schemaDbName,
                      "db_id": Constants.schemaDbId
                    }
                  }
              )
          );
        }

        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {
          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.columnListMap);
          _columnListMap[Constants.tableId] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[Constants.tableId] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[Constants.tableId] = newColumnModel.data!.primaryKeys??[];
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;

          List<TableDetails>? updatedTables;
          final databaseDetails = state.databaseDetails;
          if (databaseDetails != null && databaseDetails.tables != null) {
            for (int i = 0; i < databaseDetails.tables!.length; i++) {
              if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
                final updatedTable = databaseDetails.tables![i].copyWith(
                  columns: newColumnModel.data!.columns ?? [],
                  indexes: newColumnModel.data!.indexes ?? [],
                  primaryKeys: newColumnModel.data!.primaryKeys ?? [],
                );

                updatedTables = List.from(databaseDetails.tables!);
                updatedTables[i] = updatedTable;

                break;
              }
            }
          }
          await Future.delayed(Duration(seconds: 1));

          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap,columnListMap:_columnListMap, indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,
              databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));

        }else{
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
        }

        final Map<String, dynamic> param = {
          "inputData": {
            "db_name": Constants.dbName,
            "db_id": Constants.dbId
          }
        };

        NewTableModelClass newTableModelClass = await _homeRepo.getTable(param);
        if (newTableModelClass.status == "success") {
          Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
          _tableListMap[Constants.dbId] = newTableModelClass.data??[];
          emit(state.copyWith(tableListMap: _tableListMap ));
        }
      }else{
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
    }
  }
  Future<FutureOr<void>> _onSQLDataEvent(SQLDataEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
      Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
      _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;

      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap,isStructureEditErrorMap: _isStructureEditErrorMap));

      BrowseDataModel browseDataModel = await _homeRepo.getBrowseData(event.params);
      if (browseDataModel.status == "success") {
        var queryType = browseDataModel.query_type?.toLowerCase() ?? "";
        if (queryType == "drop" || queryType == "delete") {
          isBottomPanel.value=false;
          return 0;
        }

        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[Constants.tableId] = false;
        Constants.dbName = browseDataModel.db??Constants.dbName;
        Constants.dbId = (browseDataModel.db==null?Constants.dbId:"db:${browseDataModel.db}");
        Constants.tableName = browseDataModel.table??Constants.tableName;
        Constants.tableId = browseDataModel.table_id??Constants.tableId;
        QueryConstants.queryController.text = browseDataModel.query??QueryConstants.queryController.text;

        Map<String, BrowseDataModel> _browseDataMap = Map<String, BrowseDataModel>.from(state.browseDataMap);
        _browseDataMap[Constants.tableId] = browseDataModel;

        add(SelectNewTableEvent(
            selectedTable: Tables(
              id: Constants.tableId,
              table_name: Constants.tableName,
            )
        ),
        );

        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };
        if(Constants.schemaDbName!="dbName"){
          add(
              DatabaseDetailsRefreshEvent(
                  params: {
                    "inputData": {
                      "db_name": Constants.schemaDbName,
                      "db_id": Constants.schemaDbId
                    }
                  }
              )
          );
        }

        Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
        _isStructureEditErrorMap[Constants.tableId] = false;
        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[Constants.tableId] = true;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap,isBrowseLoadingMap: _isBrowseLoadingMap));

        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {
          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.columnListMap);
          _columnListMap[Constants.tableId] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[Constants.tableId] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[Constants.tableId] = newColumnModel.data!.primaryKeys??[];
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;

          List<TableDetails>? updatedTables;
          final databaseDetails = state.databaseDetails;
          if (databaseDetails != null && databaseDetails.tables != null) {
            for (int i = 0; i < databaseDetails.tables!.length; i++) {
              if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
                final updatedTable = databaseDetails.tables![i].copyWith(
                  columns: newColumnModel.data!.columns ?? [],
                  indexes: newColumnModel.data!.indexes ?? [],
                  primaryKeys: newColumnModel.data!.primaryKeys ?? [],
                );

                updatedTables = List.from(databaseDetails.tables!);
                updatedTables[i] = updatedTable;

                break;
              }
            }
          }

          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap,isStructureEditErrorMap: _isStructureEditErrorMap, isStructureLoadingMap: _isStructureLoadingMap,browseDataMap: _browseDataMap, columnListMap:_columnListMap, indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,
              databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));

        }else{
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
        }

        final Map<String, dynamic> param = {
          "inputData": {
            "db_name": Constants.dbName,
            "db_id": Constants.dbId
          }
        };

        NewTableModelClass newTableModelClass = await _homeRepo.getTable(param);
        if (newTableModelClass.status == "success") {
          Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
          _tableListMap[Constants.dbId] = newTableModelClass.data??[];
          emit(state.copyWith(tableListMap: _tableListMap ));
        }

      }else{
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
    }
  }
  FutureOr<void> _onBottomPanelHeight(BottomPanelHeight event, Emitter<HomeState> emit) {
    emit(state.copyWith(bottomPanelHeight: event.height));
  }
  Future<void> _onNewDashboardInsertListEvent(NewDashboardInsertListEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
      isInsertDataLoading: true,
    ));

    final newList = event.params; // your fetched data

    await Future.delayed(Duration(seconds: 1)); // for example purposes

    emit(state.copyWith(
      isInsertDataLoading: false,
      newDashboardInsertModelList: newList,
    ));
  }
  Future<void> _onNewDashboardInsertListUpdateEvent(NewDashboardInsertListUpdateEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
      //newDashboardInsertModelList: [],
      isInsertDataLoading: true,
    ));
    await Future.delayed(Duration(milliseconds: 500));
    emit(state.copyWith(newDashboardInsertModelList: event.params, isInsertDataLoading: false,));
  }
  Future<void> _onBrowserEditEvent(BrowserEditEvent event, Emitter<HomeState> emit) async {

    try {
      Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
      _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap, isStructureEditErrorMap: _isStructureEditErrorMap));
      BrowserDataUpdateModel browserDataUpdateModel = await _homeRepo.getBrowseDataUpdate(event.params);
      if (browserDataUpdateModel.status == "success") {
        Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
        _isStructureEditErrorMap[event.params['inputData']['table_id']] = false;
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "db_id": Constants.dbId,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
            "limit": "25",
            "page": "1",
            "custom_query": QueryConstants.queryController.text,
          }
        };
        BrowseDataModel browseDataModel = await _homeRepo.getBrowseData(params);
        if (browseDataModel.status == "success") {
          Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
          _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
          Map<String, BrowseDataModel> _browseDataMap = Map<String, BrowseDataModel>.from(state.browseDataMap);
          _browseDataMap[event.params['inputData']['table_id']] = browseDataModel;
          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap,isStructureEditErrorMap: _isStructureEditErrorMap,browseDataMap: _browseDataMap));

        }else{
          Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
          _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
        }
      }else{
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
    }
  }
  Future<void> _onBrowserCellEditEvent(BrowserCellEditEvent event, Emitter<HomeState> emit) async {

    try {
      BrowserDataUpdateModel browserDataUpdateModel = await _homeRepo.getBrowseDataUpdate(event.params);
      if (browserDataUpdateModel.status == "success") {
        event.completer.complete(true);
      }else{
        event.completer.complete(false);
      }
    } catch (e) {
      event.completer.completeError(e);
    }
  }

  Future<void> _onNewDashboardBrowserDeleteEvent(BrowserDeleteEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      BrowserDataUpdateModel browserDataUpdateModel = await _homeRepo.getBrowseDataDelete(event.params);
      if (browserDataUpdateModel.status == "success") {
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "db_id": Constants.dbId,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
            "limit": "25",
            "page": "1",
            "custom_query": QueryConstants.queryController.text,
          }
        };
        BrowseDataModel browseDataModel = await _homeRepo.getBrowseData(params);
        if (browseDataModel.status == "success") {
          Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
          _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));

          Map<String, BrowseDataModel> _browseDataMap = Map<String, BrowseDataModel>.from(state.browseDataMap);
          _browseDataMap[event.params['inputData']['table_id']] = browseDataModel;
          emit(state.copyWith(browseDataMap: _browseDataMap));

        }else{
          Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
          _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
        }

      }else{
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
    }
  }
  Future<void> _onAddNewTable(AddNewTable event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
      //newDashboardInsertModelList: [],
      createTableColumnLoading: true,
    ));
    await Future.delayed(Duration(milliseconds: 500));
    final newList = [event.tableModelClass];
    emit(state.copyWith(addTableModelClassList: newList, createTableColumnLoading: false, createNewTable: true));
  }
  Future<void> _onUpdateNewTable(UpdateNewTable event, Emitter<HomeState> emit) async {
    final newList = event.addTableModelClassList;
    emit(state.copyWith(addTableModelClassList: newList));
  }
  Future<void> _onNewDashboardSelectEditListEvent(NewDashboardSelectEditListEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
      editStructureLoading: true,
    ));

    final newList = event.params; // your fetched data

    await Future.delayed(Duration(seconds: 1)); // for example purposes

    emit(state.copyWith(
      editStructureLoading: false,
      editStructureModelClassList: newList,
    ));
  }
  Future<void> _onCreateTableDropDownListEvent(CreateTableDropDownListEvent event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(createTableDropdownListLoading: true,));
      CreateTableDropDownMenu createTableDropDownMenu = await _homeRepo.getCreateTableDropDownList(event.params);
      if (createTableDropDownMenu.status == "success") {
        emit(state.copyWith(createTableDropdownListLoading: false,));
        emit(state.copyWith(createTableDropdownList: createTableDropDownMenu.data));
      }else{
        emit(state.copyWith(createTableDropdownListLoading: false,));
      }
    } catch (e) {
      emit(state.copyWith(createTableDropdownListLoading: false,));
    }
  }
  FutureOr<void> _onNewDashboardUpdateSelectEditListEvent(NewDashboardUpdateSelectEditListEvent event, Emitter<HomeState> emit) {
    final newList = event.params;
    emit(state.copyWith(
      editStructureModelClassList: newList,
    ));
  }
  Future<void> _onStructureColumnDeleteEvent(StructureColumnDeleteEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
      StructureDataUpdateModel structureDataUpdateModel = await _homeRepo.getStructureColumnDataModify(event.params);
      if (structureDataUpdateModel.status == "success") {
        structureModify=true;
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };

        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[Constants.tableId] = true;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));

        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {
          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.structureListMap);
          _columnListMap[event.params['inputData']['table_id']] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[event.params['inputData']['table_id']] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[event.params['inputData']['table_id']] = newColumnModel.data!.primaryKeys??[];

          List<TableDetails>? updatedTables;
          final databaseDetails = state.databaseDetails;
          if (databaseDetails != null && databaseDetails.tables != null) {
            for (int i = 0; i < databaseDetails.tables!.length; i++) {
              if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
                final updatedTable = databaseDetails.tables![i].copyWith(
                  columns: newColumnModel.data!.columns ?? [],
                  indexes: newColumnModel.data!.indexes ?? [],
                  primaryKeys: newColumnModel.data!.primaryKeys ?? [],
                );

                updatedTables = List.from(databaseDetails.tables!);
                updatedTables[i] = updatedTable;

                break;
              }
            }
          }


          emit(state.copyWith(structureListMap:_columnListMap,columnListMap: _columnListMap, indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,
              databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
        }else{
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
        }

      }else{
        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
    }
  }
  Future<void> _onStructureColumnEditEvent(StructureColumnEditEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[Constants.tableId] = true;
      Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
      _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap, isStructureEditErrorMap: _isStructureEditErrorMap));
      StructureDataUpdateModel structureDataUpdateModel = await _homeRepo.getStructureColumnDataModify(event.params);
      if (structureDataUpdateModel.status == "success") {
        structureModify=true;
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };

        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[Constants.tableId] = true;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));

        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {
          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.structureListMap);
          _columnListMap[event.params['inputData']['table_id']] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[event.params['inputData']['table_id']] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[event.params['inputData']['table_id']] = newColumnModel.data!.primaryKeys??[];

          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[event.params['inputData']['table_id']] = false;

          Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
          _isStructureEditErrorMap[event.params['inputData']['table_id']] = false;


          List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
          List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
          List<DotPanEndModel?> dotPanEndModelList=[];
          List<TableColumnHeightWidthModel> tableColumnHeightWidth = [];
          Map<String, List<TablePositionModel>> currentPositions  = {};
          Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
          Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
          Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
          final Map<String, dynamic> params = {
            "inputData": {
              "db_name": Constants.dbName,
              "db_id": Constants.dbId,
            }
          };
          DatabaseDetailsModel databaseDetailsModel = await _homeRepo.getDBDetails(params);
          if(databaseDetailsModel.data!=null && databaseDetailsModel.data!.tables!=null && databaseDetailsModel.data!.tables!.isNotEmpty){
            var dbId = databaseDetailsModel.data!.id;
            transformationController.value = Matrix4.identity();

            var tablePositions=databaseDetailsModel.data!.tablePositions;
            var tapArrow=databaseDetailsModel.data!.tapArrow;
            var pullArrow=databaseDetailsModel.data!.pullArrow;

            if (tablePositions != null && tablePositions.isNotEmpty) {
              for (int i = 0; i < tablePositions.length; i++) {
                var tablePositionModel = tablePositions[i];
                currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);
                TablePositionModel newTablePositionModel = TablePositionModel(
                  positionOffset: Offset(
                    tablePositionModel.positionOffset!.dx ?? 0.0,
                    tablePositionModel.positionOffset!.dy ?? 0.0,
                  ),
                  tableId: tablePositionModel.tableId ?? "",
                  dbId: tablePositionModel.dbId ?? "",
                  tableName: tablePositionModel.tableName ?? "",
                );

                currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);

                var tableId = tablePositionModel.tableId;
                TableColumnHeightWidthModel tableColumnHeightWidthModel =
                TableColumnHeightWidthModel(
                  tableColumnHeightWidth: const Size(202, 202),
                  tableId: tableId ?? "",
                  dbId: dbId ?? "",
                );
                tableColumnHeightWidth.add(tableColumnHeightWidthModel);
              }

              initialTablePositions = initialCurrentPositions;
              initialTablePositions = currentPositions;
            }
            else{
              if (!currentPositions.containsKey(dbId)){
                for(int i=0;i<databaseDetailsModel.data!.tables!.length;i++){
                  var tableId = databaseDetailsModel.data!.tables![i].id;
                  var tableName = databaseDetailsModel.data!.tables![i].table_name;
                  currentPositions.putIfAbsent(dbId??"", () => []);
                  currentPositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );
                  initialTablePositions.putIfAbsent(dbId??"", () => []);
                  initialTablePositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );

                  TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableId??"", dbId: dbId??"");
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }
                initialTablePositions= initialCurrentPositions;
                initialTablePositions=currentPositions;
              }
            }
            if(tapArrow!=null && tapArrow.isNotEmpty){
              for(int i=0;i<tapArrow.length;i++){
                List<NodeTapModel?> nodeTapNotifier= [];
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].startTable?.dotType??"",
                    schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].startTable?.relation??"",
                    tableId: tapArrow[i].startTable?.tableId??"",
                    columnId: tapArrow[i].startTable?.columnId??"",
                    tableName: tapArrow[i].startTable?.tableName??"",
                    columnName: tapArrow[i].startTable?.columnName??""
                ));
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].endTable?.dotType??"",
                    schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].endTable?.relation??"",
                    tableId: tapArrow[i].endTable?.tableId??"",
                    columnId: tapArrow[i].endTable?.columnId??"",
                    tableName: tapArrow[i].endTable?.tableName??"",
                    columnName: tapArrow[i].endTable?.columnName??""
                ));
                updatedNodeAllTapNotifier.add(nodeTapNotifier);
              }
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            }else{
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            }
            if(pullArrow!=null && pullArrow.isNotEmpty){
              for(int i=0;i<pullArrow.length;i++){
                List<PositionDotTypeModel> positionDotTypeModelList=[];
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelListList.add(positionDotTypeModelList);
                dotPanEndModelList.add(
                    DotPanEndModel(
                        dotType: pullArrow[i].pullEnd?.dotType??"",
                        schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                        nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                        leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                        rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                        relation: pullArrow[i].pullEnd?.relation??"1:N",
                        tableId: pullArrow[i].pullEnd?.tableId??"",
                        columnId: pullArrow[i].pullEnd?.columnId??"",
                        tableName: pullArrow[i].pullEnd?.tableName??"",
                        columnName:pullArrow[i].pullEnd?.columnName??"",
                        firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                        firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                        firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                        firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                    )
                );
              }

              initialDotPanEndNotifierState=initialPanEndNotifierState;
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
              initialDotPanEndNotifierState=initialPanEndNotifierState;

            }else{
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialDotPanEndNotifierState=initialPanEndNotifierState;
            }
            for (final table in currentPositions[dbId]!) {
              liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
            }
            liveTablePositions.value=currentPositions[dbId]!;

            dotPositionsNotifier.value=positionDotTypeModelListList;
            dotPanEndNotifier.value=dotPanEndModelList;
            emit(state.copyWith(isStructureEditErrorMap:_isStructureEditErrorMap,isStructureLoadingMap: _isStructureLoadingMap,
                structureListMap:_columnListMap,
                columnListMap: _columnListMap,
                indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,
                isSchemaLoading: false, databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
                tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
                dotPanEndNotifierState: dotPanEndModelList
            ));
          }


        }else{
          Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
          _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap,isStructureEditErrorMap:_isStructureEditErrorMap));
        }

      }else{
        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
        Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
        _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap, isStructureEditErrorMap:_isStructureEditErrorMap));
      }
    } catch (e) {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
    }
  }
  Future<void> _onStructureMoveColumnEvent(StructureMoveColumnEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[Constants.tableId] = true;
      Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
      _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap, isStructureEditErrorMap: _isStructureEditErrorMap));
      StructureDataUpdateModel structureDataUpdateModel = await _homeRepo.getStructureMoveColumn(event.params);
      if (structureDataUpdateModel.status == "success") {
        structureModify=true;
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };

        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[Constants.tableId] = true;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));

        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {
          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.structureListMap);
          _columnListMap[event.params['inputData']['table_id']] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[event.params['inputData']['table_id']] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[event.params['inputData']['table_id']] = newColumnModel.data!.primaryKeys??[];

          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[event.params['inputData']['table_id']] = false;

          Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
          _isStructureEditErrorMap[event.params['inputData']['table_id']] = false;

          List<TableDetails>? updatedTables;
          final databaseDetails = state.databaseDetails;
          if (databaseDetails != null && databaseDetails.tables != null) {
            for (int i = 0; i < databaseDetails.tables!.length; i++) {
              if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
                final updatedTable = databaseDetails.tables![i].copyWith(
                  columns: newColumnModel.data!.columns ?? [],
                  indexes: newColumnModel.data!.indexes ?? [],
                  primaryKeys: newColumnModel.data!.primaryKeys ?? [],
                );

                updatedTables = List.from(databaseDetails.tables!);
                updatedTables[i] = updatedTable;

                break;
              }
            }
          }

          emit(state.copyWith(isStructureEditErrorMap:_isStructureEditErrorMap,isStructureLoadingMap: _isStructureLoadingMap,
            structureListMap:_columnListMap,
            columnListMap: _columnListMap,
            indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,
              databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)
          ));

        }else{
          Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
          _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap,isStructureEditErrorMap:_isStructureEditErrorMap));
        }

      }else{
        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
        Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
        _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap, isStructureEditErrorMap:_isStructureEditErrorMap));
      }
    } catch (e) {
      Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
      _isStructureLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
    }
  }
  Future<void> _onStructureMoveColumnPreviewEvent(StructureMoveColumnPreviewEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
      _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = true;
      Map<String, bool> _isStructurePreviewErrorMap = Map<String, bool>.from(state.isStructurePreviewErrorMap);
      _isStructurePreviewErrorMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap, isStructurePreviewErrorMap: _isStructurePreviewErrorMap));
      StructureDataUpdateModel structureDataUpdateModel = await _homeRepo.getStructureMoveColumn(event.params);
      if (structureDataUpdateModel.status == "success") {
        Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
        _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = false;
        Map<String, bool> _isStructurePreviewErrorMap = Map<String, bool>.from(state.isStructurePreviewErrorMap);
        _isStructurePreviewErrorMap[event.params['inputData']['table_id']] = false;

        emit(state.copyWith(isStructurePreviewErrorMap:_isStructurePreviewErrorMap, isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap,));

      }else{
        Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
        _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = false;
        Map<String, bool> _isStructurePreviewErrorMap = Map<String, bool>.from(state.isStructurePreviewErrorMap);
        _isStructurePreviewErrorMap[event.params['inputData']['table_id']] = true;
        emit(state.copyWith(isStructurePreviewErrorMap:_isStructurePreviewErrorMap, isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap,));
      }
    } catch (e) {
      Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
      _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap));
    }
  }
  Future<void> _onNewDashboardSearchListEvent(NewDashboardSearchListEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
      isSearchDataLoading: true,
    ));
    final newList = event.params; // your fetched data
    await Future.delayed(Duration(seconds: 1)); // for example purposes
    emit(state.copyWith(
      isSearchDataLoading: false,
      newDashboardSearchModelList: newList,
    ));
  }
  Future<FutureOr<void>> _onSearchDataEvent(SearchDataEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
      _isStructureEditErrorMap[event.params['inputData']['table_id']] = true;
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap, isStructureEditErrorMap: _isStructureEditErrorMap));

      BrowseDataModel browseDataModel = await _homeRepo.getSearchData(event.params);
      if (browseDataModel.status == "success") {

        Map<String, bool> _isStructureEditErrorMap = Map<String, bool>.from(state.isStructureEditErrorMap);
        _isStructureEditErrorMap[event.params['inputData']['table_id']] = false;
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        Constants.dbName = browseDataModel.db??Constants.dbName;
        Constants.dbId = (browseDataModel.db==null?Constants.dbId:"db:${browseDataModel.db}");
        Constants.tableName = browseDataModel.table??Constants.tableName;
        Constants.tableId = browseDataModel.table_id??Constants.tableId;
        QueryConstants.queryController.text = browseDataModel.query??QueryConstants.queryController.text;

        Map<String, BrowseDataModel> _browseDataMap = Map<String, BrowseDataModel>.from(state.browseDataMap);
        _browseDataMap[Constants.tableId] = browseDataModel;

        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };

        Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
        _isStructureLoadingMap[Constants.tableId] = true;
        emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));

        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {

          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.columnListMap);
          _columnListMap[Constants.tableId] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[Constants.tableId] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[Constants.tableId] = newColumnModel.data!.primaryKeys??[];
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;

          List<TableDetails>? updatedTables;
          final databaseDetails = state.databaseDetails;
          if (databaseDetails != null && databaseDetails.tables != null) {
            for (int i = 0; i < databaseDetails.tables!.length; i++) {
              if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
                final updatedTable = databaseDetails.tables![i].copyWith(
                  columns: newColumnModel.data!.columns ?? [],
                  indexes: newColumnModel.data!.indexes ?? [],
                  primaryKeys: newColumnModel.data!.primaryKeys ?? [],
                );

                updatedTables = List.from(databaseDetails.tables!);
                updatedTables[i] = updatedTable;

                break;
              }
            }
          }



          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap,isStructureEditErrorMap: _isStructureEditErrorMap,isStructureLoadingMap: _isStructureLoadingMap,browseDataMap: _browseDataMap, columnListMap:_columnListMap, indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,
              databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));

        }else{
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
        }

      }else{
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
    }
  }
  Future<void> _onStructurePreviewSQLEvent(StructurePreviewSQLEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
      _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = true;
      Map<String, bool> _isStructurePreviewErrorMap = Map<String, bool>.from(state.isStructurePreviewErrorMap);
      _isStructurePreviewErrorMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap, isStructurePreviewErrorMap: _isStructurePreviewErrorMap));
      StructureDataUpdateModel structureDataUpdateModel = await _homeRepo.getStructureColumnDataModify(event.params);
      if (structureDataUpdateModel.status == "success") {
        Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
        _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = false;
        Map<String, bool> _isStructurePreviewErrorMap = Map<String, bool>.from(state.isStructurePreviewErrorMap);
        _isStructurePreviewErrorMap[event.params['inputData']['table_id']] = false;

        emit(state.copyWith(isStructurePreviewErrorMap:_isStructurePreviewErrorMap, isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap,));

      }else{
        Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
        _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = false;
        Map<String, bool> _isStructurePreviewErrorMap = Map<String, bool>.from(state.isStructurePreviewErrorMap);
        _isStructurePreviewErrorMap[event.params['inputData']['table_id']] = true;
        emit(state.copyWith(isStructurePreviewErrorMap:_isStructurePreviewErrorMap, isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap,));
      }
    } catch (e) {
      Map<String, bool> _isStructurePreviewLoadingMap = Map<String, bool>.from(state.isStructurePreviewLoadingMap);
      _isStructurePreviewLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isStructurePreviewLoadingMap: _isStructurePreviewLoadingMap));
    }
  }
  Future<FutureOr<void>> _onBrowseSearchDataEvent(BrowseSearchDataEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap,isSearchDataLoading:true));

      BrowseDataModel browseDataModel = await _homeRepo.getBrowseData(event.params);
      if (browseDataModel.status == "success") {
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        Constants.dbName = browseDataModel.db??Constants.dbName;
        Constants.dbId = (browseDataModel.db==null?Constants.dbId:"db:${browseDataModel.db}");
        Constants.tableName = browseDataModel.table??Constants.tableName;
        Constants.tableId = browseDataModel.table_id??Constants.tableId;
        QueryConstants.queryController.text = browseDataModel.query??QueryConstants.queryController.text;

        Map<String, BrowseDataModel> _browseDataMap = Map<String, BrowseDataModel>.from(state.browseDataMap);
        _browseDataMap[Constants.tableId] = browseDataModel;

        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };


        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {
          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.columnListMap);
          _columnListMap[Constants.tableId] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[Constants.tableId] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[Constants.tableId] = newColumnModel.data!.primaryKeys??[];
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;

          List<Columns> data=[];

          data = _columnListMap[Constants.tableId]??[];
          List<List<NewDashboardSearchDataModel>> newDashboardAllSearchList=[];
          List<NewDashboardSearchDataModel> newDashboardSearchList=[];
          for(int i=0; i<data.length; i++){
            NewDashboardSearchDataModel  newDashboardSearchDataModel=
            NewDashboardSearchDataModel(column: data[i].name, type: data[i].type, collation: data[i].collation, operator:"",value:"");
            newDashboardSearchList.add(newDashboardSearchDataModel);
          }
          newDashboardAllSearchList.add(newDashboardSearchList);

          List<TableDetails>? updatedTables;
          final databaseDetails = state.databaseDetails;
          if (databaseDetails != null && databaseDetails.tables != null) {
            for (int i = 0; i < databaseDetails.tables!.length; i++) {
              if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
                final updatedTable = databaseDetails.tables![i].copyWith(
                  columns: newColumnModel.data!.columns ?? [],
                  indexes: newColumnModel.data!.indexes ?? [],
                  primaryKeys: newColumnModel.data!.primaryKeys ?? [],
                );

                updatedTables = List.from(databaseDetails.tables!);
                updatedTables[i] = updatedTable;

                break;
              }
            }
          }

          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap, isStructureLoadingMap: _isStructureLoadingMap,browseDataMap: _browseDataMap, columnListMap:_columnListMap,
            indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,newDashboardSearchModelList: newDashboardAllSearchList,isSearchDataLoading:false,
              databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));

        }else{
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
        }

      }else{
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
    }
  }
  Future<FutureOr<void>> _onNewDashboardColumnInsertListEvent(NewDashboardColumnInsertListEvent event, Emitter<HomeState> emit) async {
    try {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = true;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap,isInsertDataLoading:true));

      BrowseDataModel browseDataModel = await _homeRepo.getBrowseData(event.params);
      if (browseDataModel.status == "success") {
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        Constants.dbName = browseDataModel.db??Constants.dbName;
        Constants.dbId = (browseDataModel.db==null?Constants.dbId:"db:${browseDataModel.db}");
        Constants.tableName = browseDataModel.table??Constants.tableName;
        Constants.tableId = browseDataModel.table_id??Constants.tableId;
        QueryConstants.queryController.text = browseDataModel.query??QueryConstants.queryController.text;

        Map<String, BrowseDataModel> _browseDataMap = Map<String, BrowseDataModel>.from(state.browseDataMap);
        _browseDataMap[Constants.tableId] = browseDataModel;

        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        };


        NewColumnModel newColumnModel = await _homeRepo.getColumn(params);
        if (newColumnModel.status == "success") {
          Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.columnListMap);
          _columnListMap[Constants.tableId] = newColumnModel.data!.columns??[];

          Map<String, List<Index>> _indexListMap = Map<String, List<Index>>.from(state.indexesListMap);
          _indexListMap[Constants.tableId] = newColumnModel.data!.indexes??[];

          Map<String, List<PrimaryKeys>> _primaryKeyListMap = Map<String, List<PrimaryKeys>>.from(state.primaryKeyListMap);
          _primaryKeyListMap[Constants.tableId] = newColumnModel.data!.primaryKeys??[];
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;


          List<Columns> data=[];
          List<List<NewDashboardInsertDataModel>> newDashboardAllInsertList=[];
          browserOperationType="insert";
          structureModify=false;
          data = List<Columns>.from(_columnListMap[Constants.tableId]??[]);
          newDashboardAllInsertList=[];
          List<NewDashboardInsertDataModel> newDashboardInsertList=[];
          for(int i=0; i<data.length; i++){
            NewDashboardInsertDataModel  newDashboardInsertDataModel=
            NewDashboardInsertDataModel(column: data[i].name, type: data[i].type, isNull: data[i].columnNull,value:"");
            newDashboardInsertList.add(newDashboardInsertDataModel);
          }
          newDashboardAllInsertList.add(newDashboardInsertList);

          List<TableDetails>? updatedTables;
          final databaseDetails = state.databaseDetails;
          if (databaseDetails != null && databaseDetails.tables != null) {
            for (int i = 0; i < databaseDetails.tables!.length; i++) {
              if (databaseDetails.tables![i].id == event.params['inputData']['table_id']) {
                final updatedTable = databaseDetails.tables![i].copyWith(
                  columns: newColumnModel.data!.columns ?? [],
                  indexes: newColumnModel.data!.indexes ?? [],
                  primaryKeys: newColumnModel.data!.primaryKeys ?? [],
                );

                updatedTables = List.from(databaseDetails.tables!);
                updatedTables[i] = updatedTable;

                break;
              }
            }
          }

          emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap, isStructureLoadingMap: _isStructureLoadingMap,browseDataMap: _browseDataMap, columnListMap:_columnListMap,
              indexesListMap: _indexListMap, primaryKeyListMap: _primaryKeyListMap,newDashboardInsertModelList: newDashboardAllInsertList,isInsertDataLoading:false,
              databaseDetails: state.databaseDetails?.copyWith(tables: updatedTables)));

        }else{
          Map<String, bool> _isStructureLoadingMap = Map<String, bool>.from(state.isStructureLoadingMap);
          _isStructureLoadingMap[Constants.tableId] = false;
          emit(state.copyWith(isStructureLoadingMap: _isStructureLoadingMap));
        }

      }else{
        Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
        _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
        emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
      }
    } catch (e) {
      Map<String, bool> _isBrowseLoadingMap = Map<String, bool>.from(state.isBrowseLoadingMap);
      _isBrowseLoadingMap[event.params['inputData']['table_id']] = false;
      emit(state.copyWith(isBrowseLoadingMap: _isBrowseLoadingMap));
    }
  }
  Future<void> _onDatabaseSchemaEvent(DatabaseSchemaEvent event, Emitter<HomeState> emit) async {
    try {
      _onSchemaSaveLoadingEvent(SchemaSaveLoadingEvent(true), emit);
      SchemaDesignModel schemaDesignModel = await _homeRepo.getDBSchemaDetails(event.params);
      Map<String, List<TablePositionModel>> currentPositions  = {};
      Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
      Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
      Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
      if (schemaDesignModel.status == "success") {
        if(schemaDesignModel.data!=null){
          transformationController.value = Matrix4.identity();
          var tablePositions=schemaDesignModel.data!.tablePositions;
          var tapArrow=schemaDesignModel.data!.tapArrow;
          var pullArrow=schemaDesignModel.data!.pullArrow;
          var dbId=Constants.schemaDbId;

          List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
          List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
          List<DotPanEndModel?> dotPanEndModelList=[];

          if (tablePositions != null && tablePositions.isNotEmpty) {
            for (int i = 0; i < tablePositions.length; i++) {
              var tablePositionModel = tablePositions[i];
              currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);

              TablePositionModel newTablePositionModel = TablePositionModel(
                positionOffset: Offset(
                  tablePositionModel.positionOffset!.dx ?? 0.0,
                  tablePositionModel.positionOffset!.dy ?? 0.0,
                ),
                tableId: tablePositionModel.tableId ?? "",
                dbId: tablePositionModel.dbId ?? "",
                tableName: tablePositionModel.tableName ?? "",
              );
              currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);
            }
            initialTablePositions = initialCurrentPositions;
            initialTablePositions = currentPositions;
          }
          if(tapArrow!=null && tapArrow.isNotEmpty){
            for(int i=0;i<tapArrow.length;i++){
              List<NodeTapModel?> nodeTapNotifier= [];
              nodeTapNotifier.add(NodeTapModel(
                  dotType: tapArrow[i].startTable?.dotType??"",
                  schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                  nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                  leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                  rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                  relation: tapArrow[i].startTable?.relation??"",
                  tableId: tapArrow[i].startTable?.tableId??"",
                  columnId: tapArrow[i].startTable?.columnId??"",
                  tableName: tapArrow[i].startTable?.tableName??"",
                  columnName: tapArrow[i].startTable?.columnName??""
              ));
              nodeTapNotifier.add(NodeTapModel(
                  dotType: tapArrow[i].endTable?.dotType??"",
                  schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                  nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                  leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                  rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                  relation: tapArrow[i].endTable?.relation??"",
                  tableId: tapArrow[i].endTable?.tableId??"",
                  columnId: tapArrow[i].endTable?.columnId??"",
                  tableName: tapArrow[i].endTable?.tableName??"",
                  columnName: tapArrow[i].endTable?.columnName??""
              ));
              updatedNodeAllTapNotifier.add(nodeTapNotifier);
            }
            initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
            initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
          } else{
            initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
          }
          if(pullArrow!=null && pullArrow.isNotEmpty){
            for(int i=0;i<pullArrow.length;i++){
              List<PositionDotTypeModel> positionDotTypeModelList=[];
              positionDotTypeModelList.add(
                  PositionDotTypeModel(
                      offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                      dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                      schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                      tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                      columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                      tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                      columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                      relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                  )
              );
              positionDotTypeModelList.add(
                  PositionDotTypeModel(
                      offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                      dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                      schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                      tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                      columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                      tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                      columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                      relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                  )
              );
              positionDotTypeModelListList.add(positionDotTypeModelList);
              dotPanEndModelList.add(
                  DotPanEndModel(
                      dotType: pullArrow[i].pullEnd?.dotType??"",
                      schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                      nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                      leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                      rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                      relation: pullArrow[i].pullEnd?.relation??"1:N",
                      tableId: pullArrow[i].pullEnd?.tableId??"",
                      columnId: pullArrow[i].pullEnd?.columnId??"",
                      tableName: pullArrow[i].pullEnd?.tableName??"",
                      columnName:pullArrow[i].pullEnd?.columnName??"",
                      firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                      firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                      firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                      firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                  )
              );
            }

            initialDotPanEndNotifierState=initialPanEndNotifierState;
            initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
            initialDotPanEndNotifierState=initialPanEndNotifierState;

          }else{
            initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
            initialDotPanEndNotifierState=initialPanEndNotifierState;
          }

          for (final table in currentPositions[dbId]!) {
            liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
          }
          liveTablePositions.value=currentPositions[dbId]!;

          dotPositionsNotifier.value=positionDotTypeModelListList;
          dotPanEndNotifier.value=dotPanEndModelList;

          emit(state.copyWith(isSchemaSaveLoading: false,tablePositions: currentPositions, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
              dotPanEndNotifierState: dotPanEndModelList
          ));
        }

      }else{
        _onSchemaSaveLoadingEvent(SchemaSaveLoadingEvent(false), emit);
      }
    } catch (e) {
      _onSchemaSaveLoadingEvent(SchemaSaveLoadingEvent(false), emit);
    }
  }
  Future<void> _onCreateTableEvent(CreateTableEvent event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(isCreateTableLoading: true,isCreateTableError: true));
      CreateTableModel createTableModel = await _homeRepo.createTable(event.params);
      if (createTableModel.status == "success") {
        //emit(state.copyWith(isCreateTableLoading: false));
        Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
        _isTableLoadingMap[Constants.dbId] = true;
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "db_id": Constants.dbId,
          }
        };
        NewTableModelClass newTableModelClass = await _homeRepo.getTable(params);
        if (newTableModelClass.status == "success") {
          Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
          _tableListMap[Constants.dbId] = newTableModelClass.data??[];
          Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
          _isTableLoadingMap[Constants.dbId] = false;
          emit(state.copyWith(isCreateTableLoading: false,isTableLoadingMap: _isTableLoadingMap,tableListMap: _tableListMap));

          Map<String, List<TablePositionModel>> currentPositions  = {};
          Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
          Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
          Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
          transformationController.value = Matrix4.identity();
          final Map<String, dynamic> params = {
            "inputData": {
              "db_name": Constants.dbName,
              "db_id": Constants.dbId,
            }
          };
          DatabaseDetailsModel databaseDetailsModel = await _homeRepo.getDBDetails(params);
          List<TableColumnHeightWidthModel> tableColumnHeightWidth = [];
          if (databaseDetailsModel.status == "success") {
            if(databaseDetailsModel.data!=null && databaseDetailsModel.data!.tables!=null && databaseDetailsModel.data!.tables!.isNotEmpty){
              var dbId = databaseDetailsModel.data!.id;

              var tablePositions=databaseDetailsModel.data!.tablePositions;
              var tapArrow=databaseDetailsModel.data!.tapArrow;
              var pullArrow=databaseDetailsModel.data!.pullArrow;

              List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
              List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
              List<DotPanEndModel?> dotPanEndModelList=[];

              if (tablePositions != null && tablePositions.isNotEmpty) {
                for (int i = 0; i < tablePositions.length; i++) {
                  var tablePositionModel = tablePositions[i];
                  currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);

                  TablePositionModel newTablePositionModel = TablePositionModel(
                    positionOffset: Offset(
                      tablePositionModel.positionOffset!.dx ?? 0.0,
                      tablePositionModel.positionOffset!.dy ?? 0.0,
                    ),
                    tableId: tablePositionModel.tableId ?? "",
                    dbId: tablePositionModel.dbId ?? "",
                    tableName: tablePositionModel.tableName ?? "",
                  );

                  currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);

                  var tableId = tablePositionModel.tableId;
                  TableColumnHeightWidthModel tableColumnHeightWidthModel =
                  TableColumnHeightWidthModel(
                    tableColumnHeightWidth: const Size(202, 202),
                    tableId: tableId ?? "",
                    dbId: dbId ?? "",
                  );
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }

                initialTablePositions = initialCurrentPositions;
                initialTablePositions = currentPositions;
              }
              else{
                if (!currentPositions.containsKey(dbId)){
                  for(int i=0;i<databaseDetailsModel.data!.tables!.length;i++){
                    var tableId = databaseDetailsModel.data!.tables![i].id;
                    var tableName = databaseDetailsModel.data!.tables![i].table_name;
                    currentPositions.putIfAbsent(dbId??"", () => []);
                    currentPositions[dbId]!.add(
                      TablePositionModel(
                          positionOffset: const Offset(0.0, 0.0),
                          tableId: tableId??"",
                          dbId: dbId??"",
                          tableName: tableName??""
                      ),
                    );
                    initialTablePositions.putIfAbsent(dbId??"", () => []);
                    initialTablePositions[dbId]!.add(
                      TablePositionModel(
                          positionOffset: const Offset(0.0, 0.0),
                          tableId: tableId??"",
                          dbId: dbId??"",
                          tableName: tableName??""
                      ),
                    );

                    TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableId??"", dbId: dbId??"");
                    tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                  }
                  initialTablePositions= initialCurrentPositions;
                  initialTablePositions=currentPositions;
                }
              }
              if(tapArrow!=null && tapArrow.isNotEmpty){
                for(int i=0;i<tapArrow.length;i++){
                  List<NodeTapModel?> nodeTapNotifier= [];
                  nodeTapNotifier.add(NodeTapModel(
                      dotType: tapArrow[i].startTable?.dotType??"",
                      schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                      nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                      leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                      rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                      relation: tapArrow[i].startTable?.relation??"",
                      tableId: tapArrow[i].startTable?.tableId??"",
                      columnId: tapArrow[i].startTable?.columnId??"",
                      tableName: tapArrow[i].startTable?.tableName??"",
                      columnName: tapArrow[i].startTable?.columnName??""
                  ));
                  nodeTapNotifier.add(NodeTapModel(
                      dotType: tapArrow[i].endTable?.dotType??"",
                      schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                      nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                      leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                      rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                      relation: tapArrow[i].endTable?.relation??"",
                      tableId: tapArrow[i].endTable?.tableId??"",
                      columnId: tapArrow[i].endTable?.columnId??"",
                      tableName: tapArrow[i].endTable?.tableName??"",
                      columnName: tapArrow[i].endTable?.columnName??""
                  ));
                  updatedNodeAllTapNotifier.add(nodeTapNotifier);
                }
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
                initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              }else{
                initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              }
              if(pullArrow!=null && pullArrow.isNotEmpty){
                for(int i=0;i<pullArrow.length;i++){
                  List<PositionDotTypeModel> positionDotTypeModelList=[];
                  positionDotTypeModelList.add(
                      PositionDotTypeModel(
                          offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                          dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                          schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                          tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                          columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                          tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                          columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                          relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                      )
                  );
                  positionDotTypeModelList.add(
                      PositionDotTypeModel(
                          offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                          dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                          schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                          tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                          columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                          tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                          columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                          relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                      )
                  );
                  positionDotTypeModelListList.add(positionDotTypeModelList);
                  dotPanEndModelList.add(
                      DotPanEndModel(
                          dotType: pullArrow[i].pullEnd?.dotType??"",
                          schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                          nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                          leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                          rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                          relation: pullArrow[i].pullEnd?.relation??"1:N",
                          tableId: pullArrow[i].pullEnd?.tableId??"",
                          columnId: pullArrow[i].pullEnd?.columnId??"",
                          tableName: pullArrow[i].pullEnd?.tableName??"",
                          columnName:pullArrow[i].pullEnd?.columnName??"",
                          firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                          firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                          firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                          firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                      )
                  );
                }

                initialDotPanEndNotifierState=initialPanEndNotifierState;
                initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
                initialDotPanEndNotifierState=initialPanEndNotifierState;

              }else{
                initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialDotPanEndNotifierState=initialPanEndNotifierState;
              }
              for (final table in currentPositions[dbId]!) {
                liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
              }
              liveTablePositions.value=currentPositions[dbId]!;

              dotPositionsNotifier.value=positionDotTypeModelListList;
              dotPanEndNotifier.value=dotPanEndModelList;
              Constants.tableName=event.params['inputData']['table_name'];
              Constants.tableId="db:${Constants.dbName}-table:${Constants.tableName}" ;

              emit(state.copyWith(isSchemaSaveLoading: false, databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
                  tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
                  dotPanEndNotifierState: dotPanEndModelList, isCreateTableError: false, createNewTable: false
              ));
            }

          }

        }else{
          Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
          _isTableLoadingMap[Constants.dbId] = false;
          emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));
        }

      }else{

        emit(state.copyWith(isCreateTableLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(isCreateTableLoading: false));
    }
  }
  Future<void> _onTableDeleteEvent(TableDeleteEvent event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(tableDeleteLoading: true));
      DeleteTableModel createTableModel = await _homeRepo.dropTable(event.params);
      if (createTableModel.status == "success") {
        Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
        _isTableLoadingMap[Constants.dbId] = true;
        emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));

        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "db_id": Constants.dbId,
          }
        };
        NewTableModelClass newTableModelClass = await _homeRepo.getTable(params);
        if (newTableModelClass.status == "success") {
          Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
          _tableListMap[Constants.dbId] = newTableModelClass.data??[];
          Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
          _isTableLoadingMap[Constants.dbId] = false;

          Map<String, List<TablePositionModel>> currentPositions  = {};
          Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
          Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
          Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
          transformationController.value = Matrix4.identity();
          final Map<String, dynamic> params = {
            "inputData": {
              "db_name": Constants.dbName,
              "db_id": Constants.dbId,
            }
          };
          DatabaseDetailsModel databaseDetailsModel = await _homeRepo.getDBDetails(params);
          List<TableColumnHeightWidthModel> tableColumnHeightWidth = [];
          if (databaseDetailsModel.status == "success") {
            if(databaseDetailsModel.data!=null && databaseDetailsModel.data!.tables!=null && databaseDetailsModel.data!.tables!.isNotEmpty){
              var dbId = databaseDetailsModel.data!.id;


              var tablePositions=databaseDetailsModel.data!.tablePositions;
              var tapArrow=databaseDetailsModel.data!.tapArrow;
              var pullArrow=databaseDetailsModel.data!.pullArrow;

              List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
              List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
              List<DotPanEndModel?> dotPanEndModelList=[];

              if (tablePositions != null && tablePositions.isNotEmpty) {
                for (int i = 0; i < tablePositions.length; i++) {
                  var tablePositionModel = tablePositions[i];
                  currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);

                  TablePositionModel newTablePositionModel = TablePositionModel(
                    positionOffset: Offset(
                      tablePositionModel.positionOffset!.dx ?? 0.0,
                      tablePositionModel.positionOffset!.dy ?? 0.0,
                    ),
                    tableId: tablePositionModel.tableId ?? "",
                    dbId: tablePositionModel.dbId ?? "",
                    tableName: tablePositionModel.tableName ?? "",
                  );

                  currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);

                  var tableId = tablePositionModel.tableId;
                  TableColumnHeightWidthModel tableColumnHeightWidthModel =
                  TableColumnHeightWidthModel(
                    tableColumnHeightWidth: const Size(202, 202),
                    tableId: tableId ?? "",
                    dbId: dbId ?? "",
                  );
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }

                initialTablePositions = initialCurrentPositions;
                initialTablePositions = currentPositions;
              }
              else{
                if (!currentPositions.containsKey(dbId)){
                  for(int i=0;i<databaseDetailsModel.data!.tables!.length;i++){
                    var tableId = databaseDetailsModel.data!.tables![i].id;
                    var tableName = databaseDetailsModel.data!.tables![i].table_name;
                    currentPositions.putIfAbsent(dbId??"", () => []);
                    currentPositions[dbId]!.add(
                      TablePositionModel(
                          positionOffset: const Offset(0.0, 0.0),
                          tableId: tableId??"",
                          dbId: dbId??"",
                          tableName: tableName??""
                      ),
                    );
                    initialTablePositions.putIfAbsent(dbId??"", () => []);
                    initialTablePositions[dbId]!.add(
                      TablePositionModel(
                          positionOffset: const Offset(0.0, 0.0),
                          tableId: tableId??"",
                          dbId: dbId??"",
                          tableName: tableName??""
                      ),
                    );

                    TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableId??"", dbId: dbId??"");
                    tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                  }
                  initialTablePositions= initialCurrentPositions;
                  initialTablePositions=currentPositions;
                }
              }
              if(tapArrow!=null && tapArrow.isNotEmpty){
                for(int i=0;i<tapArrow.length;i++){
                  List<NodeTapModel?> nodeTapNotifier= [];
                  nodeTapNotifier.add(NodeTapModel(
                      dotType: tapArrow[i].startTable?.dotType??"",
                      schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                      nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                      leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                      rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                      relation: tapArrow[i].startTable?.relation??"",
                      tableId: tapArrow[i].startTable?.tableId??"",
                      columnId: tapArrow[i].startTable?.columnId??"",
                      tableName: tapArrow[i].startTable?.tableName??"",
                      columnName: tapArrow[i].startTable?.columnName??""
                  ));
                  nodeTapNotifier.add(NodeTapModel(
                      dotType: tapArrow[i].endTable?.dotType??"",
                      schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                      nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                      leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                      rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                      relation: tapArrow[i].endTable?.relation??"",
                      tableId: tapArrow[i].endTable?.tableId??"",
                      columnId: tapArrow[i].endTable?.columnId??"",
                      tableName: tapArrow[i].endTable?.tableName??"",
                      columnName: tapArrow[i].endTable?.columnName??""
                  ));
                  updatedNodeAllTapNotifier.add(nodeTapNotifier);
                }
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
                initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              }else{
                initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              }
              if(pullArrow!=null && pullArrow.isNotEmpty){
                for(int i=0;i<pullArrow.length;i++){
                  List<PositionDotTypeModel> positionDotTypeModelList=[];
                  positionDotTypeModelList.add(
                      PositionDotTypeModel(
                          offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                          dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                          schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                          tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                          columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                          tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                          columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                          relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                      )
                  );
                  positionDotTypeModelList.add(
                      PositionDotTypeModel(
                          offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                          dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                          schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                          tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                          columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                          tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                          columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                          relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                      )
                  );
                  positionDotTypeModelListList.add(positionDotTypeModelList);
                  dotPanEndModelList.add(
                      DotPanEndModel(
                          dotType: pullArrow[i].pullEnd?.dotType??"",
                          schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                          nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                          leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                          rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                          relation: pullArrow[i].pullEnd?.relation??"1:N",
                          tableId: pullArrow[i].pullEnd?.tableId??"",
                          columnId: pullArrow[i].pullEnd?.columnId??"",
                          tableName: pullArrow[i].pullEnd?.tableName??"",
                          columnName:pullArrow[i].pullEnd?.columnName??"",
                          firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                          firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                          firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                          firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                      )
                  );
                }

                initialDotPanEndNotifierState=initialPanEndNotifierState;
                initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
                initialDotPanEndNotifierState=initialPanEndNotifierState;

              }else{
                initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialDotPanEndNotifierState=initialPanEndNotifierState;
              }
              for (final table in currentPositions[dbId]!) {
                liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
              }
              liveTablePositions.value=currentPositions[dbId]!;

              dotPositionsNotifier.value=positionDotTypeModelListList;
              dotPanEndNotifier.value=dotPanEndModelList;


              final newUrl = Uri(
                path: '/connection/${Constants.connectionSlug}',
              ).toString();
              Future.delayed(const Duration(milliseconds: 50), () {
                final data = {};
                pushHistoryState(data, '', newUrl);
              });
             /* Future.delayed(Duration(milliseconds: 1), () {
                if(kIsWeb){
                  web.window.history.pushState(
                    {}.jsify(),
                    '',
                    newUrl,
                  );
                }

              });*/
              isBottomPanel.value=false;

              emit(state.copyWith(isSchemaSaveLoading: false, databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
                  tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
                  dotPanEndNotifierState: dotPanEndModelList,tableDeleteLoading: false,isTableLoadingMap: _isTableLoadingMap,tableListMap: _tableListMap
              ));
            }

          }
        }else{
          Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
          _isTableLoadingMap[Constants.dbId] = false;
          emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap, tableDeleteLoading: false));
        }

      }else{

        emit(state.copyWith(tableDeleteLoading: false,));
      }
    } catch (e) {
      emit(state.copyWith(tableDeleteLoading: false));
    }
  }
  Future<void> _onCopyTableEvent(CopyTableEvent event, Emitter<HomeState> emit) async {
    try {
      CopyTableModel copyTableModel = await _homeRepo.copyTable(event.params);
      if (copyTableModel.status == "success") {
        Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
        _isTableLoadingMap[Constants.dbId] = true;
        emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
            "db_id": Constants.dbId,
          }
        };
        NewTableModelClass newTableModelClass = await _homeRepo.getTable(params);
        if (newTableModelClass.status == "success") {
          Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
          _tableListMap[Constants.dbId] = newTableModelClass.data??[];
          Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
          _isTableLoadingMap[Constants.dbId] = false;
          emit(state.copyWith(isCreateTableLoading: false,isTableLoadingMap: _isTableLoadingMap,tableListMap: _tableListMap));

          Map<String, List<TablePositionModel>> currentPositions  = {};
          Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
          Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
          Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
          transformationController.value = Matrix4.identity();
          final Map<String, dynamic> params = {
            "inputData": {
              "db_name": Constants.dbName,
              "db_id": Constants.dbId,
            }
          };
          DatabaseDetailsModel databaseDetailsModel = await _homeRepo.getDBDetails(params);
          List<TableColumnHeightWidthModel> tableColumnHeightWidth = [];
          if (databaseDetailsModel.status == "success") {
            if(databaseDetailsModel.data!=null && databaseDetailsModel.data!.tables!=null && databaseDetailsModel.data!.tables!.isNotEmpty){
              var dbId = databaseDetailsModel.data!.id;

              var tablePositions=databaseDetailsModel.data!.tablePositions;
              var tapArrow=databaseDetailsModel.data!.tapArrow;
              var pullArrow=databaseDetailsModel.data!.pullArrow;

              List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
              List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
              List<DotPanEndModel?> dotPanEndModelList=[];

              if (tablePositions != null && tablePositions.isNotEmpty) {
                for (int i = 0; i < tablePositions.length; i++) {
                  var tablePositionModel = tablePositions[i];
                  currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);

                  TablePositionModel newTablePositionModel = TablePositionModel(
                    positionOffset: Offset(
                      tablePositionModel.positionOffset!.dx ?? 0.0,
                      tablePositionModel.positionOffset!.dy ?? 0.0,
                    ),
                    tableId: tablePositionModel.tableId ?? "",
                    dbId: tablePositionModel.dbId ?? "",
                    tableName: tablePositionModel.tableName ?? "",
                  );

                  currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);

                  var tableId = tablePositionModel.tableId;
                  TableColumnHeightWidthModel tableColumnHeightWidthModel =
                  TableColumnHeightWidthModel(
                    tableColumnHeightWidth: const Size(202, 202),
                    tableId: tableId ?? "",
                    dbId: dbId ?? "",
                  );
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }

                initialTablePositions = initialCurrentPositions;
                initialTablePositions = currentPositions;
              }
              else{
                if (!currentPositions.containsKey(dbId)){
                  for(int i=0;i<databaseDetailsModel.data!.tables!.length;i++){
                    var tableId = databaseDetailsModel.data!.tables![i].id;
                    var tableName = databaseDetailsModel.data!.tables![i].table_name;
                    currentPositions.putIfAbsent(dbId??"", () => []);
                    currentPositions[dbId]!.add(
                      TablePositionModel(
                          positionOffset: const Offset(0.0, 0.0),
                          tableId: tableId??"",
                          dbId: dbId??"",
                          tableName: tableName??""
                      ),
                    );
                    initialTablePositions.putIfAbsent(dbId??"", () => []);
                    initialTablePositions[dbId]!.add(
                      TablePositionModel(
                          positionOffset: const Offset(0.0, 0.0),
                          tableId: tableId??"",
                          dbId: dbId??"",
                          tableName: tableName??""
                      ),
                    );

                    TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableId??"", dbId: dbId??"");
                    tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                  }
                  initialTablePositions= initialCurrentPositions;
                  initialTablePositions=currentPositions;
                }
              }
              if(tapArrow!=null && tapArrow.isNotEmpty){
                for(int i=0;i<tapArrow.length;i++){
                  List<NodeTapModel?> nodeTapNotifier= [];
                  nodeTapNotifier.add(NodeTapModel(
                      dotType: tapArrow[i].startTable?.dotType??"",
                      schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                      nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                      leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                      rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                      relation: tapArrow[i].startTable?.relation??"",
                      tableId: tapArrow[i].startTable?.tableId??"",
                      columnId: tapArrow[i].startTable?.columnId??"",
                      tableName: tapArrow[i].startTable?.tableName??"",
                      columnName: tapArrow[i].startTable?.columnName??""
                  ));
                  nodeTapNotifier.add(NodeTapModel(
                      dotType: tapArrow[i].endTable?.dotType??"",
                      schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                      nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                      leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                      rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                      relation: tapArrow[i].endTable?.relation??"",
                      tableId: tapArrow[i].endTable?.tableId??"",
                      columnId: tapArrow[i].endTable?.columnId??"",
                      tableName: tapArrow[i].endTable?.tableName??"",
                      columnName: tapArrow[i].endTable?.columnName??""
                  ));
                  updatedNodeAllTapNotifier.add(nodeTapNotifier);
                }
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
                initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              }else{
                initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              }
              if(pullArrow!=null && pullArrow.isNotEmpty){
                for(int i=0;i<pullArrow.length;i++){
                  List<PositionDotTypeModel> positionDotTypeModelList=[];
                  positionDotTypeModelList.add(
                      PositionDotTypeModel(
                          offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                          dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                          schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                          tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                          columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                          tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                          columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                          relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                      )
                  );
                  positionDotTypeModelList.add(
                      PositionDotTypeModel(
                          offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                          dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                          schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                          tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                          columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                          tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                          columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                          relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                      )
                  );
                  positionDotTypeModelListList.add(positionDotTypeModelList);
                  dotPanEndModelList.add(
                      DotPanEndModel(
                          dotType: pullArrow[i].pullEnd?.dotType??"",
                          schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                          nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                          leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                          rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                          relation: pullArrow[i].pullEnd?.relation??"1:N",
                          tableId: pullArrow[i].pullEnd?.tableId??"",
                          columnId: pullArrow[i].pullEnd?.columnId??"",
                          tableName: pullArrow[i].pullEnd?.tableName??"",
                          columnName:pullArrow[i].pullEnd?.columnName??"",
                          firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                          firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                          firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                          firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                      )
                  );
                }

                initialDotPanEndNotifierState=initialPanEndNotifierState;
                initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
                initialDotPanEndNotifierState=initialPanEndNotifierState;

              }else{
                initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
                initialDotPanEndNotifierState=initialPanEndNotifierState;
              }
              for (final table in currentPositions[dbId]!) {
                liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
              }
              liveTablePositions.value=currentPositions[dbId]!;

              dotPositionsNotifier.value=positionDotTypeModelListList;
              dotPanEndNotifier.value=dotPanEndModelList;


              emit(state.copyWith(isSchemaSaveLoading: false, databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
                  tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
                  dotPanEndNotifierState: dotPanEndModelList
              ));
            }

          }

        }else{
          Map<String, bool> _isTableLoadingMap = Map<String, bool>.from(state.isTableLoadingMap);
          _isTableLoadingMap[Constants.dbId] = false;
          emit(state.copyWith(isTableLoadingMap: _isTableLoadingMap));
        }

      }else{

        emit(state.copyWith(isCreateTableLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(isCreateTableLoading: false));
    }
  }
  Future<void> _onCreateTablePreviewQuery(CreateTablePreviewQuery event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(isCreateTableQueryLoading: true, isCreateTableErrorQueryLoading: true));
      CreateTableQuery createTableModel = await _homeRepo.createTablePreviewQuery(event.params);
      if (createTableModel.status == "success") {
        emit(state.copyWith(isCreateTableQueryLoading: false,isCreateTableErrorQueryLoading: false));
      }else{
        emit(state.copyWith(isCreateTableQueryLoading: false,isCreateTableErrorQueryLoading: true));
      }
    } catch (e) {
      emit(state.copyWith(isCreateTableQueryLoading: false));
    }
  }
  Future<void> _onRenameTableEvent(RenameTableEvent event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(
        renameTableLoading: true,
      ));
      List<List<NodeTapModel?>> updatedNodeAllTapNotifier = [];
      List<List<PositionDotTypeModel>> positionDotTypeModelListList=[];
      List<DotPanEndModel?> dotPanEndModelList=[];

      RenameTableModel renameTableModel = await _homeRepo.renameTable(event.params);
      if (renameTableModel.status == "success") {
        final Map<String, dynamic> params = {
          "inputData": {
            "db_name": Constants.dbName,
          }
        };
        NewTableModelClass newTableModelClass = await _homeRepo.getTable(params);
        if (newTableModelClass.status == "success") {
          Map<String, List<Tables>> _oldTableListMap = Map<String, List<Tables>>.from(state.tableListMap);
          final tableList = _oldTableListMap[event.params['inputData']['db_id']] ?? [];
          Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
          print("tableListMap::${event.params['inputData']['db_id']}");
          _tableListMap[event.params['inputData']['db_id']] = newTableModelClass.data??[];


          List<TableColumnHeightWidthModel> tableColumnHeightWidth = [];
          Map<String, List<TablePositionModel>> currentPositions  = {};
          Map<String, List<TablePositionModel>> initialCurrentPositions  = {};
          Map<String, List<List<NodeTapModel?>>> initialUpdatedNodeAllTapNotifier = {};
          Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState = {};
          final Map<String, dynamic> params = {
            "inputData": {
              "db_name": Constants.dbName,
              "db_id": Constants.dbId,
            }
          };
          DatabaseDetailsModel databaseDetailsModel = await _homeRepo.getDBDetails(params);
          if(databaseDetailsModel.data!=null && databaseDetailsModel.data!.tables!=null && databaseDetailsModel.data!.tables!.isNotEmpty){
            var dbId = databaseDetailsModel.data!.id;
            transformationController.value = Matrix4.identity();

            var tablePositions=databaseDetailsModel.data!.tablePositions;
            var tapArrow=databaseDetailsModel.data!.tapArrow;
            var pullArrow=databaseDetailsModel.data!.pullArrow;

            if (tablePositions != null && tablePositions.isNotEmpty) {
              for (int i = 0; i < tablePositions.length; i++) {
                var tablePositionModel = tablePositions[i];
                currentPositions.putIfAbsent(tablePositionModel.dbId ?? "", () => []);
                TablePositionModel newTablePositionModel = TablePositionModel(
                  positionOffset: Offset(
                    tablePositionModel.positionOffset!.dx ?? 0.0,
                    tablePositionModel.positionOffset!.dy ?? 0.0,
                  ),
                  tableId: tablePositionModel.tableId ?? "",
                  dbId: tablePositionModel.dbId ?? "",
                  tableName: tablePositionModel.tableName ?? "",
                );

                currentPositions[tablePositionModel.dbId]!.add(newTablePositionModel);

                var tableId = tablePositionModel.tableId;
                TableColumnHeightWidthModel tableColumnHeightWidthModel =
                TableColumnHeightWidthModel(
                  tableColumnHeightWidth: const Size(202, 202),
                  tableId: tableId ?? "",
                  dbId: dbId ?? "",
                );
                tableColumnHeightWidth.add(tableColumnHeightWidthModel);
              }

              initialTablePositions = initialCurrentPositions;
              initialTablePositions = currentPositions;
            }
            else{
              if (!currentPositions.containsKey(dbId)){
                for(int i=0;i<databaseDetailsModel.data!.tables!.length;i++){
                  var tableId = databaseDetailsModel.data!.tables![i].id;
                  var tableName = databaseDetailsModel.data!.tables![i].table_name;
                  currentPositions.putIfAbsent(dbId??"", () => []);
                  currentPositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );
                  initialTablePositions.putIfAbsent(dbId??"", () => []);
                  initialTablePositions[dbId]!.add(
                    TablePositionModel(
                        positionOffset: const Offset(0.0, 0.0),
                        tableId: tableId??"",
                        dbId: dbId??"",
                        tableName: tableName??""
                    ),
                  );

                  TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableId??"", dbId: dbId??"");
                  tableColumnHeightWidth.add(tableColumnHeightWidthModel);
                }
                initialTablePositions= initialCurrentPositions;
                initialTablePositions=currentPositions;
              }
            }
            if(tapArrow!=null && tapArrow.isNotEmpty){
              for(int i=0;i<tapArrow.length;i++){
                List<NodeTapModel?> nodeTapNotifier= [];
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].startTable?.dotType??"",
                    schemaIndex: tapArrow[i].startTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].startTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].startTable?.startLeftOffset?.dx??0.0, tapArrow[i].startTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].startTable?.startRightOffset?.dx??0.0, tapArrow[i].startTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].startTable?.relation??"",
                    tableId: tapArrow[i].startTable?.tableId??"",
                    columnId: tapArrow[i].startTable?.columnId??"",
                    tableName: tapArrow[i].startTable?.tableName??"",
                    columnName: tapArrow[i].startTable?.columnName??""
                ));
                nodeTapNotifier.add(NodeTapModel(
                    dotType: tapArrow[i].endTable?.dotType??"",
                    schemaIndex: tapArrow[i].endTable?.schemaIndex ?? 0,
                    nodeIndex:  tapArrow[i].endTable?.nodeIndex ?? 0,
                    leftDotPosition: Offset(tapArrow[i].endTable?.startLeftOffset?.dx??0.0, tapArrow[i].endTable?.startLeftOffset?.dy??0.0),
                    rightDotPosition: Offset(tapArrow[i].endTable?.startRightOffset?.dx??0.0, tapArrow[i].endTable?.startRightOffset?.dy??0.0),
                    relation: tapArrow[i].endTable?.relation??"",
                    tableId: tapArrow[i].endTable?.tableId??"",
                    columnId: tapArrow[i].endTable?.columnId??"",
                    tableName: tapArrow[i].endTable?.tableName??"",
                    columnName: tapArrow[i].endTable?.columnName??""
                ));
                updatedNodeAllTapNotifier.add(nodeTapNotifier);
              }
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialUpdatedNodeAllTapNotifier[Constants.schemaDbId ?? ""]!.addAll(updatedNodeAllTapNotifier);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
              print("initialUpdatedNodeAllTapNotifier::${initialUpdatedNodeAllTapNotifier}");
            }else{
              initialUpdatedNodeAllTapNotifier.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialNodeAllTapNotifier=initialUpdatedNodeAllTapNotifier;
            }
            if(pullArrow!=null && pullArrow.isNotEmpty){
              for(int i=0;i<pullArrow.length;i++){
                List<PositionDotTypeModel> positionDotTypeModelList=[];
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.startTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.startTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.startTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.startTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.startTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.startTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.startTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.startTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.startTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.startTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelList.add(
                    PositionDotTypeModel(
                        offset: Offset(pullArrow[i].pullUpdate?.endTable?.offset?.dx??0.0, pullArrow[i].pullUpdate?.endTable?.offset?.dy??0.0),
                        dotType: pullArrow[i].pullUpdate?.endTable?.dotType??"",
                        schemaIndex: pullArrow[i].pullUpdate?.endTable?.schemaIndex??0, nodeIndex: pullArrow[i].pullUpdate?.endTable?.nodeIndex??0,
                        tableId: pullArrow[i].pullUpdate?.endTable?.tableId??"",
                        columnId: pullArrow[i].pullUpdate?.endTable?.columnId??"",
                        tableName: pullArrow[i].pullUpdate?.endTable?.tableName??"",
                        columnName: pullArrow[i].pullUpdate?.endTable?.columnName??"",
                        relation: pullArrow[i].pullUpdate?.endTable?.relation??"1:N"
                    )
                );
                positionDotTypeModelListList.add(positionDotTypeModelList);
                dotPanEndModelList.add(
                    DotPanEndModel(
                        dotType: pullArrow[i].pullEnd?.dotType??"",
                        schemaIndex: pullArrow[i].pullEnd?.schemaIndex??0,
                        nodeIndex: pullArrow[i].pullEnd?.nodeIndex??0,
                        leftDotPosition: Offset(pullArrow[i].pullEnd?.leftDotPosition?.dx??0.0, pullArrow[i].pullEnd?.leftDotPosition?.dy??0.0),
                        rightDotPosition: Offset(pullArrow[i].pullEnd?.rightDotPosition?.dx??0.0, pullArrow[i].pullEnd?.rightDotPosition?.dy??0.0),
                        relation: pullArrow[i].pullEnd?.relation??"1:N",
                        tableId: pullArrow[i].pullEnd?.tableId??"",
                        columnId: pullArrow[i].pullEnd?.columnId??"",
                        tableName: pullArrow[i].pullEnd?.tableName??"",
                        columnName:pullArrow[i].pullEnd?.columnName??"",
                        firstTableId: pullArrow[i].pullEnd?.firstTableId??"",
                        firstColumnId: pullArrow[i].pullEnd?.firstColumnId??"",
                        firstTableName: pullArrow[i].pullEnd?.firstTableName??"",
                        firstColumnName: pullArrow[i].pullEnd?.firstColumnName??""
                    )
                );
              }

              initialDotPanEndNotifierState=initialPanEndNotifierState;
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialPanEndNotifierState[Constants.schemaDbId ?? ""]!.addAll(dotPanEndModelList);
              initialDotPanEndNotifierState=initialPanEndNotifierState;

            }else{
              initialPanEndNotifierState.putIfAbsent(Constants.schemaDbId ?? "", () => []);
              initialDotPanEndNotifierState=initialPanEndNotifierState;
            }
            for (final table in currentPositions[dbId]!) {
              liveTableOffsets[table.tableId] = ValueNotifier<Offset>(table.positionOffset);
            }
            liveTablePositions.value=currentPositions[dbId]!;

            dotPositionsNotifier.value=positionDotTypeModelListList;
            dotPanEndNotifier.value=dotPanEndModelList;
            emit(state.copyWith(isSchemaLoading: false, databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
                tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
                dotPanEndNotifierState: dotPanEndModelList
            ));
          }

          if(state.selectedTable!=null && newTableModelClass.data!=null){
            var selectTableId=state.selectedTable!.id??"";
            for (int i = 0; i < tableList.length; i++) {
              var table = tableList[i];
              if (table.id == selectTableId) {
                if(newTableModelClass.data!.length==tableList.length){
                  Constants.tableId = newTableModelClass.data![i].id ?? "";
                  Constants.tableName = newTableModelClass.data![i].table_name ?? "";
                  add(SelectNewTableEvent(selectedTable:  newTableModelClass.data![i]),);
                  add(
                    BrowseDataEvent(params: {
                      "inputData": {
                        "db_name": Constants.dbName,
                        "table_name": table.table_name,
                        "table_id": Constants.tableId,
                        "limit": "25",
                        "page": "1",
                        "custom_query":
                        "Select * From ${Constants.tableName};",
                      }
                    }),
                  );

                  final newUrl = Uri(
                    path: '/connection/${Constants.connectionSlug}/browser',
                    queryParameters: {
                      'db': Constants.dbName,
                      'table': Constants.tableName,
                    },
                  ).toString();
                  Future.delayed(const Duration(milliseconds: 50), () {
                    final data = {
                      'dbName': Constants.dbName,
                      'dbId': Constants.dbId,
                      'tableName': Constants.tableName,
                      'tableId': Constants.tableId,
                      'isBottomPanel': true,
                      'isCreateTable': false,
                      'activeIndex': 0,
                      'active_index_label': "",
                    };

                    pushHistoryState(data, '', newUrl);
                  });
                  /*if(kIsWeb){
                    Future.delayed(Duration(milliseconds: 100), () {
                      web.window.history.pushState(
                        {
                          'dbName': Constants.dbName,
                          'dbId': Constants.dbId,
                          'tableName': Constants.tableName,
                          'tableId': Constants.tableId,
                          'isBottomPanel': true,
                          'isCreateTable': false,
                          'activeIndex': 0,
                          'active_index_label': "",
                        }.jsify(),
                        '',
                        newUrl,
                      );
                    });
                  }
*/


                  print("Matched table index: $i");
                }

                break; // Found match, exit loop
              }
            }
          }

          emit(state.copyWith(tableListMap: _tableListMap,databaseDetails: databaseDetailsModel.data,tablePositions: currentPositions,
              tableColumnHeightWidth: tableColumnHeightWidth, nodeTapModelWithRelationPath: updatedNodeAllTapNotifier??[],
              dotPanEndNotifierState: dotPanEndModelList, renameTableLoading: false));
        }
        else{
          emit(state.copyWith(renameTableLoading: false));
        }
      }
      else{
        emit(state.copyWith(renameTableLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(renameTableLoading: false));
    }
  }
  Future<void> _onEditTableEvent(EditTableEvent event, Emitter<HomeState> emit) async {
    try {

      emit(state.copyWith(
        editStructureLoading: true,
      ));

      NewColumnModel newColumnModel = await _homeRepo.getColumn(event.params);
      if (newColumnModel.status == "success") {
        Map<String, List<Columns>> _columnListMap = Map<String, List<Columns>>.from(state.columnListMap);
        _columnListMap[event.params['inputData']['table_id']] = newColumnModel.data!.columns??[];
        List<ColumnModelClass> allColumnModelClassList= [];
        if(newColumnModel.data!.columns!=null &&newColumnModel.data!.columns!.isNotEmpty){
          for(int i=0; i<newColumnModel.data!.columns!.length;i++){
            String? rawDefault = newColumnModel.data!.columns![i].columnDefault?.toString();
            String columnDefaultDisplay = (rawDefault == null)
                ? "NULL"
                : (rawDefault.trim().isEmpty)
                ? "NONE"
                : (rawDefault.toLowerCase().contains("current_timestamp"))
                ? "current_timestamp"
                : "As defined:";
            String rawType = newColumnModel.data!.columns![i].type.toString().trim();
            String extractedValue = "";
            final regex = RegExp(r'\(([^)]+)\)$');
            final match = regex.firstMatch(rawType);
            if (match != null) {
              extractedValue = match.group(1) ?? "";
            }

            allColumnModelClassList.add(
                ColumnModelClass(
                  columnName: newColumnModel.data!.columns![i].name.toString(),
                  columnOldName: newColumnModel.data!.columns![i].name.toString(),
                  columnId: newColumnModel.data!.columns![i].id.toString(),
                  oldColumnId: newColumnModel.data!.columns![i].id.toString(),
                  columnType: extractBaseType(newColumnModel.data!.columns![i].type.toString()),
                  oldColumnType: extractBaseType(newColumnModel.data!.columns![i].type.toString()),
                  columnLength: extractedValue,
                  oldColumnLength: extractedValue,
                  columnDefault: newColumnModel.data!.columns![i].key == "PRI" ? "None" : columnDefaultDisplay,
                  oldColumnDefault: newColumnModel.data!.columns![i].key == "PRI" ? "None" : columnDefaultDisplay,
                  columnDefaultValue: newColumnModel.data!.columns![i].columnDefault,
                  oldColumnDefaultValue: newColumnModel.data!.columns![i].columnDefault,
                  columnCollation: newColumnModel.data!.columns![i].collation?.toString() ?? "",
                  oldColumnCollation: newColumnModel.data!.columns![i].collation?.toString() ?? "",
                  columnAttributes: "",
                  oldColumnAttributes: "",
                  columnNull: newColumnModel.data!.columns![i].columnNull.toString().toLowerCase().contains('yes'),
                  oldColumnNull: newColumnModel.data!.columns![i].columnNull.toString().toLowerCase().contains('yes'),
                  columnIndex: newColumnModel.data!.columns![i].key.toString(),
                  oldColumnIndex: newColumnModel.data!.columns![i].key.toString(),
                  columnAI: newColumnModel.data!.columns![i].extra.toString().toLowerCase().contains('auto_increment'),
                  oldColumnAI: newColumnModel.data!.columns![i].extra.toString().toLowerCase().contains('auto_increment'),
                  columnComment: newColumnModel.data!.columns![i].comment.toString(),
                  oldColumnComment: newColumnModel.data!.columns![i].comment.toString(),
                  columnVirtuality: "",
                  oldColumnVirtuality: "",
                  columnVirtualityValue: "",
                  oldColumnVirtualityValue: "",
                  columnMoveType: "",
                  oldColumnMoveType: "",
                  columnMediaType: "",
                  oldColumnMediaType: "",
                  columnDisplayTransformation: "",
                  oldColumnDisplayTransformation: "",
                  columnDisplayTransformationOption: "",
                  oldColumnDisplayTransformationOption: "",
                  columnInputTransformation: "",
                  oldColumnInputTransformation: "",
                  columnInputTransformationOption: "",
                  oldColumnInputTransformationOption: "",
                )
            );
          }
        }

        emit(state.copyWith(editStructureModelClassList:allColumnModelClassList, editStructureLoading: false));

      }else{
        emit(state.copyWith(
          editStructureLoading: false,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        editStructureLoading: false,
      ));
    }
  }
  Future<void> _onCreateDBEvent(CreateDBEvent event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(isDbCreateLoading: true, isDbCreateErrorLoading:true));
      CreateDBModel createDBModel = await _homeRepo.createDatabase(event.params);
      if (createDBModel.status == "success") {
        _onDatabaseLoadingEvent(DatabaseLoadingEvent(true), emit);
        Map<String, String> myMap = {};
        NewDatabaseModel newDatabaseModel = await _homeRepo.getDB(myMap);
        if (newDatabaseModel.status == "success") {
          emit(state.copyWith(databaseList: newDatabaseModel.data,isDBLoading: false, isDbCreateLoading: false, isDbCreateErrorLoading:false));
        }else{
          emit(state.copyWith(isDbCreateLoading: false, isDBLoading: false));
        }
      }else{
        emit(state.copyWith(isDbCreateLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(isDbCreateLoading: false));
    }
  }
  String extractBaseType(String rawType) {
    final match = RegExp(r'^([a-zA-Z]+)').firstMatch(rawType);
    return match != null ? match.group(1)! : rawType;
  }

  Future<void> _onExportDatabaseEvent(ExportDatabaseEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(isExportLoading: true));
    bool status = await _homeRepo.exportDatabase(event.params);
    emit(state.copyWith(isExportLoading: status));

  }

  Future<void> _onExportTableEvent(ExportTableEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(isExportLoading: true));
    bool status = await _homeRepo.exportTable(event.params);
    emit(state.copyWith(isExportLoading: status));
  }
  Future<void> _onImportTableEvent(ImportTableEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(isTableImportLoading: true));
    bool status = await _homeRepo.importTable(params:event.params,filePath:event.filePath,fileBytes:event.fileBytes,fileName:event.fileName);
    emit(state.copyWith(isTableImportLoading: status));
    final Map<String, dynamic> param = {
      "inputData": {
        "db_name": Constants.dbName,
        "db_id": Constants.dbId
      }
    };
    NewTableModelClass newTableModelClass = await _homeRepo.getTable(param);
    if (newTableModelClass.status == "success") {
      Map<String, List<Tables>> _tableListMap = Map<String, List<Tables>>.from(state.tableListMap);
      _tableListMap[Constants.dbId] = newTableModelClass.data??[];
      emit(state.copyWith(tableListMap: _tableListMap ));
    }
    if(Constants.schemaDbName!="dbName"){
      add(
          DatabaseDetailsRefreshEvent(
              params: {
                "inputData": {
                  "db_name": Constants.schemaDbName,
                  "db_id": Constants.schemaDbId
                }
              }
          )
      );
    }



  }

  Future<void> _onArrowCreationEvent(ArrowCreationEvent event, Emitter<HomeState> emit) async {
    try {
      bool status = await _homeRepo.createArrow(event.params);
      event.completer.complete(status);
    } catch (e) {
      event.completer.completeError(e);
    }
  }
}


