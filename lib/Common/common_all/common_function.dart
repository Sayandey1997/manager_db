import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/user_role_data_model.dart';
import 'package:kuick_diagram/main.dart';
import 'package:kuick_diagram/r_widget/r_common_dialog.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

BuildContext? get ctx => CustomNavigationHelper.router.routerDelegate.navigatorKey.currentContext;
extension StringCasingExtension on String {
  String capitalizeFirstCharOnly() {
    if (isEmpty) return '';
    return this[0].toUpperCase() + substring(1);
  }
}
UserRoleData?  findUserRole(String selectedName, List<UserRoleData> userRoleList) {
  for (UserRoleData data in userRoleList) {
    if (data.roleName == selectedName) {
      return data;
    }
  }
  return null;
}
Future<void> setUserDetails(Map<String, dynamic> userdata) async {
  Map<String, dynamic> userMap =userdata;
  await HiveDBService().hiveUserDataSet(HiveConstants.userData, userMap);
}
Future<void> setHeadersData({String? token,String? newToken,String? userId, String? username, Map<String, dynamic>? xToken, String? connectionName}) async{
  Map<String, String> myMap = {};
  myMap['content-type'] = 'application/json;charset=UTF-8';
  myMap['uuid'] = '';
  myMap['appname'] = 'cms';
  myMap['scheme'] = 'https';
  if(xToken!=null){

    var jsonString = jsonEncode(xToken);
    String base64Encoded = base64Encode(utf8.encode(jsonString));

    print(base64Encoded);
    myMap['X-DB-Credentials'] =base64Encoded??"";
    await HiveDBService().hiveSetString("connection_name",connectionName??"connection_name");
    await HiveDBService().hiveSetString("X-DB-Credentials",base64Encoded??"");
  }
  myMap['prj'] = "";
  myMap['config'] =staticConfig;
  ApiHeaders.headers = myMap;
  await HiveDBService().hiveSetObject("headers", ApiHeaders.headers);
}
bool checkEmpty(mixedVar) {
  //print('checkEmpty in 1');
  if (mixedVar is List || mixedVar is Map) {
    if (mixedVar.isEmpty) {
      return true;
    }
  } else {
    //print('checkEmpty in 2');
    var undef;
    var undefined;
    var i;
    var emptyValues = [undef, null, 'null', 'Null', 'NULL', false, 0, '', '0', '0.00', '0.0', 'empty', undefined, 'undefined'];
    var len = emptyValues.length;
    if (mixedVar is String) {
      mixedVar = mixedVar.trim();
    }

    for (i = 0; i < len; i++) {
      if (mixedVar == emptyValues[i]) {
        return true;
      }
    }
  }
  return false;
}
formattedTime({required int timeInSecond}) {
  int sec = timeInSecond % 60;
  int min = (timeInSecond / 60).floor();
  String minute = min.toString().length <= 1 ? "0$min" : "$min";
  String second = sec.toString().length <= 1 ? "0$sec" : "$sec";
  return "${minute}m : ${second}s";
}
bool isSvgImage(String? imageUrl){
  return imageUrl!=null && (imageUrl.toString().toLowerCase().contains(".svg"));
}
Widget commonPrefixSuffixTextWidget(BuildContext context, String iconName, String imagePath, double width, String text, Function onTap, String suffixIconName, String suffixImagePath, String prefixIconColor,
    String suffixIconColor,String titleColor, String selectionTitle, double prefixIconHeight, double prefixIconWidth,
    double suffixIconHeight, double suffixIconWidth, {TextStyle? textStyle,}) {
  return
    text==selectionTitle?
    InkWell(
      onTap: () {
        onTap();
      },
      child: RContainer(
        color: const Color(0xFF121212),
        child: RRow(
          children: [
            RSVGIcon(
                imageName: iconName,
                imagePath: imagePath,
                color: colorFromString("0xFFFFFFFF")
            ),
            SizedBox(
              width: width,
            ),
            RText(
              text: text,
              style: textStyle ??
                  AppThemes.frontStyle14().copyWith(
                      color: colorFromString("0xFFFFFFFF")
                  ),
            ),
            const Spacer(),
            suffixIconName.isEmpty ? Container() : RSVGIcon(
                imageName: suffixIconName,
                imagePath: suffixImagePath,
                color: colorFromString("0xFFFFFFFF")
            ),
          ],
        ),
      ),
    ):
    InkWell(
      onTap: () {
        onTap();
      },
      child: RContainer(
        color: const Color(0xFF121212),
        child: RRow(
          children: [
            RSVGIcon(
                imageName: iconName,
                imagePath: imagePath,
                color: colorFromString(prefixIconColor)
            ),
            SizedBox(
              width: width,
            ),
            RText(
              text: text,
              style: textStyle ??
                  AppThemes.frontStyle14().copyWith(
                      color: colorFromString(titleColor)
                  ),
            ),
            const Spacer(),
            suffixIconName.isEmpty ? Container() : RSVGIcon(
                imageName: suffixIconName,
                imagePath: suffixImagePath,
                color: colorFromString(suffixIconColor)
            ),
          ],
        ),
      ),
    );
}
Color colorFromString(String colorString) {
  // Ensure the string is in the correct format
  return Color(int.parse(colorString));
}
void showToastMessage(BuildContext context, bool isSuccess, String? message, {Color? color, Color? textColor, TextStyle? textStyle}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: RText(text: message ?? "", color: textColor ?? Theme.of(context).colorScheme.onPrimary, style: textStyle ?? AppThemes.frontStyle14()),
      backgroundColor: color ?? (isSuccess ? Colors.green : Colors.red),
    ),
  );
}

String? checkStatus(String statusCode, String status, String message) {
  // print("checkStatus ---> statusCode $statusCode status $status message $message");
  String resultStatus;
  if (statusCode == "200" && status == "success") {
    resultStatus = "success";
    // showToastMessage(ctx!, true, message);
    return resultStatus;
  } else if (statusCode == "401") {
    resultStatus = "failure";
    doLogout(ctx!, message, "2");
    return resultStatus;
  } else if (statusCode == "200" && status == "error") {
    resultStatus = "failure";
    showToastMessage(ctx!, false, message);
    return resultStatus;
  } else {
    resultStatus = "failure";
    showToastMessage(ctx!, false, "Something went wrong!");
    return resultStatus;
  }
}
void doLogout(BuildContext context, String headerText, String alertType) {
  Future<void>.delayed(
    const Duration(),
        () => showDialog(
      context: context,
      barrierDismissible: alertType == "1",
      builder: (ctx) {
        // return RAlertDialog(
        //   dialogHeight: 380,
        //   dialogWidth: 380,
        //   headerText: headerText,
        //   alertType: alertType,
        //   onTapFunction: () async {
        //     Future.delayed(Duration.zero, () async {
        //       await HiveDBService().hiveDeleteString('token');
        //       await HiveDBService().clearAll();
        //       if(Navigator.canPop(context)){
        //         Navigator.pop(context);
        //       }
        //       CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
        //     });
        //   },
        // );
        return RCommonDialog(
          showDismissButton: alertType == "1",
          icon: 'power',
          description: 'You will be logged out!',
          title:alertType!="1"?headerText: 'Are you Sure?',
          cancelButtonText: 'Cancel',
          confirmButtonText: 'Confirm',
          cancelOnTap: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          confirmOnTap: () async {
            Future.delayed(Duration.zero, () async {
              await HiveDBService().hiveDeleteString('token');
              await HiveDBService().clearAll();
              if(Navigator.canPop(context)){
                Navigator.pop(context);
              }
              CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
            });
          },
        );
      },
    ),
  );
}


