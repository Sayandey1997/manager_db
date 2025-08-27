import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_event.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_state.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/project_dashboard/repository/project_repo.dart';

class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {
  final ProjectRepo _projectRepo = ProjectRepo();
  ProjectBloc() : super(const ProjectState()) {
    on<ConnectionEvent>(_onConnectionEvent);
    on<GetConnectionEvent>(_onGetConnectionEvent);
    on<SaveConnectionEvent>(_onSaveConnectionEvent);
    on<DeleteConnectionEvent>(_onDeleteConnectionEvent);
    on<EditConnectionEvent>(_onEditConnectionEvent);
    on<TestingConnectionEvent>(_onTestingConnectionEvent);
  }


  Future<void> _onConnectionEvent(ConnectionEvent event, Emitter<ProjectState> emit) async {
    emit(state.copyWith(connectLoading: true,));
    await Future.delayed(Duration(seconds: 1));
    emit(state.copyWith(
      connectLoading: false,
    ));
    emit(state.copyWith(connectLoading: false));
  }

  Future<void> _onGetConnectionEvent(GetConnectionEvent event, Emitter<ProjectState> emit) async {
    emit(state.copyWith(connectLoading: true,));
    List<ConnectionData> connectionRequests = await HiveDBService().loadConnection();
    if(connectionRequests.isEmpty){
      final createdAt = getCurrentTimestamp();
      final Map<String, dynamic> inputData = {
        "connection_id": "biswajit_id",
        "connection_name": "biswajit",
        "connection_method": "Standard (TCP/IP)",
        "host": "redoq-dev-db-cluster.cluster-cs0kxsrqdtm7.ap-south-1.rds.amazonaws.com",
        "port": "3306",
        "user": "biswajit.0907epg",
        "password": "YGE#GD\$#FVodjscu",
        "database": null,
        "connectionLimit": "0",
        "ssl": null,
        "multipleStatements": true,
        "charset": "utf8mb4",
        "timezone": createdAt,
      };
      // Convert the map to a ConnectionData object
      connectionRequests.add(ConnectionData.fromJson(inputData));
      await HiveDBService().saveConnection(connectionRequests);
    }
    await Future.delayed(Duration(seconds: 1));
    emit(state.copyWith(
      connectLoading: false,
      connectionList: connectionRequests
    ));
  }

  Future<void> _onSaveConnectionEvent(SaveConnectionEvent event, Emitter<ProjectState> emit) async {
    // Save updated list
    await HiveDBService().saveConnection(event.connectionList);
    emit(state.copyWith(connectionSaveLoading: true,));
    await Future.delayed(Duration(seconds: 1));
    emit(state.copyWith(
        connectionSaveLoading: false,
        connectionList: event.connectionList
    ));
  }


  Future<void> _onDeleteConnectionEvent(DeleteConnectionEvent event, Emitter<ProjectState> emit) async {
    emit(state.copyWith(
        connectionDeleteLoading: true,
    ));
    await HiveDBService().deleteConnection(event.connectionId);
    List<ConnectionData> connectionRequests = await HiveDBService().loadConnection();

    if(connectionRequests.isEmpty){
      final createdAt = getCurrentTimestamp();
      final Map<String, dynamic> inputData = {
        "connection_id": "biswajit_id",
        "connection_name": "biswajit",
        "connection_method": "Standard (TCP/IP)",
        "host": "redoq-dev-db-cluster.cluster-cs0kxsrqdtm7.ap-south-1.rds.amazonaws.com",
        "port": "3306",
        "user": "biswajit.0907epg",
        "password": "YGE#GD\$#FVodjscu",
        "database": null,
        "connectionLimit": "0",
        "ssl": null,
        "multipleStatements": true,
        "timezone": createdAt,
      };
      // Convert the map to a ConnectionData object
      connectionRequests.add(ConnectionData.fromJson(inputData));
      await HiveDBService().saveConnection(connectionRequests);
    }
    await Future.delayed(Duration(seconds: 1));
    emit(state.copyWith(
        connectionDeleteLoading: false,
        connectLoading: false,
        connectionList: connectionRequests
    ));
  }

  Future<void> _onEditConnectionEvent(EditConnectionEvent event, Emitter<ProjectState> emit) async {
    emit(state.copyWith(connectionSaveLoading: true));

    // Load existing connections
    List<ConnectionData> connections = await HiveDBService().loadConnection();

    // Find index of the connection to edit
    int index = connections.indexWhere((c) => c.connectionId == event.connectionId);

    if (index != -1) {
      connections[index] = event.updatedParams;
      // Save to Hive
      await HiveDBService().saveConnection(connections);
    }

    await Future.delayed(const Duration(seconds: 1));

    emit(state.copyWith(
      connectionSaveLoading: false,
      connectionList: connections,
    ));
  }
  Future<void> _onTestingConnectionEvent(TestingConnectionEvent event, Emitter<ProjectState> emit) async {
    try{
      emit(state.copyWith(connectionTestLoading: true,connectionTestErrorLoading: true));
      ConnectionData connectionData = await _projectRepo.testConnections(event.connectionParams);
      if (connectionData.status == "success") {
        emit(state.copyWith(connectionTestLoading: false, connectionTestErrorLoading: false));
      }else{
        emit(state.copyWith(connectionTestLoading: false, connectionTestErrorLoading: true));
      }
    } catch (e) {
      emit(state.copyWith(connectionTestLoading: false, connectionTestErrorLoading: true));
    }

  }
  String getCurrentTimestamp() {
    final now = DateTime.now();
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    return formatter.format(now);
  }
}


