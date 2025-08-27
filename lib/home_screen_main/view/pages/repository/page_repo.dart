import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/get_pages_data.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/page_cache_data.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/page_settings_data.dart';


class PageRepo {
  Future<GetPageDataModel> getPages(String pageId,{String? projectId,String? pageType}) async {
    dynamic param = {
      "inputData": {"pagePId": pageId, "project_id":checkEmpty(projectId)? ApiConstants.projectId:projectId,"device":pageType}
    };
    if( checkEmpty(projectId)){
      ApiHeaders.headers['prj'] = ApiConstants.projectId;
    }else{
      ApiHeaders.headers['prj'] = projectId!;
    }
    // if (ApiHeaders.headers['prj'] == "") {
    //
    //   ApiHeaders.headers['prj'] = checkEmpty(projectId)? ApiConstants.projectId:projectId;
    // }
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
   // print('all data - ${Uri.parse(Urls.baseUrl_ + ApiKeys.pages)} ||\n ${ApiHeaders.headers} ||\n ${jsonEncode(param)}');
    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.pages),
        headers: ApiHeaders.headers,
        body: jsonEncode(param),
      );
     // print(" response.body ${response.body}");
      final Map<String, dynamic> getData = jsonDecode(response.body);
      GetPageDataModel dataModel = GetPageDataModel.fromJson(getData);

      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return GetPageDataModel.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return GetPageDataModel.fromJson({});
    }
  }

  Future<Map<String, dynamic>> addPage(String pageName, String pageSlug, String pageType, String pagePId, String type) async {
    dynamic param = {};
    if (type == "Page") {
      param = {
        "inputData": {
          "pagename": pageName,
          "pageType": pageType,
          // "pagePId": pagePId,
          "pageslug": pageSlug,
          "project_id": ApiConstants.projectId,
        }
      };
    } else {
      param = {
        "inputData": {
          "pagename": pageName,
          "pageType": pageType,
          // "pagePId": pagePId,
          "project_id": ApiConstants.projectId,
        }
      };
    }
    if (ApiHeaders.headers['prj'] == "") {
      ApiHeaders.headers['prj'] = ApiConstants.projectId;
    }
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';

    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.addPage), headers: ApiHeaders.headers, body: jsonEncode(param));

      final Map<String, dynamic> getData = jsonDecode(response.body);

      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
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

  /// dublicate page
  Future<Map<String, dynamic>> dublicatetPage(String pageName, String pageSlug,  String pagePId,) async {
    dynamic param = {
        "inputData": {
          "page_name": pageName,
          "source_page_id": pagePId,
          "pageslug": pageSlug,
          "project_id": ApiConstants.projectId,
        }
      };
    if (ApiHeaders.headers['prj'] == "") {
      ApiHeaders.headers['prj'] = ApiConstants.projectId;
    }
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    // print('all data - ${Uri.parse(Urls.baseUrl_ + ApiKeys.editPage)} ||\n ${ApiHeaders.headers} ||\n ${jsonEncode(param)}');
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.duplicatePage), headers: ApiHeaders.headers, body: jsonEncode(param));
      // print("editPage(response.body) - ${jsonDecode(response.body)}");

      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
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

  Future<Map<String, dynamic>> addSaveSection({dynamic param}) async {
    if (ApiHeaders.headers['prj'] == "") {
      ApiHeaders.headers['prj'] = ApiConstants.projectId;
    }
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';

    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.addPage), headers: ApiHeaders.headers, body: jsonEncode(param));

      final Map<String, dynamic> getData = jsonDecode(response.body);

      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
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


  Future<Map<String, dynamic>> editPage(String pageName, String pageSlug, String pageType, String pagePId, String type) async {
    dynamic param = {};
    if (type == "Page") {
      param = {
        "inputData": {
          "pagename": pageName,
          "pageType": pageType,
          "page_id": pagePId,
          "pageslug": pageSlug,
          "project_id": ApiConstants.projectId,
        }
      };
    } else {
      param = {
        "inputData": {
          "pagename": pageName,
          "pageType": pageType,
          "page_id": pagePId,
          "project_id": ApiConstants.projectId,
        }
      };
    }
    if (ApiHeaders.headers['prj'] == "") {
      ApiHeaders.headers['prj'] = ApiConstants.projectId;
    }
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    // print('all data - ${Uri.parse(Urls.baseUrl_ + ApiKeys.editPage)} ||\n ${ApiHeaders.headers} ||\n ${jsonEncode(param)}');
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.editPage), headers: ApiHeaders.headers, body: jsonEncode(param));
      // print("editPage(response.body) - ${jsonDecode(response.body)}");

      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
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

  Future<Map<String, dynamic>> deletePage(String id) async {
    dynamic param = {
      "inputData": {
        "page_id": id,
        "project_id": ApiConstants.projectId,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
   // print('all data - ${Uri.parse(Urls.baseUrl_ + ApiKeys.deletePage)} ||\n ${ApiHeaders.headers} ||\n ${jsonEncode(param)}');
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.deletePage), body: jsonEncode(param), headers: ApiHeaders.headers);
     // print("deletePage(response.body) - ${jsonDecode(response.body)}");
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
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

  Future<PageSettingsData> getPageSettings(int pageId,int projectId) async {
    dynamic param = {
      "inputData": {
        "page_id": pageId,
        "project_id": projectId
      }
    };
    if (ApiHeaders.headers['prj'] == "") {
      ApiHeaders.headers['prj'] = ApiConstants.projectId;
    }
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
   // print('all data - ${Uri.parse(Urls.baseUrl_ + ApiKeys.pageSettings)} ||\n ${ApiHeaders.headers} ||\n ${jsonEncode(param)}');
    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.pageSettings),
        headers: ApiHeaders.headers,
        body: jsonEncode(param),
      );
    //  print("response.body ${response.body}");
      final Map<String, dynamic> getData = jsonDecode(response.body);
      PageSettingsData dataModel = PageSettingsData.fromJson(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toString().toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return PageSettingsData.fromJson({});
      }
    } catch (e) {
      print("error $e");
      showToastMessage(ctx!, false, "Something went wrong!");
      return PageSettingsData.fromJson({});
    }
  }

  Future<Map<String, dynamic>> addPageSettings(int cmsPageId, int cmsSettingId, String cmsSettingKey,
      String cmsSettingValue,int projectId) async {
    dynamic param = {
      "inputData": {
        "cms_page_Id": cmsPageId,
        "cms_setting_Id": cmsSettingId,
        "cms_setting_Key": cmsSettingKey,
        "cms_setting_Value": cmsSettingValue,
        "project_id": projectId
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
  //  print('all data - ${Uri.parse(Urls.baseUrl_ + ApiKeys.editPageSettings)} ||\n ${ApiHeaders.headers} ||\n ${jsonEncode(param)}');
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.editPageSettings), headers: ApiHeaders.headers,body: jsonEncode(param));
    //  print("addPageSettings(response.body) - ${jsonDecode(response.body)}");
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        showToastMessage(ctx!, true, getData["msg"]);
        return getData;
      } else {
        return {};
      }
    } catch (e) {
      print("error $e");
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }

  Future<PageSettingsCacheData> createPageSettingsCache(int projectId) async {
    // if (ApiHeaders.headers['prj'] == "") {
    //   ApiHeaders.headers['prj'] = ApiConstants.productId;
    // }
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode({}))}';
    dynamic param = {
      "inputData": {
        "project_id": projectId
      }
    };
  //  print('all data - ${Uri.parse(Urls.baseUrl_ + ApiKeys.editPageSettings)} ||\n ${ApiHeaders.headers} ||\n ${jsonEncode(param)}');

    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.createPageCache),
        headers: ApiHeaders.headers,
        body: jsonEncode(param)
      );

    //  print("response.body ${response.body}");
      final Map<String, dynamic> getData = jsonDecode(response.body);
      PageSettingsCacheData dataModel = PageSettingsCacheData.fromJson(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toString().toLowerCase(), dataModel.msg!) == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return PageSettingsCacheData.fromJson({});
      }
    } catch (e) {
      print("error $e");
      showToastMessage(ctx!, false, "Something went wrong!");
      return PageSettingsCacheData.fromJson({});
    }
  }
}
