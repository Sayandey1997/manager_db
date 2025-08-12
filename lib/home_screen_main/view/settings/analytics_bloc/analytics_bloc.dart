import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/analytics_bloc/analytics_model.dart';

import 'analytics_repo.dart';

part 'analytics_event.dart';
part 'analytics_state.dart';

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  final AnalyticsRepository? repository;
  AnalyticsBloc(this.repository) : super(AnalyticsInitial()) {
    on<FetchAnalyticsData>(_fetchAnalyticsData);
  }

  Future<void> _fetchAnalyticsData(
    FetchAnalyticsData event,
    Emitter<AnalyticsState> emit,
  ) async {
    emit(AnalyticsLoadingState());

    try {
      final response = await AnalyticsRepository().fetchAnalyticsData(
        projectId: event.projectId,
      );
      if (response != null) {
        emit(AnalyticsLoadedState(response));
      }
    } catch (e) {
      emit(AnalyticsErrorState(e.toString()));
    }
  }

  Future<void> _resetAnalyticsData(ResetAnalyticsData event, Emitter<AnalyticsState> emit) async {
     emit(AnalyticsLoadedState(AnalyticsModel()));
  }
}
