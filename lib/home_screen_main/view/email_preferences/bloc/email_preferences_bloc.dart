import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/email_preferences/repositories/email_preferences_repo.dart';
import '../../../../../../core/common/common_functions.dart';
import '../../../../../auth/ui/auth_common.dart';
import 'email_preferences_event.dart';
import 'email_preferences_state.dart';

class EmailPreferencesBloc extends Bloc<EmailPreferencesEvent, EmailPreferencesState> {
  final EmailPreferencesRepository repository;

  EmailPreferencesBloc({required this.repository}) : super(EmailPreferencesInitial()) {
    on<FetchEmailPreferences>(_onFetchEmailPreferences);
    on<UpdateEmailPreferences>(_onUpdateEmailPreferences);
  }

  void _onFetchEmailPreferences(FetchEmailPreferences event, Emitter<EmailPreferencesState> emit) async {
    emit(EmailPreferencesLoading());
    try {
      final preferences = await repository.fetchEmailPreferences();
      emit(EmailPreferencesLoaded(preferences));
    } catch (e) {
      emit(EmailPreferencesError(e.toString()));
    }
  }

  void _onUpdateEmailPreferences(UpdateEmailPreferences event, Emitter<EmailPreferencesState> emit) async {
    emit(EmailPreferencesLoading());
    try {
      await repository.updateEmailPreferences(event.preferences);
      emit(EmailPreferencesUpdated());
      if (state is EmailPreferencesUpdated) {
        showToastMessage(globalContext, true, "Email preferences updated successfully");
      }
      add(FetchEmailPreferences());
    } catch (e) {
      emit(EmailPreferencesError(e.toString()));
      if (state is EmailPreferencesError) {
        showToastMessage(globalContext, true, "Failed to update Email preferences: ${e.toString()}");
      }
    }
  }
}