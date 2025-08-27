import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../model/get_user_model.dart';
import '../repo/account_update_repo.dart';

part 'account_update_event.dart';
part 'account_update_state.dart';

class AccountUpdateBloc extends Bloc<AccountUpdateEvent, AccountUpdateState> {
  AccountUpdateBloc() : super(AccountUpdateInitial()) {
    on<AccountDataGetEvent>(_onAccountDataGetEvent);
    on<AccountDataUpdateEvent>(_onAccountDataUpdateEvent);
  }

  Future<void> _onAccountDataGetEvent(AccountDataGetEvent event, Emitter<AccountUpdateState> emit) async {
    UpdateUserAccountRepo repository = UpdateUserAccountRepo();
    emit(AccountGetDataLoading());

    try {
      final response = await repository.getUserDetails();
      if (response.status == "success") {
        emit(AccountGetDataState(response));
      } else {
        emit(AccountUpdateErrorMessage("Oops an unexpected error occured"));
      }
    } catch (e) {
      emit(AccountUpdateErrorMessage("Oops an unexpected error occured"));
    }
  }

  Future<void> _onAccountDataUpdateEvent(
    AccountDataUpdateEvent event,
    Emitter<AccountUpdateState> emit,
  ) async {
    UpdateUserAccountRepo repository = UpdateUserAccountRepo();
    emit(AccountGetDataLoading());

    try {
      final response = await repository.updateUserDetails(userName: event.userName, userProfileImage: event.profileImage);
      if (response) {
        emit(AccountUploadDataSuccess());
        add(AccountDataGetEvent());
      } else {
        emit(AccountUpdateErrorMessage("Oops an unexpected error occured"));
      }
    } catch (e) {
      emit(AccountUpdateErrorMessage("Oops an unexpected error occured"));
    }
  }
}
