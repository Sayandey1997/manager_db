import 'package:kuick_diagram/home/auth/model/change_password_data.dart';
import 'package:kuick_diagram/home/auth/model/forget_password_data.dart';
import 'package:kuick_diagram/home/auth/model/login_data.dart';
import 'package:kuick_diagram/home/auth/model/onboarding_data.dart';
import 'package:kuick_diagram/home/auth/model/otp_verify_data.dart';
import 'package:kuick_diagram/home/auth/model/signup_data.dart';
import 'package:kuick_diagram/home/auth/model/update_user_details_data.dart';

abstract class SignupState {}

final class SignupInitialState extends SignupState {}

final class SignupLoadedState extends SignupState {
  final SignupModel signupModel;

  SignupLoadedState({required this.signupModel});
}

final class SignupFailureState extends SignupState {
  final String? message;

  SignupFailureState(this.message);
}

abstract class OTPVerifyState {}

final class OTPVerifyInitialState extends OTPVerifyState {}

final class OTPVerifyLoadedState extends OTPVerifyState {
  final OtpVerifyModel otpVerifyData;
  OTPVerifyLoadedState({required this.otpVerifyData});
}

final class OTPVerifyFailureState extends OTPVerifyState {
  final String? message;
  OTPVerifyFailureState(this.message);
}

abstract class ChangePasswordState {}

final class ChangePasswordInitialState extends ChangePasswordState {}

final class ChangePasswordLoadedState extends ChangePasswordState {
  final ChangePasswordModel changePasswordModel;

  ChangePasswordLoadedState({required this.changePasswordModel});
}

final class ChangePasswordFailureState extends ChangePasswordState {
  final String? message;

  ChangePasswordFailureState(this.message);
}


abstract class LoginState {}

final class LoginInitialState extends LoginState {}

final class LoginLoadedState extends LoginState {
  final LoginModel loginDataModel;

  LoginLoadedState({required this.loginDataModel});
}

final class LoginFailureState extends LoginState {
  final String? message;

  LoginFailureState(this.message);
}

abstract class ForgetPasswordState {}

final class ForgetPasswordInitialState extends ForgetPasswordState {}

final class ForgetPasswordLoadedState extends ForgetPasswordState {
  final ForgetPasswordModel forgetPasswordModel;

  ForgetPasswordLoadedState({required this.forgetPasswordModel});
}

final class ForgetPasswordFailureState extends ForgetPasswordState {
  final String? message;

  ForgetPasswordFailureState(this.message);
}

/// update user data
abstract class UpdateUserDetailsState {}

final class UpdateUserDetailsInitialState extends UpdateUserDetailsState {}

final class UpdateUserDetailsLoadedState extends UpdateUserDetailsState {
  final UpdateUserDetailsDataModel updateUserDetailsData;
  UpdateUserDetailsLoadedState({required this.updateUserDetailsData});
}

final class UpdateUserDetailsFailureState extends UpdateUserDetailsState {
  final String? message;
  UpdateUserDetailsFailureState(this.message);
}




abstract class OnBoardingState {}

final class OnboardingInitialState extends OnBoardingState {}

final class OnboardingLoadedState extends OnBoardingState {
  final OnboardingDataModel onboardingModel;

  OnboardingLoadedState({required this.onboardingModel});
}

final class OnboardingFailureState extends OnBoardingState {
  final String? message;

  OnboardingFailureState(this.message);
}



