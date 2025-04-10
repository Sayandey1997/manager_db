import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/main.dart';
import 'package:sql_manager/modules/home/api_constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/modules/home/theme/bloc/bloc.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_image.dart';
import 'package:sql_manager/util/utility.dart';



Future<void> setLoginData({String? token,String? userId,}) async{
  Map<String, String> myMap = {};
  myMap['content-type'] = 'application/json';
  myMap['uuid'] = '';
  myMap['appname'] = 'cms';
  myMap['scheme'] = 'https';
  myMap['token'] = token??"";
  myMap['userid'] =userId??"";
  myMap['prj'] = "";
  myMap['config'] =staticConfig;// state.loginDataModel.config.toString();
  ApiHeaders.headers = myMap;
  await HiveDBService().hiveSetObject("headers", ApiHeaders.headers);
  await HiveDBService().hiveSetString("token",token??"");
  await HiveDBService().hiveSetString("userId", userId??"");
  await HiveDBService().hiveSetString("prj", "");
  await HiveDBService().hiveSetString("email", "");
  await HiveDBService().hiveSetString("password",  "");
  await HiveDBService().hiveSetString("userName", "");
  await HiveDBService().hiveSetString("profileImage", "");
  await HiveDBService().hiveSetString("config","");
}






BoxDecoration getLoginDialogDecoration(BuildContext context){
  return containerDecoration(
    boxShadow:getLoginBoxShadow(context) ,
    bgColor: AppThemes.getCardColor(),
    radius: 4,
  );
}
List<BoxShadow> getLoginBoxShadow(BuildContext context){
  bool isLightTheme = context.read<ThemeBloc>().state.themeData?.brightness == Brightness.light;
  if(isLightTheme){
    return [
      BoxShadow(
        color: Color(0x35000000),
        blurRadius: 124,
        offset: Offset(0, 94),
        spreadRadius: 0,
      )
    ];
  } else{
    return [
      BoxShadow(
        color: Color(0x35000000),
        blurRadius: 124,
        offset: Offset(0, 94),
        spreadRadius: 0,
      )
    ];
  }
}
class AuthBgUI extends StatelessWidget {
  const AuthBgUI({
    this.child,
    super.key,
  });
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    bool isLightTheme = context.read<ThemeBloc>().state.themeData?.brightness == Brightness.light;
    return Stack(
      alignment: Alignment.center,
      children: [
        RImageNetwork(url:isLightTheme?"https://imgcdn.kuick.com/cms-designer/cms_icon_set/login/light/login_bg_light.jpg":"https://imgcdn.kuick.com/cms-designer/cms_icon_set/login/dark/login_bg_dark.jpg",
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        child??SizedBox()
      ],

    );
  }
}