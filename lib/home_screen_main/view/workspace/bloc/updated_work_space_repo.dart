import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:website_builder/core/common/constants/api_constants.dart';

import '../updated_workspace_model/new_workspace_model.dart';

class UpdatedWorkspaceRepo {
  Future<NewWorkSpaceModel> fetchUpdatedWorkspaceData(int projectId, int workSpaceId) async {
    Map<String, dynamic> params = {
      "inputData": {"cms_project_Id": projectId, "cms_workspace_Id": workSpaceId}
    };
    final response = await http.post(Uri.parse(Urls.darshitaBaseUrl + ApiKeys.getWorkspace), headers: ApiHeaders.headers, body: jsonEncode(params));
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      NewWorkSpaceModel newWorkSpaceData = NewWorkSpaceModel.fromJson(jsonData);
      return newWorkSpaceData;
    } else {
      throw Exception('Failed to load Data');
    }
  }

  Future<bool?> updateUpdatedWorkspaceData(
    String workSpaceAddress,
    String workspaceContactNumber,
    String workspaceEmail,
    String workspaceGstNumber,
    String workspaceId,
    String workspaceLogo,
    String workspaceName,
    String workspaceNotes,
    String workspaceType,
    String workspaceWebsite,
    String setWorkspaceDefault,
  ) async {
    Map<String, dynamic> params = {
      "inputData": {
        "cms_workspace_address": workSpaceAddress,
        "cms_workspace_contactNumber": workspaceContactNumber,
        "cms_workspace_email": workspaceEmail,
        "cms_workspace_gstNumber": workspaceGstNumber,
        "cms_workspace_id": int.tryParse(workspaceId),
        "cms_workspace_logo": workspaceLogo,
        "cms_workspace_name": workspaceName,
        "cms_workspace_notes": workspaceNotes,
        "cms_workspace_type": workspaceType,
        "cms_workspace_website": workspaceWebsite,
        "set_workspace_default": int.tryParse(setWorkspaceDefault),
      }
    };
    final response = await http.post(Uri.parse(Urls.darshitaBaseUrl + ApiKeys.editWorkspace), headers: ApiHeaders.headers, body: jsonEncode(params));
print('Status:::::::::: ${int.tryParse(setWorkspaceDefault)}');
print('Status:::::::::: ${response.body}');
    if (response.statusCode == 200) {
      return true;
    } else {
      // throw Exception('Failed to load Data');
      return false;
    }
  }
}

/*
{
  "inputData": {
    "cms_workspace_address": null,
    "cms_workspace_contactNumber": null,
    "cms_workspace_email": null,
    "cms_workspace_gstNumber": null,
    "cms_workspace_id": 138,
    "cms_workspace_logo": "https://filecdn.dinetest.com/cms/branding/163/1038/download.jpeg",
    "cms_workspace_name": "nnnfff",
    "cms_workspace_notes": null,
    "cms_workspace_type": "Agency",
    "cms_workspace_website": "google.com",
    "set_workspace_default": 1
  }
}
*/
