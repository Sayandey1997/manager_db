import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/password_security/model/password_security_resp_model.dart';
import '../../../../../../core/common/constants/api_constants.dart';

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
