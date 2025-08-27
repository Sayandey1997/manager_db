import 'package:equatable/equatable.dart';
import '../model/email_preferences_resp_model.dart';

abstract class EmailPreferencesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchEmailPreferences extends EmailPreferencesEvent {}

class UpdateEmailPreferences extends EmailPreferencesEvent {
  final List<Preferences> preferences;

  UpdateEmailPreferences(this.preferences);

  @override
  List<Object?> get props => [preferences];
}