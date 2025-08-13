import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/api_constants.dart' show ApiHeaders, ApiKeys, Urls;


class SetupProjectRepo {
  Future<Map<String, dynamic>>? fetchPrefGoal() async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.projectSetupProjectType), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        return getData;
      } else {
        return {};
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }
  Future<Map<String, dynamic>>? fetchPlatformType() async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.projectPlatformType), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        return getData;
      } else {
        return {};
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }
  Future<Map<String, dynamic>>? fetchPrefLang() async {
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.projectSetupLang), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        return getData;
      } else {
        return {};
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }


  Future<Map<String, dynamic>?>? addSetupProjects({
    String? projectId,
    String? projectLogo,
    String? projectFavicon,
    String? projectSetupType,
    String? projectSettingId,
    String? projectType,
    List<String>? projectPlatform,
    List<String>? projectLang,
  }) async {
    dynamic param = {
      "inputData": {
        "project_setup_type": projectSetupType,
        "project_setting_id":projectSettingId,
        "project_id": projectId,
        "project_setting_type": projectType,
        "project_setting_platform": projectPlatform,
        "project_setting_perferred_language": projectLang,
        "site_image_logo_Url":projectLogo,
        "site_image_favicon_Url":projectFavicon,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.darshitaBaseUrl + ApiKeys.setupProject), headers: ApiHeaders.headers, body: jsonEncode(param));
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        // debugPrint("Add setupProject:: $getData");
        showToastMessage(ctx!, true, getData["msg"]);
        return getData;
      } else {
        return {};
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }


}
