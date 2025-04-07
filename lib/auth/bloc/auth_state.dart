import 'package:sql_manager/auth/model/login_model.dart';

abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginLoadedState extends LoginState {
  final LoginModel loginDataModel;

  LoginLoadedState({required this.loginDataModel});
}

class LoginFailureState extends LoginState {
  final String? message;

  LoginFailureState(this.message);
}