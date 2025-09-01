import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:kuick_diagram/constants/constants.dart';

class Urls {
  // ! production url
  static const String prodBaseUrl = "https://ksd.api.redoq.host/";
  // ! dev url
  static const String devBaseUrl = 'https://sankar.posservice.dinetestapi.com/';
  static const String stgBaseUrl = 'https://staging.kuickstudio.dinetestapi.com/';
  static const String showcaseBaseUrl = 'https://showcase.kuickstudio.dinetestapi.com/';
  static String sankarBaseUrl = "https://sankar.kuickstudio.dinetestapi.com/";
  static String achyutBaseUrl = "https://achyut.kuickstudio.dinetestapi.com/";
  //static String darshitaBaseUrl = "https://darshita.kuickstudio.dinetestapi.com/";
  static String darshitaBaseUrl = "https://showcase.kuickstudio.dinetestapi.com/";
  static String baseUrl_ =  (Constants.environment == Environment.showcase)? showcaseBaseUrl :(Constants.environment == Environment.prod) ? prodBaseUrl : stgBaseUrl;

  static String baseUrl = "https://staging.kuickstudio.dinetestapi.com/"; //stagging
  //static String baseUrl = "https://achyut.kuickstudio.dinetestapi.com/"; //achyut
  //static String baseUrl = "https://showcase.kuickstudio.dinetestapi.com/"; //Show case

  static String posbaseUrl_ = "https://naushad.posservice.dinetestapi.com";
  static String FILE_UPLOAD_DRIVE = "$posbaseUrl_/api/";
  static String IMAGE_URL = "https://filecdn.dinetest.com/";

}
class ApiKeys {
  static const String workspaceLogin = 'api/redoqcms/user/check-login';

  static const String signup = 'api/redoqcms/user/signup';
  static const String verifyOTP = 'api/redoqcms/user/verify';
  static const String getUserDetails = 'api/redoqcms/user/get-user';
  static const String updateUserDetails = 'api/redoqcms/user/update';
  static const String updatedUpdateUserDetails = 'api/redoqcms/user/update-user';
  static const String login = 'api/redoqcms/user/signin';
  static const String registration = 'api/redoqcms/user/register';
  static const String forgotPassword = 'api/redoqcms/user/forgotpassword';
  static const String onboarding = 'api/redoqcms/user/onboarding';

  static const String testConnection = 'api/kuickdiagram/check-connection';

  static const String showDatabasesSchemaDetails = 'api/kuickdiagram/db/relation';
  static const String setTablePositions = 'api/kuickdiagram/set-table-position';
  static const String showDatabasesDetails = 'api/kuickdiagram/db/describe';
  static const String showDatabases = 'api/kuickdiagram/db/show-databases';
  static const String createTables = 'api/kuickdiagram/create/table';
  static const String dropTables = 'api/kuickdiagram/drop/table';
  static const String copyTables = 'api/kuickdiagram/copy/table';
  static const String renameTables = 'api/kuickdiagram/rename/table';
  static const String createDatabase="api/kuickdiagram/create/db";
  static const String dropDatabase="api/kuickdiagram/drop/db";

  static const String showTables = 'api/kuickdiagram/db/show-tables';
  static const String showRelations = 'api/kuickdiagram/db/table-relation';
  static const String showBrowse = 'api/kuickdiagram/db/browse';
  static const String showShortByKeyList= "api/kuickdiagram/db/table-indexes";
  static const String editBrowse = 'api/kuickdiagram/db/table/update';
  static const String deleteBrowse = 'api/kuickdiagram/db/table/delete';
  static const String showCreateTableDropDownList = 'api/kuickdiagram/db/options/create-table';
  static const String structureColumnModify = 'api/kuickdiagram/db/table/modify';
  static const String structureMoveColumn = 'api/kuickdiagram/db/table/columns-reorder';
  static const String showSearchData = 'api/kuickdiagram/db/table/search';

  /// Notifications and User logs
  static const String getNotification = "api/redoqcms/account/settings/get/notification";
  static const String getUserLogs = "api/redoqcms/account/settings/user/log";

  // Workspace dialog
  static const String getWorkspace = 'api/redoqcms/get-workspace';
  static const String createWorkspace = 'api/redoqcms/onboard/create-workspace';
  static const String workspaceType = 'api/redoqcms/user/workspace/type';
  static const String editWorkspace = 'api/redoqcms/workspace/update';
  static const String editWorkspaces = 'api/redoqcms/workspace/update';
  static const String deleteWorkspace = 'api/redoqcms/workspace/remove';

  // workspace team
  static const String teamList = 'api/redoqcms/workspace/team';
  static const String removeTeamMember = 'api/redoqcms/workspace/remove-member';

  // Create project dialog
  static const String createWorkspcaceProject = 'api/redoqcms/onboard/create-project';
  static const String searchMember = 'api/redoqcms/onboard/search-memeber';
  // static const String addDomain = 'api/redoqcms/domain/add-domain';
  static const String addDomain = 'api/redoqcms/domain/add';
  static const String project = 'api/redoqcms/workspace/project';
  //Project Settings
  static const String generalSetup = 'api/redoqcms/workspace/project/update-details';
  static const String generalSetupGetDetails = 'api/redoqcms/workspace/project/get-details';
  static const String membersApi = 'api/redoqcms/workspace/project/members';
  static const String userRole = 'api/redoqcms/workspace/project/user/role-update';
  static const String removeMember = 'api/redoqcms/workspace/project/remove-member';
  static const String inviteMember = 'api/redoqcms/user/invite';
  static const String analytics = 'api/redoqcms/workspace/project/analytics';

  static const String invite = 'api/redoqcms/user/invite';
  static const String inviteUserRole = 'api/redoqcms/user/auth/role';
  static const String updateUserRole = 'api/redoqcms/workspace/project/user/role-update';


  //projectSetup dialog
  static const String setupProject = 'api/redoqcms/user/projectsetup';
  static const String projectSetupLang = 'api/redoqcms/user/projectsetup/pref-lang';
  static const String projectSetupProjectType= 'api/redoqcms/user/projectsetup/projecttype';
  static const String projectPlatformType = 'api/redoqcms/user/projectsetup/platformtype';

  ///File Upload
  static const String startUpload = "api/redoqcms/start-upload";
  static const String getUploadUrl = "api/redoqcms/get-upload-url";
  static const String completeUpload = "api/redoqcms/complete-upload";
  static const String abortUpload = "api/redoqcms/abort-upload";

  /// Email Preferences
  static const String getEmailPreferences = "api/redoqcms/account/settings/emailpreferences/get";
  static const String updateEmailPreferences = "api/redoqcms/account/settings/emailpreferences/update";

  /// Update Password
  static const String updatePassword = "api/redoqcms/user/updatepassword";
  //project
  // static const String createProject = 'api/redoqcms/create-project';
  static const String editProject = 'api/redoqcms/edit-project';
  static const String getProject = 'api/redoqcms/get-project';
  static const String deleteProject = 'api/redoqcms/delete-project';
  static const String restoreTrashProject = 'api/redoqcms/restore-project';
  static const String getSetting = 'api/redoqcms/get-project';
  static const String changePassword = 'api/redoqcms/user/edit-user';
  static const String changeName = 'api/redoqcms/user/edit-user';

  //invite member
  static const String getInviteUser = 'api/redoqcms/access-list';
  static const String assigneeProject = 'api/redoqcms/assignee-project';
  static const String updateProjectAccess = 'api/redoqcms/update-project-access';
  static const String deleteProjectAccess = 'api/redoqcms/delete-acccess';

  //pages
  static const String pages = 'api/redoqcms/get-page';
  static const String addPage = 'api/redoqcms/create-page';
  static const String duplicatePage = 'api/redoqcms/duplicate-page';

  static const String editPage = 'api/redoqcms/edit-page';
  static const String deletePage = 'api/redoqcms/delete-page';
  static const String pageSettings = 'api/redoqcms/get-setting';
  static const String editPageSettings = 'api/redoqcms/edit-setting';
  static const String createPageCache = 'api/redoqcms/cache';

  //export and import
  static const String databaseExport = 'api/kuickdiagram/database/export';
  static const String tableExport = 'https://staging.kuickstudio.dinetestapi.com/api/kuickdiagram/table/export';
  static const String tableImport = 'https://staging.kuickstudio.dinetestapi.com/api/kuickdiagram/database/import';

  // table relation and arrow create/delete
  static const String tableArrowCreation = 'api/kuickdiagram/tables-relation-action';

}
class ApiHeaders {
  static Map<String, String> headers = {};
  static Map<String, String> workSpaceHeaders = {};
  static String fhsecretDevDesktop = "4E645267556A586E3272357538782-POSDESKTOP-F413F4428472B4B6250655368566D597033";
  static String enviroment = "DEVELOPMENT"; //PRODUCTION_STAGE, DEVELOPMENT, PRODUCTION
  static dynamic getEncodedRequest(String requestDataModel) {
    var digest = Hmac(sha1, utf8.encode(enviroment == "DEVELOPMENT" ? fhsecretDevDesktop : '')).convert(utf8.encode(requestDataModel));
    return digest;
  }
  static Map<String, String> posHeader = {
    "apptech": "fpos",
    "x-app": "POSWEB",
    "prd": "6183526",
    "appname": "Pos",
    "ssip": "mysql_dine_server_uk",
    "usrId": "8008460141",
    "wrl": "www.system.dinetest.com",
    "content-type": "application/json",
    "str": "3108",
    "token":
    "eyJpdiI6Im9ZYjdBc2MwSmdGVjFtT1dOZVFUY3c9PSIsInZhbHVlIjoiZ1dENk5VZ0tqa0o5ajNYTWZqQ0ZKSjl0TkUzR2ZxNHRFbGNzU0h1OURzQ1FLTHF1aS9UWUJoc3lFRDJleVdSTG9UQnBmdGxhUmRLOUpZOUNwZ3hLOUJUSEt4VUtjd2ZtTFJsT25HcGdBTzJ6OFBuSklpUlY1enVKd2Z1alp1cXciLCJtYWMiOiJhOWFkNTY3NGM2ZDJhZWYzYjMwMzdhNmYwOWUxMmYwMWQwZTI0OTAxN2Y0ZjU0N2QwODE1NGE0Nzk2MTgxYTU4In0=",
    "ccid": "eyJpdiI6IjJ6eEM5VGJEaWhjaGJHOWpyd0pDRUE9PSIsInZhbHVlIjoiYkNFU2YveEtQRmRRUW9RWXZ6U2xpZz09IiwibWFjIjoiNmFiNTJjODg4OGEwZmNjYTE3M2IzOTYzZGE5M2MwNTRhMWM3NWFlYjE0OGU4MTNiZjIyNzE2MTIwMjAzOTA0MSJ9",
    "os": "Web",
    "av": "10.0.12",
    "x-token": "59240b5b2645408e54dea4b33f9c2f3c78b28eef"
  };
}

class ApiConstants {
  static String? origin = 'https://staging.flutter.pos.redoq.com';
  static String? token = '';
  static int? prd = 6183526; //0;
  static String? ssip = 'mysql_dine_server_uk';
  static String? str = '3108';
  static int? usrId = 0; //0;
  static String? wrl = '';
  static String appName = 'Pos';
  static String fhsecretDevWeb = "2D4B6150645267556B58703273357638792F-POSWEB-423F4528482B4D6251655468566D";
  static String projectId = '1';
  static String cmsFormInputId = '';
  static String projectName = '';
  static String pageName = '';
  static String pageId = '';
  static String? formTypeId;
  static String? formInputType;
}