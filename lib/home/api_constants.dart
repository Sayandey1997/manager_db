class Urls {
  //static String baseUrl = "https://sankar.kuickstudio.dinetestapi.com/";

  //static String baseUrl = "https://staging.kuickstudio.dinetestapi.com/"; //stagging
  static String baseUrl = "https://achyut.kuickstudio.dinetestapi.com/"; //achyut

}
class ApiKeys {
  static const String workspaceLogin = 'api/redoqcms/user/check-login';

  static const String signup = 'api/redoqcms/user/signup';
  static const String verifyOTP = 'api/redoqcms/user/verify';
  static const String updateUserDetails = 'api/redoqcms/user/update';
  static const String login = 'api/redoqcms/user/signin';
  static const String registration = 'api/redoqcms/user/register';
  static const String forgotPassword = 'api/redoqcms/user/forgotpassword';
  static const String onboarding = 'api/redoqcms/user/onboarding';


  static const String testConnection = 'api/kuickdiagram/check-connection';

  static const String showDatabasesSchemaDetails = 'api/kuickdiagram/db/relation';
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
}
class ApiHeaders {
  static Map<String, String> headers = {};
  static Map<String, String> workSpaceHeaders = {};
}