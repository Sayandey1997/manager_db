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
    on<SelectColumnEvent>(_onRowSelect);
    on<SelectBothColumnAndTable>(_onRowTableSelect);
    on<HoverArrow>(_onArrowHover);
    on<HoverPullingArrow>(_onArrowPullHover);
    on<PathRelation>(_onPathRelation);
    on<NodeTapModelWithRelationPathEvent>(_onNodeTapModelWithRelationPath);
    on<UpdateRelationEvent>(_onUpdateTapRelation);
    on<DotPanEndNotifierEvent>(_onDotPanEndNotifier);
    on<SelectionTapArrow>(_onArrowTapSelect);
    on<SelectionPullingArrow>(_onArrowPullSelect);
  }

  FutureOr<void> _getDatabaseData(GetDatabaseEvent event, Emitter<HomeState> emit) {
    try {
      emit(state.copyWith(isFetchingData: true));
      final String jsonData = '''
        [
          {
            "name": "Database",
            "icon": "database_icon",
            "type": "Database",
            "id": 1,
            "json": [
              {
                "name": "Schema",
                "icon": "schema_icon",
                "type": "Schema",
                "id": 3,
                "json": [
                  {
                    "name": "tables",
                    "icon": "table_icon",
                    "type": "tables",
                    "id": 4,
                    "json": [
                      {
                        "name": "addressen",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 5,
                        "json": [
                          {
                            "name": "col",
                            "icon": "column_icon",
                            "type": "column",
                            "id": 6,
                            "json": [
                              {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 22,
                                "json": []
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 23,
                                "json": []
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 24,
                                "json": []
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 31,
                                "json": []
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 32,
                                "json": []
                              }
                              
                            ]
                          }
                        ]
                      },
                      {
                        "name": "airpots",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#B310CA",
                        "id": 7,
                        "json": [
                          {
                            "name": "col",
                            "icon": "column_icon",
                            "type": "column",
                            "id": 8,
                            "json": [
                              {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 25,
                                "json": []
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 26,
                                "json": []
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 27,
                                "json": []
                              }
                            ]
                          }
                        ]
                      },
                      {
                        "name": "cgroups",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#0080BE",
                        "id": 9,
                        "json": [
                          {
                            "name": "col",
                            "icon": "column_icon",
                            "type": "column",
                            "id": 10,
                            "json": [
                              {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 28,
                                "json": []
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 29,
                                "json": []
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 30,
                                "json": []
                              }
                            ]
                          }
                        ]
                      },
                      {
                        "name": "client",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 11,
                        "json": [
                          {
                            "name": "col",
                            "icon": "column_icon",
                            "type": "column",
                            "id": 12,
                            "json": []
                          }
                        ]
                      },
                      {
                        "name": "cmts",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#B310CA",
                        "id": 13,
                        "json": [
                          {
                            "name": "col",
                            "icon": "column_icon",
                            "type": "column",
                            "id": 14,
                            "json": []
                          }
                        ]
                      },
                      {
                        "name": "addressen",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#0080BE",
                        "id": 15,
                        "json": [
                          {
                            "name": "col",
                            "icon": "column_icon",
                            "type": "column",
                            "id": 16,
                            "json": []
                          }
                        ]
                      },
                      {
                        "name": "config",
                        "icon": "tablename_icon",
                        "type": "table_name",
                        "bg_color":"#673BB7",
                        "id": 17,
                        "json": [
                          {
                            "name": "col",
                            "icon": "column_icon",
                            "type": "column",
                            "bg_color":"",
                            "id": 18,
                            "json": [
                              {
                                "name": "Id",
                                "icon": "column_id_icon",
                                "type": "field",
                                "id": 19,
                                "json": []
                              },
                              {
                                "name": "name",
                                "icon": "",
                                "type": "field",
                                "id": 20,
                                "json": []
                              },
                              {
                                "name": "value",
                                "icon": "",
                                "type": "field",
                                "id": 21,
                                "json": []
                              }
                            ]
                          }
                        ]
                      }
                    ]
                  }
                ]
              }
            ]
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


  FutureOr<void> _onArrowTapSelect(SelectionTapArrow event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectionArrowTapModel: event.selectionArrowTapModel));
  }

  FutureOr<void> _onArrowPullSelect(SelectionPullingArrow event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectionArrowPullModel: event.selectionArrowPullModel));

  }
}
