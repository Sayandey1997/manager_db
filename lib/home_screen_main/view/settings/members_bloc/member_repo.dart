import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:website_builder/core/common/constants/api_constants.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_repo_model.dart';

import '../../../../../../core/common/common_functions.dart';
import '../../../../../auth/ui/auth_common.dart';

class MembersRepository {
  Future<MembersResponse> fetchMembers({
    required int workspaceId,
    required int projectId,
  }) async {
    var url = Urls.darshitaBaseUrl + ApiKeys.membersApi;

    final body = jsonEncode({
      'inputData': {
        'cms_workspace_Id': workspaceId,
        'cms_project_Id': projectId,
      }
    });

    final response = await http.post(
      Uri.parse(url),
      headers: ApiHeaders.headers,
      body: body,
    );

    if (response.statusCode == 200) {
      return MembersResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load project members');
    }
  }

  Future<bool> removeMember({required int cmsWorkspaceId, required int cmsProjectId, required int accessUserLoginId}) async {
    var url = Urls.showcaseBaseUrl + ApiKeys.removeMember;
    Map<String, dynamic> params = {
      "inputData": {"cms_workspace_Id": cmsWorkspaceId, "cms_project_Id": cmsProjectId, "access_user_login_Id": accessUserLoginId}
    };
    final response = await http.post(Uri.parse(url), headers: ApiHeaders.headers, body: jsonEncode(params));
    final jsonData = json.decode(response.body);
    final model = RemoveMembersModel.fromJson(jsonData);

    if (model.status == "success") {
      showToastMessage(globalContext, true, model.msg);
    } else {
      showToastMessage(globalContext, false, model.msg);
    }

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
    /* if(response.statusCode!=200||jsonData['status']!='success'){
      throw Exception(jsonData['msg']??'Failed to remove member');
    } */
  }
}

class RemoveMembersModel {
  final String status;
  final String msg;

  RemoveMembersModel({
    required this.status,
    required this.msg,
  });

  factory RemoveMembersModel.fromJson(Map<String, dynamic> json) {
    return RemoveMembersModel(
      status: json['status'] as String,
      msg: json['msg'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
    };
  }
}
