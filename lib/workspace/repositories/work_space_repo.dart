import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/modules/home/api_constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/workspace/model/work_space_model.dart';


class WorkSpaceRepo {
  Future<WorkSpaceModel> getWorkSpaceList(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      myMap['token'] =  await getToken();
      ApiHeaders.workSpaceHeaders = myMap;
      print("ApiHeaders.workSpaceHeaders:: ${ApiHeaders.workSpaceHeaders}");
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.workspaceLogin), headers: ApiHeaders.workSpaceHeaders);
      print("response:: ${response.body}");
      final Map<String, dynamic> getData = jsonDecode(response.body);
      WorkSpaceModel dataModel = WorkSpaceModel.fromJson(getData);
      return dataModel;

    } catch (e) {
      print("error:: ${e.toString()}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return WorkSpaceModel.fromJson({});
    }
  }
  Future<String> getToken() async {
    String token = (await HiveDBService().hiveGetString('token')) ?? '';
    return token;
  }
}
