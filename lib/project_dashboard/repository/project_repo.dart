import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';

class ProjectRepo {
  Future<ConnectionData> testConnections(Map<String, dynamic> params) async {
    try {
      //print("params:::${params}");
      params={
        "inputData": params
      };
      print("params:::${params}");
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      var jsonString = jsonEncode(params);
      String base64Encoded = base64Encode(utf8.encode(jsonString));
      myMap['X-DB-Credentials'] =base64Encoded??"";
      //ApiHeaders.headers = myMap;
      print("mymap:::${myMap}");
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.testConnection), headers: myMap, body: jsonEncode(params));
      print("getDBSchemaDetails==>>> ${response.body}");

      ConnectionData dataModel = ConnectionData.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return ConnectionData.fromJson({});
    }
  }
}