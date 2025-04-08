import 'package:equatable/equatable.dart';
import 'package:sql_manager/auth/model/login_model.dart';

class LoginState extends Equatable {
  const LoginState({
    this.loginModel,
    this.workSpaceItems
  });

  final LoginModel? loginModel;
  final List<Workspace>? workSpaceItems;

  LoginState copyWith(
      {
        LoginModel? loginModel,
        List<Workspace>? workSpaceItems

      }
      ) =>
      LoginState(
        loginModel: loginModel ?? this.loginModel,
        workSpaceItems: workSpaceItems ?? this.workSpaceItems
      );

  @override
  List<Object?> get props => [
    loginModel,
    workSpaceItems
  ];
}
