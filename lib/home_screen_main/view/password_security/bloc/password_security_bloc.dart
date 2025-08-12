import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/password_security/bloc/password_security_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/password_security/repositories/password_security_repo.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/password_security/bloc/password_security_state.dart';

import '../../../../../auth/ui/auth_common.dart';

class PasswordSecurityBloc extends Bloc<PasswordSecurityEvent, PasswordSecurityState> {
  final PasswordSecurityRepository repository;

  PasswordSecurityBloc({required this.repository}) : super(PasswordSecurityInitial()) {
    on<UpdatePasswordEvent>(_onUpdatePassword);
  }

  Future<void> _onUpdatePassword(
      UpdatePasswordEvent event,
      Emitter<PasswordSecurityState> emit,
      ) async {
    emit(PasswordSecurityLoading());

    try {
      Map<String, dynamic> params = {
        "inputData": {
          "current_password": event.currentPassword,
          "new_password": event.newPassword,
          "confirm_password": event.confirmPassword,
        }
      };

      final response = await repository.updatePassword(params);

      if (response.status == "success") {
        emit(PasswordSecuritySuccess(response));
        showToastMessage(globalContext, true, response.msg ?? "Password updated successfully");
      } else {
        emit(PasswordSecurityError(response.msg ?? "Failed to update password"));
        // showToastMessage(globalContext, false, response.msg ?? "Failed to update password");
      }
    } catch (e) {
      emit(PasswordSecurityError("Something went wrong: ${e.toString()}"));
      showToastMessage(globalContext, false, "Failed to update password");
    }
  }
}
