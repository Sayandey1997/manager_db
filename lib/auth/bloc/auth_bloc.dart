import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/auth/bloc/auth_event.dart';
import 'package:sql_manager/auth/bloc/auth_state.dart';
import 'package:sql_manager/auth/model/login_model.dart';
import 'package:sql_manager/auth/repositories/auth_repo.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepo _authRepo = AuthRepo();

  LoginBloc() : super(LoginInitialState()) {
    on<OnLoginEvent>((event, emit) async {
      emit(LoginInitialState());
      try {
        LoginModel loginModel = await _authRepo.doLogin(event.params);
        if (loginModel.status == "success") {
          emit(LoginLoadedState(loginDataModel: loginModel));
          if(event.userDetails != null){
            if(event.userDetails?['isRemember']==true){
              await HiveDBService().hiveRemSetString(HiveConstants.remEmail,event.userDetails?['email']);
              await HiveDBService().hiveRemSetString(HiveConstants.remPassword,event.userDetails?['password']);
            }else{
              await HiveDBService().hiveRemSetString(HiveConstants.remEmail,"");
              await HiveDBService().hiveRemSetString(HiveConstants.remPassword,"");
            }
          }
          if(loginModel.data!= null && loginModel.data!.user != null){
            await HiveDBService().hiveRemSetString(HiveConstants.userId,loginModel.data!.user!.id.toString());
            await HiveDBService().hiveRemSetString(HiveConstants.userName,loginModel.data!.user!.name.toString());
          }
        } else {
          emit(LoginFailureState(loginModel.msg));
        }
      } catch (e) {
        emit(LoginFailureState("error: $e"));
      }
    });
  }
}