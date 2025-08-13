import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/widget_converter.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class NameBatch extends StatelessWidget {
  final String? fullName;
  final double? height;
  final double? width;
  final Color? bgColor;
  final Color? textColor;
  final TextStyle? fontStyle;
  final bool isBoxShapeCircle;
  const NameBatch({super.key, this.fullName, this.height, this.width, this.bgColor, this.textColor, this.isBoxShapeCircle = false, this.fontStyle});

  @override
  Widget build(BuildContext context) {
    final double actualHeight = height ?? 34;
    final double actualWidth = width ?? 34;

    return Container(
      height: actualHeight,
      width: actualWidth,
      decoration: BoxDecoration(
        shape: isBoxShapeCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isBoxShapeCircle ? null : BorderRadius.circular(4),
        //color: bgColor ?? ColorConstants.information0,
        color: (!checkEmpty(fullName) && fullName!.contains('://')) ? Colors.transparent : bgColor ?? ColorConstants.information0,
      ),
      child: ClipRRect(
        borderRadius: isBoxShapeCircle ? BorderRadius.circular(actualHeight / 2) : BorderRadius.circular(4),
        child: Align(
          alignment: Alignment.center,
          child: !checkEmpty(fullName) && fullName!.contains('://')
              ? getCachedImage(
                  context: context,
                  imageUrl: fullName ?? "",
                  width: actualWidth,
                  height: actualHeight,
                )
              : !checkEmpty(fullName) || fullName?.trim() == ""
                  ? RText(
                      // text: !(fullName?.trim() == "")? nameHeading(fullName ?? "NA"): "NA",
                      text: (fullName?.trim().isNotEmpty == true) ? nameHeading(fullName!.trim()) :  nameHeading(fullName!.trim()),
                      style: checkEmpty(fontStyle)?AppThemes.frontStyle14(): fontStyle,
                      color: textColor ?? ColorConstants.white,
                    )
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
        ),
      ),
    );
  }
}

String nameHeading(String name) {
  String ans = '';
  List<String> tmp = name.split(' ');
  if (name == '') return '';
  if (tmp.length == 1) return tmp[0][0].toUpperCase();
  for (int i = 0; i < 2; i++) {
    ans += tmp[i][0].toUpperCase();
  }
  return ans;
}
Widget getCachedImage({required String imageUrl, double height = 24, double width = 24, required BuildContext context}) {
  String url = getDarkLightModeUrl(context: context, url: imageUrl);
  return CachedNetworkImage(
      imageUrl: checkEmpty(imageUrl) ? Constants.imagePlaceHolder : url,
      httpHeaders: crossOriginHeader,
      //fit: BoxFit.contain,
      fit: BoxFit.cover,
      height: height,
      width: width,
      // color:AppThemes.getTextIconColor() ,
      placeholder: (context, url) {
        return SizedBox(
          height: height > 9 ? height - 9 : height,
          width: width > 9 ? width - 9 : width,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(Theme.of(context).colorScheme.onPrimary),
            strokeWidth: 2,
          ),
        );
      },
      errorWidget: (context, url, error) {
        return RSVGIcon(
          color: AppThemes.getTextIconColor(),
          height: height,
          width: width,
          imageName: "image_load_faild",
          imagePath: "svg",
        );
      });
}