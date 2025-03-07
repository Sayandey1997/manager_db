import 'dart:async';
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/dot_pan_end_model.dart';
import 'package:sql_manager/modules/home/model/node_tap_model.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState(isFetchingData: false)) {
    on<GetDatabaseEvent>(_getDatabaseData);
    on<SelectTableEvent>(_onSelect);
    on<ToggleExpansionEvent>(_onExpandedTile);
    on<HoverNodeEvent>(_onHoverTile);
    on<SelectColumnEvent>(_onRowSelect);
    on<SelectBothColumnAndTable>(_onRowTableSelect);
    on<HoverArrow>(_onArrowHover);
    on<HoverPullingArrow>(_onArrowPullHover);
    on<PathRelation>(_onPathRelation);
    on<NodeTapModelWithRelationPathEvent>(_onNodeTapModelWithRelationPath);
    on<UpdateRelationEvent>(_onUpdateTapRelation);
    on<DotPanStartNotifierEvent>(_onDotPanStartNotifier);
    on<DotPanEndNotifierEvent>(_onDotPanEndNotifier);
    on<SelectionTapArrow>(_onArrowTapSelect);
    on<SelectionPullingArrow>(_onArrowPullSelect);
    on<UpdateScalableEvent>(_onScalableUpdate);


    on<CreateNewTable>(_onCreateNewTable);
    on<UpdateTableColumn>(_onUpdateColumn);
    on<RemoveTable>(_onRemoveTable);
    on<RemoveTableColumn>(_onRemoveColumn);
    on<UpdateTable>(_onUpdateTable);
  }

  FutureOr<void> _getDatabaseData(GetDatabaseEvent event, Emitter<HomeState> emit) {
    try {
      emit(state.copyWith(isFetchingData: true));
      const String jsonData = '''
        [
                      {
                        "name": "addressen",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 1,
                        "json": [
                           {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 2,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 3,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 4,
                                "json": [],
                                "indexes":[]
                              }
                        ],
                        "indexes": [
                           {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "index",
                                "id": 18,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "index",
                                "id": 19,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "index",
                                "id": 20,
                                "json": [],
                                "indexes":[]
                              }
                        ]
                      },
                      {
                        "name": "airpots",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 5,
                        "json": [
                           {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 6,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 7,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 8,
                                "json": [],
                                "indexes":[]
                              }
                        ],
                        "indexes":[]
                      },
                      {
                        "name": "test",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 9,
                        "json": [
                           {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 10,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 11,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 12,
                                "json": [],
                                "indexes":[]
                              }
                        ],
                        "indexes":[]
                      },
                      {
                        "name": "tableTest",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 13,
                        "json": [
                           {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 14,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 15,
                                "json": [],
                                "indexes":[]
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 16,
                                "json": [],
                                "indexes":[]
                              }
                        ],
                        "indexes":[]
                      },
                      {
                        "name": "tableTest",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 17,
                        "json": [],
                        "indexes":[]
                      }
                      
                      
        ]
        ''';

      List<dynamic> parsedJson = jsonDecode(jsonData);
      List<DatabaseModel> databaseModel = parsedJson.map((item) => DatabaseModel.fromJson(item)).toList();
      emit(state.copyWith(isFetchingData: false, databaseModel: databaseModel));
    } catch (e) {
      emit(state.copyWith(isFetchingData: false, errorMessage: e.toString()));
    }
  }

  FutureOr<void> _onSelect(SelectTableEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedSchemaTableModel: event.selectedSchemaTableModel));
  }

  FutureOr<void> _onExpandedTile(ToggleExpansionEvent event, Emitter<HomeState> emit) {
    final updatedExpansionState = Map<int, bool>.from(state.expandedNodes);
    updatedExpansionState[event.nodeId] = !(updatedExpansionState[event.nodeId] ?? false);

    emit(state.copyWith(expandedNodes: updatedExpansionState));
  }
  FutureOr<void> _onHoverTile(HoverNodeEvent event, Emitter<HomeState> emit) {
    final updatedHoverState = Map<int, bool>.from(state.hoverNodes);
    updatedHoverState[event.nodeId] = event.isEntering; /*!(updatedHoverState[event.nodeId] ?? false);*/

    emit(state.copyWith(hoverNodes: updatedHoverState));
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
              relation: event.relation);

          tempList[event.relationIndex] = tempItem;

          emit(state.copyWith(dotPanEndNotifierState: tempList));
        }
      }


    }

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
}
