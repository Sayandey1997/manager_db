import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/auth/bloc/auth_event.dart';
import 'package:kuick_diagram/auth/bloc/auth_state.dart';
import 'package:kuick_diagram/auth/login.dart';
import 'package:kuick_diagram/auth/model/change_password_data.dart';
import 'package:kuick_diagram/auth/model/forget_password_data.dart';
import 'package:kuick_diagram/auth/model/login_data.dart';
import 'package:kuick_diagram/auth/model/onboarding_data.dart';
import 'package:kuick_diagram/auth/model/otp_verify_data.dart';
import 'package:kuick_diagram/auth/model/signup_data.dart';
import 'package:kuick_diagram/auth/repositories/auth_repo.dart';
import 'package:kuick_diagram/auth/ui/auth_common.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';


class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepo _authRepo = AuthRepo();
  LoginBloc() : super(LoginInitialState()) {
    on<OnLoginEvent>((event, emit) async {
      emit(LoginInitialState());
      try {
        EasyLoading.show();
        LoginModel loginModel = await _authRepo.doLogin(event.params);
        if (loginModel.status == "success") {
          EasyLoading.dismiss();
          if(event.userDetails != null){
            if(event.userDetails?['isRemember']==true){
              await HiveDBService().hiveRemSetString(HiveConstants.remEmail,event.userDetails?['email']);
              await HiveDBService().hiveRemSetString(HiveConstants.remPassword,event.userDetails?['password']);
            }else{
              await HiveDBService().hiveRemSetString(HiveConstants.remEmail,"");
              await HiveDBService().hiveRemSetString(HiveConstants.remPassword,"");
            }
          }
          LoginModel data=loginModel;
          await setHeaderData(token:data.data?.token ,newToken:data.data?.newToken ,userId:data.data?.userDetails?.userId.toString(),
          username: data.data?.userDetails?.userName.toString());
          getOnBoarding(data.data?.userDetails?.userId.toString(), globalContext);
          showToastMessage(globalContext, true, data.msg);
          emit(LoginLoadedState(loginDataModel: loginModel));
        } else {
          EasyLoading.dismiss();
          showToastMessage(globalContext, false, loginModel.msg);
          if(loginModel.redirectId==-1){
            signupEmailId.value = loginModel.data?.userDetails?.userEmail??"";
            CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath,extra: false);
          }
          emit(LoginFailureState(loginModel.msg));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(LoginFailureState("error: $e"));
      }
    });
  }
}
class SignupBloc extends Bloc<SignupEvent,SignupState> {
  final AuthRepo _authRepo = AuthRepo();
  SignupBloc() : super(SignupInitialState()) {
    on<OnSignupEvent>((event, emit) async {
      emit(SignupInitialState());
      try {
        EasyLoading.show();
        SignupModel data = await _authRepo.doSignup(event.params);
        if (data.status == "success") {
          EasyLoading.dismiss();
          showToastMessage(globalContext, true, data.msg);
         await setHeaderData(token:data.data?.token ,newToken:data.data?.newToken ,userId:data.data?.userDetails?.userId.toString());
          getOnBoarding(data.data?.userDetails?.userId.toString(), globalContext);
          emit(SignupLoadedState(signupModel: data));
        } else {
          EasyLoading.dismiss();
          if(data.redirectId==-1){
            signupEmailId.value = data.data?.userDetails?.userEmail??"";
            CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
          }
          emit(SignupFailureState(data.msg));
        }
      } catch (e) {
        EasyLoading.dismiss();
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
        EasyLoading.show();
        OtpVerifyModel otpVerifyData = await _authRepo.verifyOTP(event.params);
        if (otpVerifyData.status == "success") {
          EasyLoading.dismiss();
          await setHeaderData(token:otpVerifyData.data?.token ,newToken:otpVerifyData.data?.newToken ,userId:otpVerifyData.data?.userDetails?.userId.toString());
          if(event.isSignup==true){
            getOnBoarding(otpVerifyData.data?.userDetails?.userId.toString(), globalContext);
          }else{
            CustomNavigationHelper.router.go(CustomNavigationHelper.changePasswordPath, extra:event.isSignup);
          }
          emit(OTPVerifyLoadedState(otpVerifyData: otpVerifyData));
        } else {
          EasyLoading.dismiss();
          showToastMessage(globalContext, false, otpVerifyData.msg);
          emit(OTPVerifyFailureState(otpVerifyData.msg));
        }
      } catch (e) {
        EasyLoading.dismiss();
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
        EasyLoading.show();
        ChangePasswordModel changePasswordModel = await _authRepo.changePassword(event.params);
        if (changePasswordModel.status == "success") {
          EasyLoading.dismiss();
          showToastMessage(globalContext, true, changePasswordModel.msg);
          await setHeaderData(token:changePasswordModel.data?.token ,newToken:changePasswordModel.data?.newToken ,userId:changePasswordModel.data?.userDetails?.userId.toString());
          if(event.isSignup==true){
            getOnBoarding(changePasswordModel.data?.userDetails?.userId.toString(), globalContext);
          }
          else{
            CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
          }
          emit(ChangePasswordLoadedState(changePasswordModel: changePasswordModel));
        } else {
          showToastMessage(globalContext, false, changePasswordModel.msg);
          EasyLoading.dismiss();
          emit(ChangePasswordFailureState(changePasswordModel.msg));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(ChangePasswordFailureState("error: $e"));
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
        EasyLoading.show();
        ForgetPasswordModel forgetPasswordModel = await _authRepo.forgotPassword(event.params);
        if (forgetPasswordModel.status == "success") {
          EasyLoading.dismiss();
         // getOnBoarding(forgetPasswordModel.data?.userDetails?.userId.toString(), globalContext);
          await setHeaderData(token:forgetPasswordModel.data?.token ,newToken:forgetPasswordModel.data?.newToken ,userId:forgetPasswordModel.data?.userDetails?.userId.toString());
          showToastMessage(globalContext, true, forgetPasswordModel.msg);
         await HiveDBService().hiveRemSetString(HiveConstants.tempEmail, forgetPasswordModel.data?.userDetails?.userEmail??"");
          CustomNavigationHelper.router.go(CustomNavigationHelper.otpPath, extra: false);
          emit(ForgetPasswordLoadedState(forgetPasswordModel: forgetPasswordModel));
        } else {
          EasyLoading.dismiss();
          showToastMessage(globalContext, false, forgetPasswordModel.msg);
          emit(ForgetPasswordFailureState(forgetPasswordModel.msg));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(ForgetPasswordFailureState("error: $e"));
      }
    });
  }
}
class OnBoardingBloc extends Bloc<OnboardingEvent, OnBoardingState> {
  final AuthRepo _authRepo = AuthRepo();

  OnBoardingBloc() : super(OnboardingInitialState()) {
    on<GetOnboardingEvent>((event, emit) async {
      emit(OnboardingInitialState());
      try {
        OnboardingDataModel onboardingModel = await _authRepo.onBoarding(event.params);
        if (onboardingModel.status == "success") {
          switch (onboardingModel.redirectId) {
            case 1:
              CustomNavigationHelper.router.go(CustomNavigationHelper.otpPath,extra:true);
              break;
            case 2:
              CustomNavigationHelper.router.go(CustomNavigationHelper.changePasswordPath,extra: true);
              break;
            case 3||5||6||8:
              await HiveDBService().hiveSetString("isLogin","true");
              CustomNavigationHelper.router.go(CustomNavigationHelper.diagramDashboardPath);
              break;
              default:
                CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
          }
          emit(OnboardingLoadedState(onboardingModel: onboardingModel));
        } else {
          emit(OnboardingFailureState(onboardingModel.msg));
        }
      } catch (e) {
        emit(OnboardingFailureState("error: $e"));
      }
    });
  }
}
