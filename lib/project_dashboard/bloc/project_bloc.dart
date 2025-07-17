import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/project_dashboard/bloc/project_event.dart';
import 'package:quick_diagram/project_dashboard/bloc/project_state.dart';

class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {

  ProjectBloc() : super(const ProjectState()) {
    on<ConnectionEvent>(_onConnectionEvent);
  }


  Future<void> _onConnectionEvent(ConnectionEvent event, Emitter<ProjectState> emit) async {
    emit(state.copyWith(connectLoading: true,));
    await Future.delayed(Duration(seconds: 1)); // for example purposes
    emit(state.copyWith(
      connectLoading: false,
    ));
    emit(state.copyWith(connectLoading: false));
  }
}


