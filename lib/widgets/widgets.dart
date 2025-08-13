
import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


part 'tooltip.dart';


class Widgets {
  static Widget verticalSpace({double? height}) {
    return SizedBox(height: height??10,);
  }
  static Widget horizontalSpace({double? width}) {
    return SizedBox(width: width??10,);
  }
  /// show toast
  static void showToast(String message,{bool isSuccess = true}) {
    showToastMessage(CustomNavigationHelper.rootNavigatorKey.currentContext!, isSuccess, message);
  }

  static Widget svgIconButton({required String imageName,double ? width, double ? height,
    void Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: RSVGIcon(
        imageName: imageName,
        imagePath: "svg",
        height: height??15,
        width: width??15    
      ),
    );

  }

 static Future<void> dialog(BuildContext context,{Widget? child}){
    return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return WillPopScope(
        onWillPop: () async {
          return false; // Prevent dialog from being dismissed
        },
        child: Dialog(
          alignment: Alignment.center,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          backgroundColor: AppThemes.getBackgroundColor(),
          elevation: 16,
          child: SizedBox(
            // height: 528,
            width: 500,
            child: child,
          ),
        ),
      );
    },
  );
  }
}
