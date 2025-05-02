class Urls {
  static String baseUrl = "https://sankar.kuickstudio.dinetestapi.com/";
  static String achyutBaseUrl = "https://achyut.kuickstudio.dinetestapi.com/";

}
class ApiKeys {
  static const String workspaceLogin = 'api/redoqcms/user/check-login';

  static const String signup = 'api/redoq/user/signup';
  static const String verifyOTP = 'api/redoq/user/verify';
  static const String updateUserDetails = 'api/redoq/user/update';
  static const String login = 'api/redoq/user/login';
  static const String registration = 'api/redoqcms/user/register';
  static const String forgotPassword = 'api/redoq/user/forgotpassword';
  static const String onboarding = 'api/redoqcms/user/onboarding';

  static const String showDatabases = 'api/quickdiagram/db/show-databases';
  static const String showTables = 'api/quickdiagram/db/show-tables';
  static const String showRelations = 'api/quickdiagram/db/table-relation';
  static const String showBrowse = 'api/quickdiagram/db/browse';
  static const String showShortByKeyList= "api/quickdiagram/db/table-indexes";

}
class ApiHeaders {
  static Map<String, String> headers = {};
  static Map<String, String> workSpaceHeaders = {};
}