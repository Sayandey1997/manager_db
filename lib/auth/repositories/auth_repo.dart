import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:sql_manager/auth/model/login_model.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/modules/home/api_constants.dart';


class AuthRepo {
  Future<LoginModel> doLogin(Map<String, dynamic> params) async {

    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.login),body: jsonEncode(params));
      print("response:: ${response.body}");
      final Map<String, dynamic> getData = jsonDecode(response.body);
      LoginModel dataModel = LoginModel.fromJson(getData);
      return dataModel;

    } catch (e) {
      print("error:: ${e.toString()}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return LoginModel.fromJson({});
    }
  }
}
