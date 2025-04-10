import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/auth/bloc/auth_event.dart';
import 'package:sql_manager/auth/bloc/auth_state.dart';
import 'package:sql_manager/auth/model/change_password_data.dart';
import 'package:sql_manager/auth/model/forget_password_data.dart';
import 'package:sql_manager/auth/model/login_data.dart';
import 'package:sql_manager/auth/model/otp_verify_data.dart';
import 'package:sql_manager/auth/model/signup_data.dart';
import 'package:sql_manager/auth/repositories/auth_repo.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';



class SignupBloc extends Bloc<SignupEvent,SignupState> {
  final AuthRepo _authRepo = AuthRepo();

  SignupBloc() : super(SignupInitialState()) {
    on<OnSignupEvent>((event, emit) async {
      emit(SignupInitialState());

      try {
        // print("object===>${event.params}");
        SignupModel data = await _authRepo.doSignup(event.params);
        if (data.status == "success") {
          emit(SignupLoadedState(signupModel: data));
        } else {
          emit(SignupFailureState(data.msg));
        }
      } catch (e) {
        emit(SignupFailureState("error: $e"));
      }
    });
  }
}

class OTPVerifyBloc extends Bloc<VerifyOTPEvent, OTPVerifyState> {
  final AuthRepo _authRepo = AuthRepo();

  OTPVerifyBloc() : super(OTPVerifyInitialState()) {
    on<OnVerifyOTPRequestEvent>((event, emit) async {
      emit(OTPVerifyInitialState());
      try {
        OtpVerifyModel otpVerifyData = await _authRepo.verifyOTP(event.params);
        if (otpVerifyData.status == "success") {
          emit(OTPVerifyLoadedState(otpVerifyData: otpVerifyData));
        } else {
          emit(OTPVerifyFailureState(otpVerifyData.msg));
        }
      } catch (e) {
        emit(OTPVerifyFailureState("error: $e"));
      }
    });
  }
}

class ChangePasswordBloc extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  final AuthRepo _authRepo = AuthRepo();

  ChangePasswordBloc() : super(ChangePasswordInitialState()) {
    on<OnChangePasswordEvent>((event, emit) async {
      emit(ChangePasswordInitialState());
      try {
        ChangePasswordModel changePasswordModel = await _authRepo.changePassword(event.params);
        if (changePasswordModel.status == "success") {
          emit(ChangePasswordLoadedState(changePasswordModel: changePasswordModel));
        } else {
          emit(ChangePasswordFailureState(changePasswordModel.msg));
        }
      } catch (e) {
        emit(ChangePasswordFailureState("error: $e"));
      }
    });
  }
}

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepo _authRepo = AuthRepo();

  LoginBloc() : super(LoginInitialState()) {
    on<OnLoginEvent>((event, emit) async {
      emit(LoginInitialState());
      try {
        LoginModel loginModel = await _authRepo.doLogin(event.params);
        if (loginModel.status == "success") {
          if(event.userDetails != null){
            if(event.userDetails?['isRemember']==true){
              await HiveDBService().hiveRemSetString(HiveConstants.remEmail,event.userDetails?['email']);
              await HiveDBService().hiveRemSetString(HiveConstants.remPassword,event.userDetails?['password']);
            }else{
              await HiveDBService().hiveRemSetString(HiveConstants.remEmail,"");
              await HiveDBService().hiveRemSetString(HiveConstants.remPassword,"");
            }
          }
          emit(LoginLoadedState(loginDataModel: loginModel));

        } else {
          emit(LoginFailureState(loginModel.msg));
        }
      } catch (e) {
        emit(LoginFailureState("error: $e"));
      }
    });
  }
}
class ForgetPasswordBloc extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  final AuthRepo _authRepo = AuthRepo();

  ForgetPasswordBloc() : super(ForgetPasswordInitialState()) {
    on<OnForgetPasswordEvent>((event, emit) async {
      emit(ForgetPasswordInitialState());

      try {
        ForgetPasswordModel forgetPasswordModel = await _authRepo.forgotPassword(event.params);
        if (forgetPasswordModel.status == "success") {
          emit(ForgetPasswordLoadedState(forgetPasswordModel: forgetPasswordModel));
        } else {
          emit(ForgetPasswordFailureState(forgetPasswordModel.msg));
        }
      } catch (e) {
        emit(ForgetPasswordFailureState("error: $e"));
      }
    });
  }
}

