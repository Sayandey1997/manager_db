import 'package:flutter/material.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_row.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';
BuildContext? get ctx => CustomNavigationHelper.router.routerDelegate.navigatorKey.currentContext;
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