
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/auth/bloc/auth_event.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/main.dart';
import 'package:kuick_diagram/r_widget/r_image.dart';
import 'package:kuick_diagram/util/utility.dart';



final BuildContext globalContext=CustomNavigationHelper.rootNavigatorKey.currentState!.context;

void getOnBoarding(String? userId, BuildContext context) {
  Map<String,dynamic> params={
    "inputData": {
      "user_id":userId
    }
  };
  print("OnBoarding::");
  context.read<OnBoardingBloc>().add(GetOnboardingEvent(params: params));
}

Future<void> setHeaderData({String? token,String? newToken,String? userId, String? username, Map<String, dynamic>? xToken}) async{
  Map<String, String> myMap = {};
  myMap['content-type'] = 'application/json;charset=UTF-8';
  myMap['uuid'] = '';
  myMap['appname'] = 'cms';
  myMap['scheme'] = 'https';
  if(!checkEmpty(token)){
    myMap['token'] = token??"";
    await HiveDBService().hiveSetString("token",token??"");
  }
  if(!checkEmpty(newToken)){
    myMap['new-token'] = newToken??"";
    await HiveDBService().hiveSetString("new_token",newToken??"");
  }
  if(!checkEmpty(userId)){
    myMap['userid'] =userId??"";
    await HiveDBService().hiveSetString("userId", userId??"");
  }
  if(!checkEmpty(xToken)){
    myMap['x-token'] =jsonEncode(xToken)??"";
    await HiveDBService().hiveSetString("x-token", jsonEncode(xToken)??"");
  }
  myMap['prj'] = "";
  myMap['config'] =staticConfig;
  ApiHeaders.headers = myMap;
  await HiveDBService().hiveSetObject("headers", ApiHeaders.headers);
  await HiveDBService().hiveSetString("prj", "");
  await HiveDBService().hiveSetString("email", "");
  await HiveDBService().hiveSetString("password",  "");
  await HiveDBService().hiveSetString("userName", username??"Profile name");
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