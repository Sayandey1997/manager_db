import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:sql_manager/auth/model/change_password_data.dart';
import 'package:sql_manager/auth/model/forget_password_data.dart';
import 'package:sql_manager/auth/model/login_data.dart';
import 'package:sql_manager/auth/model/otp_verify_data.dart';
import 'package:sql_manager/auth/model/signup_data.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/main.dart';
import 'package:sql_manager/modules/home/api_constants.dart';


class AuthRepo {

  Future<SignupModel> doSignup(Map<String, dynamic> params) async {
    Map<String, String> myMap = {};
    myMap['content-type'] = 'application/json;charset=UTF-8';
    myMap['uuid'] = '';
    myMap['appname'] = 'Website Builder';
    myMap['scheme'] = 'https';
    myMap['userId'] = '';
    myMap['prj'] = '';
    myMap['token'] = '';
    myMap['config'] = staticConfig;//'';
    ApiHeaders.headers = myMap;
    try {
      Response response = await http.post(Uri.parse(Urls.achyutBaseUrl + ApiKeys.signup), headers: ApiHeaders.headers, body: jsonEncode(params));
      SignupModel dataModel = SignupModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return SignupModel.fromJson("");
    }
  }

  Future<OtpVerifyModel> verifyOTP(Map<String, dynamic> params) async {
    Map<String, String> myMap = {};
    myMap['content-type'] = 'application/json;charset=UTF-8';
    myMap['uuid'] = '';
    myMap['appname'] = 'Website Builder';
    myMap['scheme'] = 'https';
    myMap['userId'] = '';
    myMap['prj'] = '';
    myMap['token'] = '';
    myMap['config'] = staticConfig;//'';
    ApiHeaders.headers = myMap;
    try {
      Response response = await http.post(Uri.parse(Urls.achyutBaseUrl + ApiKeys.verifyOTP), headers: ApiHeaders.headers, body: jsonEncode(params));
      OtpVerifyModel dataModel = OtpVerifyModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return OtpVerifyModel.fromJson("");
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return OtpVerifyModel.fromJson("");
    }
  }

  Future<ChangePasswordModel> changePassword(Map<String, dynamic> params) async {
    Map<String, String> myMap = {};
    // Using the square brackets operator
    myMap['content-type'] = 'application/json;charset=UTF-8';
    myMap['uuid'] = '';
    myMap['appname'] = 'Website Builder';
    myMap['scheme'] = 'https';
    myMap['userId'] = '';
    myMap['prj'] = '';
    myMap['token'] = '';
    myMap['config'] = staticConfig;//'';
    ApiHeaders.headers = myMap;
    try {
      Response response = await http.post(Uri.parse(Urls.achyutBaseUrl + ApiKeys.updateUserDetails), headers: ApiHeaders.headers, body: jsonEncode(params));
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
    Map<String, String> myMap = {};
    // Using the square brackets operator
    myMap['content-type'] = 'application/json;charset=UTF-8';
    myMap['uuid'] = '';
    myMap['appname'] = 'Website Builder';
    myMap['scheme'] = 'https';
    myMap['userId'] = '';
    myMap['prj'] = '';
    myMap['token'] = '';
    myMap['config'] =staticConfig;// '';
    ApiHeaders.headers = myMap;
    try {
      Response response = await http.post(Uri.parse(Urls.achyutBaseUrl + ApiKeys.login), headers: ApiHeaders.headers, body: jsonEncode(params));
      LoginModel dataModel = LoginModel.fromJson(response.body);
      return dataModel;
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return LoginModel.fromJson("");
    }
  }

  Future<ForgetPasswordModel> forgotPassword(Map<String, dynamic> params) async {
    Map<String, String> myMap = {};
    myMap['content-type'] = 'application/json;charset=UTF-8';
    myMap['uuid'] = '';
    myMap['appname'] = 'Website Builder';
    myMap['scheme'] = 'https';
    myMap['userId'] = '';
    myMap['prj'] = '';
    myMap['token'] = '';
    myMap['config'] = staticConfig;//'';
    ApiHeaders.headers = myMap;
    try {
      Response response = await http.post(Uri.parse(Urls.achyutBaseUrl + ApiKeys.forgotPassword), headers: ApiHeaders.headers, body: jsonEncode(params));
      ForgetPasswordModel dataModel = ForgetPasswordModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return ForgetPasswordModel.fromJson("");
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return ForgetPasswordModel.fromJson("");
    }
  }


}
