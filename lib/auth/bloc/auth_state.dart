

import 'package:quick_diagram/auth/model/change_password_data.dart';
import 'package:quick_diagram/auth/model/forget_password_data.dart';
import 'package:quick_diagram/auth/model/login_data.dart';
import 'package:quick_diagram/auth/model/onboarding_data.dart';
import 'package:quick_diagram/auth/model/otp_verify_data.dart';
import 'package:quick_diagram/auth/model/signup_data.dart';

abstract class SignupState {}

class SignupInitialState extends SignupState {}

class SignupLoadedState extends SignupState {
  final SignupModel signupModel;

  SignupLoadedState({required this.signupModel});
}

class SignupFailureState extends SignupState {
  final String? message;

  SignupFailureState(this.message);
}

abstract class OTPVerifyState {}

class OTPVerifyInitialState extends OTPVerifyState {}

class OTPVerifyLoadedState extends OTPVerifyState {
  final OtpVerifyModel otpVerifyData;
  OTPVerifyLoadedState({required this.otpVerifyData});
}

class OTPVerifyFailureState extends OTPVerifyState {
  final String? message;
  OTPVerifyFailureState(this.message);
}

abstract class ChangePasswordState {}

class ChangePasswordInitialState extends ChangePasswordState {}

class ChangePasswordLoadedState extends ChangePasswordState {
  final ChangePasswordModel changePasswordModel;

  ChangePasswordLoadedState({required this.changePasswordModel});
}

class ChangePasswordFailureState extends ChangePasswordState {
  final String? message;

  ChangePasswordFailureState(this.message);
}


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

abstract class ForgetPasswordState {}

class ForgetPasswordInitialState extends ForgetPasswordState {}

class ForgetPasswordLoadedState extends ForgetPasswordState {
  final ForgetPasswordModel forgetPasswordModel;

  ForgetPasswordLoadedState({required this.forgetPasswordModel});
}

class ForgetPasswordFailureState extends ForgetPasswordState {
  final String? message;

  ForgetPasswordFailureState(this.message);
}


abstract class OnBoardingState {}

class OnboardingInitialState extends OnBoardingState {}

class OnboardingLoadedState extends OnBoardingState {
  final OnboardingDataModel onboardingModel;

  OnboardingLoadedState({required this.onboardingModel});
}

class OnboardingFailureState extends OnBoardingState {
  final String? message;

  OnboardingFailureState(this.message);
}



