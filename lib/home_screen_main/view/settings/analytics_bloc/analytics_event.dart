part of 'analytics_bloc.dart';

sealed class AnalyticsEvent extends Equatable {
  const AnalyticsEvent();

  @override
  List<Object> get props => [];
}

class FetchAnalyticsData extends AnalyticsEvent {
  final int projectId;

  const FetchAnalyticsData(this.projectId);
  @override
  List<Object> get props => [projectId];
}

class ResetAnalyticsData extends AnalyticsEvent {}
