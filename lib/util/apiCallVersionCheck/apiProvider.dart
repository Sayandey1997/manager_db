import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/util/apiCallVersionCheck/app_update_data_model.dart';
import 'package:sql_manager/util/globals.dart';

final apiServiceProvider = Provider<ApiProvider>((ref) {
  return ApiProvider(ref: ref);
});

class ApiProvider {

  Ref ref;

  ApiProvider({required this.ref});

  static String baseUrl = (Globals.enviroment == "PRODUCTION") ?'fposservice.dineapi.com':'naushad.posservice.dinetestapi.com';
   static String STAGING_URL = "$baseUrl/api/";

  Future<AppVersionDataModel> getPlatformVersion( Map<String,dynamic> formData) async {
    try{
    // final thisUrl = "${STAGING_URL}product/appversion";
     final thisUrl = "https://fposservice.dineapi.com/api/product/appversion";
     Map<String,String> apiHeaders={
       'Content-type' : 'application/json',
       "Accept": "application/json",
       //'authorization' : 'Bearer ${tokenValue}',
     };
      final response = await http.post(
        Uri.parse(thisUrl),
          headers: apiHeaders,
        body:jsonEncode(formData)
      );
      Map<String,dynamic> responseString = jsonDecode(response.body);
      if (response.statusCode == 200) {
        final response = AppVersionDataModel.fromJson(responseString);
       // print("responseString%%%%%%%%%%%%::::::::::::${jsonEncode(responseString)}");
        return response;
      } else {
        print('Call api error');
        return AppVersionDataModel(status:"error",msg:"");
      }
    }catch(e){
      print('Call api error2 $e');
      return AppVersionDataModel(status:"error",msg:"");
    }
  }

}