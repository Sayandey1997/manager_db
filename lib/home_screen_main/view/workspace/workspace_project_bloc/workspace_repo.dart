import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/api_constants.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/select_template/models/get_workspacetype_data_model.dart';

class WorkspaceRepo {
  Future<WorkspaceTypeDataModel?> getWorkspaceType() async {
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode({}))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.workspaceType), headers: ApiHeaders.headers);
      WorkspaceTypeDataModel dataModel = WorkspaceTypeDataModel.fromJson(response.body);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return WorkspaceTypeDataModel.fromJson('');
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return WorkspaceTypeDataModel.fromJson('');
    }
  }

  Future<GetWorkspaceResponse?> getWorkspace() async {
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode({}))}';
    try {
      Response response = await http.post(Uri.parse(Urls.darshitaBaseUrl + ApiKeys.getWorkspace), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      GetWorkspaceResponse dataModel = GetWorkspaceResponse.fromJson(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return GetWorkspaceResponse.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return GetWorkspaceResponse.fromJson({});
    }
  }

  Future<Map<String, dynamic>?>? addWorkspaces(
    String newItem,
    String newItemType,
    String newItemUrl,
    String newItemLogo,
  ) async {
    dynamic param = {
      "inputData": {
        "cms_workspace_name": newItem,
        "cms_workspace_logo": newItemLogo,
        "cms_workspace_url": newItemUrl,
        "cms_workspace_type": newItemType,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.createWorkspace), headers: ApiHeaders.headers, body: jsonEncode(param));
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

  Future<Map<String, dynamic>?>? editWorkspaces(
    String newItemId,
    String newItem,
    String newItemType,
    String newItemWebsite,
    String newItemLogo,
  ) async {
    print("logo - $newItemLogo");
    dynamic param = {
      "inputData": {
        "cms_workspace_address": null,
        "cms_workspace_contactNumber": null,
        "cms_workspace_email": null,
        "cms_workspace_gstNumber": null,
        "cms_workspace_id": newItemId,
        "cms_workspace_logo": newItemLogo,
        "cms_workspace_name": newItem,
        "cms_workspace_website": newItemWebsite,
        "cms_workspace_type": newItemType,
        "cms_workspace_notes": null,
      }
    };    
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.darshitaBaseUrl + ApiKeys.editWorkspace), headers: ApiHeaders.headers, body: jsonEncode(param));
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

  Future<Map<String, dynamic>?>? deleteWorkspaces(int workspaceId,
  ) async {
    dynamic param = {
      "inputData": {
        "workspace_id": workspaceId,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.showcaseBaseUrl + ApiKeys.deleteWorkspace), headers: ApiHeaders.headers, body: jsonEncode(param));
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        showToastMessage(ctx!, true, getData["msg"]);
        return getData;
      } else {
        return {};
      }
    } catch (e) {
      // showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }

  Future<Map<String, dynamic>?>? editWorkspaces2x({
    required int setAsDefault,
    required int workspaceId,
    required String workspaceName,
    String? workspaceType,
    required String workspaceLogo,
    String? workspaceAddress,
    String? workspaceContactNumber,
    String? workspaceEmail,
    String? workspaceGstNumber,
    String? workspaceWebsite,
    String? workspaceNotes,

  })async{
    dynamic param = {
      "inputData": {
        "set_workspace_default": setAsDefault,
        "cms_workspace_id": workspaceId,
        "cms_workspace_name": workspaceName,
        "cms_workspace_type": workspaceType,
        "cms_workspace_logo": workspaceLogo,
        "cms_workspace_address":workspaceAddress,
        "cms_workspace_contactNumber": workspaceContactNumber,
        "cms_workspace_email": workspaceEmail,
        "cms_workspace_gstNumber": workspaceGstNumber,
        "cms_workspace_website": workspaceWebsite,
        "cms_workspace_notes": workspaceNotes,
      }
    };

    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';

    try {
      Response response = await http.post(
        Uri.parse(Urls.darshitaBaseUrl + ApiKeys.editWorkspaces),
        headers: ApiHeaders.headers,
        body: jsonEncode(param),
      );
      print('********${ApiHeaders.headers}');
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        showToastMessage(ctx!, true, getData["msg"]);
        return getData;
      } else {
        // showToastMessage(ctx!, false, getData["msg"]);
        return {};
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }
}
