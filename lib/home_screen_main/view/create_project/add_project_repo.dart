import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/api_constants.dart';
import 'package:website_builder/data/model/general_setup_model.dart';
import 'package:website_builder/features/select_template/models/get_delete_response.dart';
import 'package:website_builder/features/select_template/models/get_edit_response.dart';
import 'package:website_builder/features/select_template/models/get_project_response.dart';
import 'package:website_builder/features/select_template/models/invite_user_data_model.dart';
import 'package:website_builder/features/select_template/models/search_invite_member.dart';


class ProjectRepo {

  Future <GeneralSetupData?> fetchGeneralSetupData(int projectId)async{
    Map<String,dynamic>params={
      "inputData": {
        "cms_project_Id": projectId
      }
    };
   print("params: ${jsonEncode(params)}");
    final response =await http.post(Uri.parse(Urls.darshitaBaseUrl + ApiKeys.generalSetupGetDetails),
        headers: ApiHeaders.headers,
        body: jsonEncode(params));

    if(response.statusCode==200){

      final jsonData=json.decode(response.body);
      GeneralSetupModel generalSetupData=GeneralSetupModel.fromJson(jsonData);
      return generalSetupData.data;
    }else{
      throw Exception('Failed to load Data');
    }

  }

  Future<GetProjectResponse?> getWorkspaceProjects(int workspaceId) async {
    if(workspaceId==0){
      return null;
    }
    dynamic param = {
      "inputData": {
        "workspace_Id": workspaceId,
      }
    };
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.project), headers: ApiHeaders.headers, body: jsonEncode(param));
      GetProjectResponse dataModel = GetProjectResponse.fromMap(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', (dataModel.status??"").toLowerCase(), dataModel.msg??"")=="success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return null;
    }
  }

  Future<Map<String, dynamic>?>? addProjects(String projectName, int workspaceId, String? projectDec, int? projectId) async {
    dynamic param = {
      "inputData": {
        "project_name": projectName,
        "workspace_id": workspaceId,
        "project_decription": projectDec,
        "project_id": projectId??0,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.createWorkspcaceProject), headers: ApiHeaders.headers, body: jsonEncode(param));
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

  Future<GetEditResponse?> editProjects(int projectId, String updatedItem) async {
    dynamic param = {
      "inputData": {
        "project_id": projectId,
        "projectname": updatedItem,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.editProject), headers: ApiHeaders.headers, body: jsonEncode(param));
      final Map<String, dynamic> getData = jsonDecode(response.body);
      GetEditResponse dataModel = GetEditResponse.fromJson(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        showToastMessage(ctx!, true, dataModel.msg!);
        return dataModel;
      } else {
        return GetEditResponse.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return GetEditResponse.fromJson({});
    }
  }

  Future<GetDeleteResponse?> deleteProjects(int projectId, String type) async {
    dynamic param = {
      "inputData": {"project_id": projectId, "type": type}
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.deleteProject), body: jsonEncode(param), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      // print("Delete data:: $getData");
      GetDeleteResponse dataModel = GetDeleteResponse.fromJson(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        showToastMessage(ctx!, true, dataModel.msg!);
        return dataModel;
      } else {
        return GetDeleteResponse.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return GetDeleteResponse.fromJson({});
    }
  }

  Future<GetDeleteResponse?> deleteTrashProjects(int projectId, String type) async {
    dynamic param = {
      "inputData": {"project_id": projectId, "type": type}
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.deleteProject), body: jsonEncode(param), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      // print("Delete data:: $getData");
      GetDeleteResponse dataModel = GetDeleteResponse.fromJson(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        showToastMessage(ctx!, true, dataModel.msg!);
        return dataModel;
      } else {
        return GetDeleteResponse.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return GetDeleteResponse.fromJson({});
    }
  }

  Future<GetDeleteResponse?> restoreTrashProjects(int projectId) async {
    dynamic param = {
      "inputData": {
        "project_id": projectId,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.restoreTrashProject), body: jsonEncode(param), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      GetDeleteResponse dataModel = GetDeleteResponse.fromJson(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        showToastMessage(ctx!, true, dataModel.msg!);
        return dataModel;
      } else {
        return GetDeleteResponse.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return GetDeleteResponse.fromJson({});
    }
  }


  Future<InviteUserDataModel> inviteUser(String projectId) async {
    dynamic param = {
      "inputData": {
        "project_id": projectId,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.getInviteUser),
        // Uri.parse(Urls.baseUrl_ + ApiKeys.getInviteUser),
        body: jsonEncode(param),
        headers: ApiHeaders.headers,
      );
      if (kDebugMode) {
        // print("invite user - ${jsonDecode(response.body)}");
      }

      final Map<String, dynamic> getData = jsonDecode(response.body);
      InviteUserDataModel dataModel = InviteUserDataModel.fromJson(getData);
      // print("checkStatus inviteUser ---> statusCode ${response.statusCode} status ${dataModel.status!.toLowerCase()} message ${dataModel.msg!}");
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        //showToastMessage(ctx!, true, dataModel.msg!);
        return dataModel;
      } else {
        return InviteUserDataModel.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return InviteUserDataModel.fromJson({});
    }
  }

  Future<SearchInviteMemberDataModel> searchInviteUser(String projectId,String searchEmail) async {
    dynamic param = {
      "inputData": {
        "project_id":"456", // projectId,
        "search_email": searchEmail,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.searchMember),
        body: jsonEncode(param),
        headers: ApiHeaders.headers,
      );
      final Map<String, dynamic> getData = jsonDecode(response.body);
      SearchInviteMemberDataModel dataModel = SearchInviteMemberDataModel.fromMap(getData);
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
        return dataModel;
      } else {
        return SearchInviteMemberDataModel.fromMap({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return SearchInviteMemberDataModel.fromMap({});
    }
  }

  Future<Map<String,dynamic>> addProjectInviteUser(String? projectId,List<SearchUser>? inviteUser) async {
    dynamic param ={
      "inputData": {
    "project_id":projectId, // 217,
    "invite_users": [
      for(SearchUser user in inviteUser??[])
      {
    "user_id": user.loginUserId,
    "user_role": user.userRoleId,
    "user_email": user.loginUserEmail
      },
    ]
  }
    };
    print("param - $param");
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.invite),
        body: jsonEncode(param),
        headers: ApiHeaders.headers,
      );
     return jsonDecode(response.body);

    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }

  Future<Map<String,dynamic>> fetchInviteUserRole() async {
    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.inviteUserRole),
        headers: ApiHeaders.headers,
      );
     return jsonDecode(response.body);

    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }

  Future<Map<String, dynamic>> updateInviteUserRole(int projectId, int loginUserId, String updateRoleName) async{
    dynamic param = {
      "inputData": {
        "cms_project_Id": projectId,
        "login_user_Id": loginUserId,
        "update_role_to": updateRoleName
      }
    };

    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
 
    try {
      Response response = await http.post(
        Uri.parse(Urls.baseUrl_ + ApiKeys.updateUserRole),
        body: jsonEncode(param),
        headers: ApiHeaders.headers,
      );
      print(jsonDecode(response.body));
     return jsonDecode(response.body);

    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }

  // Future<AddInviteUserDataModel> addInviteUser(String projectId, String userId, String roleId, bool resend) async {
  //   dynamic param = {
  //     "inputData": {
  //       "resend": resend,
  //       "project_id": projectId,
  //       "inv": [
  //         {"user_id": userId, "role": roleId}
  //       ]
  //     }
  //   };
  //
  //   print("param - $param");
  //   ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
  //   try {
  //     Response response = await http.post(
  //       Uri.parse(Urls.baseUrl_ + ApiKeys.assigneeProject),
  //       // Uri.parse(Urls.baseUrl_ + ApiKeys.assigneeProject),
  //       body: jsonEncode(param),
  //       headers: ApiHeaders.headers,
  //     );
  //     if (kDebugMode) {
  //       //  print("add invite user - ${jsonDecode(response.body)}");
  //     }
  //
  //     final Map<String, dynamic> getData = jsonDecode(response.body);
  //     AddInviteUserDataModel dataModel = AddInviteUserDataModel.fromJson(getData);
  //     if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
  //       showToastMessage(ctx!, true, dataModel.msg!);
  //       return dataModel;
  //     } else {
  //       return AddInviteUserDataModel.fromJson({});
  //     }
  //   } catch (e) {
  //     showToastMessage(ctx!, false, "Something went wrong!");
  //     return AddInviteUserDataModel.fromJson({});
  //   }
  // }
  //
  // Future<AddInviteUserDataModel> updateInviteUserRole(String projectId, String userId, String roleId, String accId) async {
  //   dynamic param = {
  //     "inputData": {
  //       "project_id": projectId,
  //       "userId": userId,
  //       "role": roleId,
  //       "accId": accId,
  //     }
  //   };
  //
  //   ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
  //   try {
  //     Response response = await http.post(
  //       Uri.parse(Urls.baseUrl_ + ApiKeys.updateProjectAccess),
  //       // Uri.parse(Urls.baseUrl_ + ApiKeys.updateProjectAccess),
  //       body: jsonEncode(param),
  //       headers: ApiHeaders.headers,
  //     );
  //     if (kDebugMode) {
  //       //  print("add invite user - ${jsonDecode(response.body)}");
  //     }
  //
  //     final Map<String, dynamic> getData = jsonDecode(response.body);
  //     AddInviteUserDataModel dataModel = AddInviteUserDataModel.fromJson(getData);
  //     if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
  //       showToastMessage(ctx!, true, dataModel.msg!);
  //       return dataModel;
  //     } else {
  //       return AddInviteUserDataModel.fromJson({});
  //     }
  //   } catch (e) {
  //     showToastMessage(ctx!, false, "Something went wrong!");
  //     return AddInviteUserDataModel.fromJson({});
  //   }
  // }
  //
  // Future<AddInviteUserDataModel> deleteInviteUserRole(String projectId, String userId, String accId) async {
  //   dynamic param = {
  //     "inputData": {"project_id": projectId, "accid": accId, "userid": userId}
  //   };
  //
  //   ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
  //   try {
  //     Response response = await http.post(
  //       Uri.parse(Urls.baseUrl_ + ApiKeys.deleteProjectAccess),
  //       body: jsonEncode(param),
  //       headers: ApiHeaders.headers,
  //     );
  //     if (kDebugMode) {
  //       //  print("delete invite user - ${jsonDecode(response.body)}");
  //     }
  //
  //     final Map<String, dynamic> getData = jsonDecode(response.body);
  //     AddInviteUserDataModel dataModel = AddInviteUserDataModel.fromJson(getData);
  //     if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg!) == "success") {
  //       showToastMessage(ctx!, true, dataModel.msg!);
  //       return dataModel;
  //     } else {
  //       return AddInviteUserDataModel.fromJson({});
  //     }
  //   } catch (e) {
  //     showToastMessage(ctx!, false, "Something went wrong!");
  //     return AddInviteUserDataModel.fromJson({});
  //   }
  // }

  Future<Map<String, dynamic>?>? addDomain(String? domainName, String? workspaceId,String? projectId) async {
    Map<String,dynamic> param = {
      "inputData": {
        "domain_Name": domainName,
        // "cms_workspace_id": workspaceId,
        "project_Id": projectId??0,
      }
    };
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      Response response = await http.post(Uri.parse(Urls.showcaseBaseUrl + ApiKeys.addDomain), headers: ApiHeaders.headers, body: jsonEncode(param));
      final Map<String, dynamic> getData = jsonDecode(response.body);
      if (checkStatus('${response.statusCode}', getData["status"].toLowerCase(), getData["msg"]) == "success") {
        //showToastMessage(ctx!, true, getData["msg"]);
        return getData;
      } else {
        return {};
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return {};
    }
  }


  Future<Map<String, dynamic>?> updateProjectDetails({
    required String projectId,
    required String projectName,
    String? projectDesc,
    String? platform,
    String? preferredLang,
    String? type,
    String? logo,
    String? favicon,
  }) async {
    
    final param = {
      "inputData": {
        "cms_project_Id": projectId,
        "cms_project_Name": projectName,
        "cms_project_description": projectDesc ?? "",
        "cms_project_setting_Platform": platform ?? "",
        "cms_project_setting_Perferred_Language": preferredLang ?? "",
        "cms_project_setting_Type": type ?? "",
        "site_image_logo_Url": logo ?? "",
        "site_image_favicon_Url": favicon ?? ""
      }
    };

    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(param))}';
    try {
      final response = await http.post(
        Uri.parse(Urls.darshitaBaseUrl + ApiKeys.generalSetup),
        headers: ApiHeaders.headers,
        body: jsonEncode(param),
      );
      final data = jsonDecode(response.body);
      return data;
    } catch (e) {
      debugPrint("Error updating project: $e");
      return {};
    }
  }




}
