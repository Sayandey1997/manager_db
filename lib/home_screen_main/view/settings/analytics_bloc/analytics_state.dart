part of 'analytics_bloc.dart';

sealed class AnalyticsState extends Equatable {
  const AnalyticsState();
  
  @override
  List<Object> get props => [];
}

final class AnalyticsInitial extends AnalyticsState {}

class AnalyticsLoadingState extends AnalyticsState{}

class AnalyticsLoadedState extends AnalyticsState{
  final AnalyticsModel analyticsModel;

 const AnalyticsLoadedState(this.analyticsModel);
 @override
  List<Object> get props => [analyticsModel];
}

class AnalyticsErrorState extends AnalyticsState{
  final String errorMessage;

  const AnalyticsErrorState(this.errorMessage);
  @override
  List<Object> get props => [errorMessage];
}
