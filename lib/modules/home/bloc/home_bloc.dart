import 'dart:async';
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/dot_pan_end_model.dart';
import 'package:sql_manager/modules/home/model/node_tap_model.dart';
import 'package:sql_manager/modules/home/model/selection_arrow_model.dart';
import 'package:sql_manager/modules/home/model/table_column_height_width_model.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState(isFetchingData: false)) {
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
  }


  FutureOr<void> _onSelect(SelectTableEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedSchemaTableModel: event.selectedSchemaTableModel));
  }

  FutureOr<void> _onExpandedTile(ToggleExpansionEvent event, Emitter<HomeState> emit) {
    final updatedExpansionState = Map<int, bool>.from(state.expandedNodes);
    updatedExpansionState[event.nodeId] = !(updatedExpansionState[event.nodeId] ?? false);

    emit(state.copyWith(expandedNodes: updatedExpansionState));
  }
  FutureOr<void> _onSqlColumnSelection(SqlColumnSelectionEvent event, Emitter<HomeState> emit) {
    final updatedSqlColumnSelectionState = Map<int, bool>.from(state.sqlColumnSelectionNode);
    updatedSqlColumnSelectionState[event.nodeId] = event.nodeValue??false;

    emit(state.copyWith(sqlColumnSelectionNode: updatedSqlColumnSelectionState));
  }

  FutureOr<void> _onHoverTile(HoverNodeEvent event, Emitter<HomeState> emit) {
    final updatedHoverState = Map<int, bool>.from(state.hoverNodes);
    updatedHoverState[event.nodeId] = event.isEntering; /*!(updatedHoverState[event.nodeId] ?? false);*/

    emit(state.copyWith(hoverNodes: updatedHoverState));
  }
  FutureOr<void> _onHoverTable(HoverTableEvent event, Emitter<HomeState> emit) {
    final updatedHoverState = Map<int, bool>.from(state.tableHoverNodes);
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
      add(UpdateRelationEvent(relation: event.pathRelationShipModel!.relation, relationIndex: event.pathRelationShipModel!.relationIndex, type: event.pathRelationShipModel!.type));
    }
  }

  FutureOr<void> _onNodeTapModelWithRelationPath(NodeTapModelWithRelationPathEvent event, Emitter<HomeState> emit) {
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
              columnId: model.columnId
            );
            tempTapModelList.add(tempModel);
          }
        }
      }
      tempList[event.relationIndex] = tempTapModelList;
      print('The tempList is $tempList');
      emit(state.copyWith(nodeTapModelWithRelationPath: tempList));
    }else{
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
              firstColumnId: item.firstColumnId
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
      print("index:::$index");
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

  FutureOr<void> _onTablePositions(TablePositionsEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(tablePositions: event.tablePositions));
  }
  FutureOr<void> _onRemoveTablePosition(RemoveTablePosition event, Emitter<HomeState> emit) {
    var tempList = [...state.tablePositions];
    int index = tempList.indexWhere((element) => element.tableId == event.tablePositionModel.tableId);
    if(index != -1){
      tempList.removeAt(index);
      emit(state.copyWith(tablePositions: [...tempList]));
    }
  }

  FutureOr<void> _onTableColumnHeightWidthEvent(TableColumnHeightWidthEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(tableColumnHeightWidth: event.tableColumnHeightWidth));
  }



  FutureOr<void> _onRemoveTableColumnHeightWidth(RemoveTableColumnHeightWidth event, Emitter<HomeState> emit) {
    var tempList = [...state.tableColumnHeightWidth];
    int index = tempList.indexWhere((element) => element.tableId == event.tableColumnHeightWidthModel.tableId);
    if(index != -1){
      tempList.removeAt(index);
      emit(state.copyWith(tableColumnHeightWidth: [...tempList]));
    }
  }

  FutureOr<void> _onRemoveColumnNodeTapModelWithRelationPath(
      RemoveColumnNodeTapModelWithRelationPath event, Emitter<HomeState> emit) {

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

  FutureOr<void> _onRemoveTableNodeTapModelWithRelationPath(
      RemoveTableNodeTapModelWithRelationPath event, Emitter<HomeState> emit) {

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

}
