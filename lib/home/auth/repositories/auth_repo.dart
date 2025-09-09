import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/auth/model/change_password_data.dart';
import 'package:kuick_diagram/home/auth/model/forget_password_data.dart';
import 'package:kuick_diagram/home/auth/model/login_data.dart';
import 'package:kuick_diagram/home/auth/model/onboarding_data.dart';
import 'package:kuick_diagram/home/auth/model/otp_verify_data.dart';
import 'package:kuick_diagram/home/auth/model/signup_data.dart';
import 'package:kuick_diagram/home/auth/model/update_user_details_data.dart';


class AuthRepo {

  Future<SignupModel> doSignup(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.signup), headers: ApiHeaders.headers, body: jsonEncode(params));
      SignupModel dataModel = SignupModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return SignupModel.fromJson("");
    }
  }

  Future<OtpVerifyModel> verifyOTP(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.verifyOTP), headers: ApiHeaders.headers, body: jsonEncode(params));
      OtpVerifyModel dataModel = OtpVerifyModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return OtpVerifyModel.fromJson(response.body);
      }
    } catch (e) {
      debugPrint("verifyOTP getting error::: ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return OtpVerifyModel.fromMap({});
    }
  }

  Future<ChangePasswordModel> changePassword(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.updateUserDetails), headers: ApiHeaders.headers, body: jsonEncode(params));
      ChangePasswordModel dataModel = ChangePasswordModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return ChangePasswordModel.fromJson("");
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return ChangePasswordModel.fromJson("");
    }
  }

  Future<LoginModel> doLogin(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.login), headers: ApiHeaders.headers, body: jsonEncode(params));
      print("response agaian  : $response");
      LoginModel dataModel = LoginModel.fromJson(response.body);
      return dataModel;
    } catch (e) {
      print("error again $e");
      showToastMessage(ctx!, false, "Something went wrong!");
      print("object");
      return LoginModel.fromJson("");
    }
  }

  Future<ForgetPasswordModel> forgotPassword(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.forgotPassword), headers: ApiHeaders.headers, body: jsonEncode(params));
      ForgetPasswordModel dataModel = ForgetPasswordModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      debugPrint("forgotPassword error::: ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return ForgetPasswordModel.fromJson("");
    }
  }


  Future<UpdateUserDetailsDataModel> updateUserDetails(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.updateUserDetails), headers: ApiHeaders.headers, body: jsonEncode(params));
      UpdateUserDetailsDataModel dataModel = UpdateUserDetailsDataModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return UpdateUserDetailsDataModel.fromJson("");
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return UpdateUserDetailsDataModel.fromJson("");
    }
  }

  Future<OnboardingDataModel> onBoarding(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.onboarding), headers: ApiHeaders.headers, body: jsonEncode(params));
      OnboardingDataModel dataModel = OnboardingDataModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return OnboardingDataModel.fromJson("");
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return OnboardingDataModel.fromJson("");
    }
  }

}
