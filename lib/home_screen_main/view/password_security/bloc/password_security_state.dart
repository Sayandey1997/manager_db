import 'package:website_builder/features/select_template/home_screen_main/view/password_security/model/password_security_resp_model.dart';

abstract class PasswordSecurityState{}

class PasswordSecurityInitial extends PasswordSecurityState{}

class PasswordSecurityLoading extends PasswordSecurityState{}

class PasswordSecuritySuccess extends PasswordSecurityState{
  final UpdatePasswordModel response;
  PasswordSecuritySuccess(this.response);
}

class PasswordSecurityError extends PasswordSecurityState{
  final String error;
  PasswordSecurityError(this.error);
}