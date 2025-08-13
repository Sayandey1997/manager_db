import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/model/password_security_resp_model.dart';


class PasswordSecurityRepository {
  PasswordSecurityRepository._();

  static final PasswordSecurityRepository instance = PasswordSecurityRepository._();

  Future<UpdatePasswordModel> updatePassword(Map<String, dynamic> params) async {
    try {
      Response response = await http.post(
        Uri.parse(Urls.showcaseBaseUrl + ApiKeys.updatePassword),
        headers: ApiHeaders.headers,
        body: jsonEncode(params),
      );

      final responseData = json.decode(response.body);
      UpdatePasswordModel dataModel = UpdatePasswordModel.fromJson(responseData);

      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return UpdatePasswordModel.fromJson(responseData);
      }
    } catch (e) {
      debugPrint("updatePassword error: ${e}");
      throw Exception("Failed to update password: ${e}");
    }
  }
}
