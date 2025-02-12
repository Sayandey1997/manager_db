import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  Future saveUserDetails(UserDetails userDetails)async{
    final pref= await SharedPreferences.getInstance();
    await pref.setString("localhost", userDetails.localhost);
    await pref.setString("username", userDetails.username);
    await pref.setString("password", userDetails.password);
    await pref.setBool("rememberMe", userDetails.rememberMe);
  }

  Future userDetailsClear()async{
    final pref= await SharedPreferences.getInstance();
    //pref.clear();
    pref.remove('app_state');
    pref.remove('app_state_dbname');
    pref.remove('app_state_tableName');
    pref.remove('app_state_query');
    pref.remove('app_login');

   // pref.remove('query_list');
    //print(" user data Clear");
  }

  Future saveQueryList(String queryList)async{
    final pref= await SharedPreferences.getInstance();
    await pref.setString('query_list', queryList);
  }

  Future <String> getQueryList ()async{
    final prefer=await SharedPreferences.getInstance();
     String queryLists=prefer.getString('query_list')??'';
    return queryLists;
  }

  Future <UserDetails> getUserData()async{
      final prefer=await SharedPreferences.getInstance();
      final localhost=prefer.getString('localhost');
      final username=prefer.getString('username');
      final password=prefer.getString('password');
      final rememberMe=prefer.getBool('rememberMe');
      return UserDetails(localhost: localhost??"", username: username??"", password: password??"", rememberMe: rememberMe??false);
    }

  Future saveIsLogin(bool login) async{
    final pref= await SharedPreferences.getInstance();
    await pref.setBool("app_login", login);
  }
  Future <bool> getIsLogin()async{
    final pref=await SharedPreferences.getInstance();
    final login=pref.getBool('app_login')??false;
    //print("state>> $login");
    return login;
  }

  Future saveSkippedVersion(String skippedVersion) async{
    final pref= await SharedPreferences.getInstance();
    await pref.setString("SKIPPED_VERSION", skippedVersion);
  }
  Future <String> getSkippedVersion()async{
    final pref=await SharedPreferences.getInstance();
    final skippedVersion=pref.getString('SKIPPED_VERSION')??'';
    //print("state>> $skippedVersion");
    return skippedVersion;
  }


  Future saveState(int state) async{
    final pref= await SharedPreferences.getInstance();
    await pref.setInt("app_state", state);
  }
  Future <int> getState()async{
    final pref=await SharedPreferences.getInstance();
    final state=pref.getInt('app_state')??0;
    //print("state>> $state");
    return state;
  }



  Future saveStateDbname(String dbName) async{
    final pref= await SharedPreferences.getInstance();
    await pref.setString("app_state_dbname", dbName);
  }
  Future <String> getStateDbname()async{
    final pref=await SharedPreferences.getInstance();
    final state=pref.getString('app_state_dbname')??"";
    //print("getStateDbname>> $state");
    return state;
  }

  Future saveStateTableName(String tableName) async{
    final pref= await SharedPreferences.getInstance();
    await pref.setString("app_state_tableName", tableName);
  }

  Future <String> getStateTableName()async{
    final pref=await SharedPreferences.getInstance();
    final tableName=pref.getString('app_state_tableName')??"";
    //print("getStateTableName>> $tableName");
    return tableName;
  }

  Future saveStateQuery(String query) async{
    final pref= await SharedPreferences.getInstance();
    await pref.setString("app_state_query", query);
  }
  Future <String> getStateQuery()async{
    final pref=await SharedPreferences.getInstance();
    var query=pref.getString('app_state_query')??"";
    if (query.toString().toLowerCase().contains('select')) {
      query = query;
    } else {
      String state2 = await getStateTableName();
      query = 'select * FROM ${state2}';
    }
   // print("getStateQuery>> $query");
    return query;
  }
  }


  class UserDetails{
  final String localhost;
  final String username;
  final String password;
  final bool rememberMe;

 const UserDetails(
     {required this.localhost, required this.username, required this.password,required this.rememberMe});
 }