import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_event.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_state.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';

class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {

  ProjectBloc() : super(const ProjectState()) {
    on<ConnectionEvent>(_onConnectionEvent);
    on<GetConnectionEvent>(_onGetConnectionEvent);
  }


  Future<void> _onConnectionEvent(ConnectionEvent event, Emitter<ProjectState> emit) async {
    emit(state.copyWith(connectLoading: true,));
    await Future.delayed(Duration(seconds: 1)); // for example purposes
    emit(state.copyWith(
      connectLoading: false,
    ));
    emit(state.copyWith(connectLoading: false));
  }

  Future<void> _onGetConnectionEvent(GetConnectionEvent event, Emitter<ProjectState> emit) async {
    List<ConnectionData> connectionList = [
      ConnectionData(
        host: "localhost",
        port: 3306,
        user: "root",
        password: "123456",
        database: "flutter_db",
        connectionLimit: 10,
        ssl: null,
        multipleStatements: true,
        charset: "utf8mb4",
        timezone: "+05:30",
      ),
      ConnectionData(
        host: "192.168.1.100",
        port: 3307,
        user: "admin",
        password: "admin123",
        database: "test_db",
        connectionLimit: 5,
        ssl: null,
        multipleStatements: false,
        charset: "latin1",
        timezone: "+05:30",
      ),
    ];
    emit(state.copyWith(connectLoading: true,));
    await Future.delayed(Duration(seconds: 1)); // for example purposes
    emit(state.copyWith(
      connectLoading: false,
      connectionList: connectionList
    ));
  }
}


