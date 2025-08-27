import 'package:equatable/equatable.dart';

import '../model/email_preferences_resp_model.dart';

abstract class EmailPreferencesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class EmailPreferencesInitial extends EmailPreferencesState {}

class EmailPreferencesLoading extends EmailPreferencesState {}

class EmailPreferencesLoaded extends EmailPreferencesState {
  final List<Preferences> preferences;

  EmailPreferencesLoaded(this.preferences);

  @override
  List<Object?> get props => [preferences];
}

class EmailPreferencesUpdated extends EmailPreferencesState {}

class EmailPreferencesError extends EmailPreferencesState {
  final String message;

  EmailPreferencesError(this.message);

  @override
  List<Object?> get props => [message];
}