import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_widget_util.dart';


 buttonText({String?text,double? fontSize,FontWeight? fontWeight,Color? color,TextStyle? style,Key? key,int? maxLines,TextDirection? textDirection,TextAlign? textAlign,TextOverflow? overflow}) {
  {
    return Text(
      text??"Button",
      style: getFontStyle(fontSize,fontWeight,color,style??TextStyleTypography.heading12),
      key:key ,
      maxLines:maxLines??1,
      textDirection:textDirection,
      textAlign:textAlign,
      overflow:overflow,
    );
  }
}
qBbuttonText({String?text,double? fontSize,FontWeight? fontWeight,Color? color,TextStyle? style,Key? key,int? maxLines,TextDirection? textDirection,TextAlign? textAlign,TextOverflow? overflow}) {
  {
    return Text(
      text??"Button",
      style: getFontStyle(fontSize,fontWeight,color,style??TextStyleTypography.heading12),
      key:key ,
      maxLines:maxLines??1,
      textDirection:textDirection,
      textAlign:textAlign,
      overflow:overflow,
    );
  }
}

class ButtonConstants{
  static const bool isLoading = false;
  static const double height = 48;
  static const  Color backgroundColor = ColorConstants.primaryColor;
  static const Color foregroundColor = ColorConstants.white;
  static const Color pressedBackgroundColor = ColorConstants.primaryColor;
  static const Color hoveredBackgroundColor = ColorConstants.primaryColor1;
  static const Color disabledBackgroundColor = ColorConstants.white3;
  static const Color disabledForegroundColor = ColorConstants.white;
  static const Color focusedBorderColor = ColorConstants.primaryColor2;
  static const Color shadowColor =ColorConstants.primaryColor;// Color(0x8C7D49F8);
  static const double elevation = 0;
  static const double hoveredElevation = 0;
  static const double borderRadius = 1;
  static const double borderWidth = 1;
}