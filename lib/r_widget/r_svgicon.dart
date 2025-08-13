import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kuick_diagram/Common/helper/widget_converter.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/r_widget/r_image.dart';
enum IconType{asset, network, file}
enum ImageType{svg, png,jpeg}

class RSVGIcon extends StatelessWidget {
  final String? imageName;
  final ImageType? imageType;
  final String? imagePath;
  final double? width;
  final double? height;
  final Color? color;
  final BoxFit boxFit;
  final Alignment alignment;
  final bool matchTextDirection;
  final bool allowDrawingOutsideViewBox;
  final BlendMode colorBlendMode;
  final Clip clipBehavior;
  final IconType iconType;
  final bool removeImageColor;

  const RSVGIcon({super.key,
    required this.imageName,
    required this.imagePath,
    this.imageType=ImageType.svg,
    this.width,
    this.removeImageColor = false,
    this.height,
    this.color,
    this.boxFit = QSvgIconConstant.boxFit,
    this.alignment = QSvgIconConstant.alignment,
    this.matchTextDirection = QSvgIconConstant.matchTextDirection,
    this.allowDrawingOutsideViewBox = QSvgIconConstant.allowDrawingOutsideViewBox,
    this.colorBlendMode = QSvgIconConstant.colorBlendMode,
    this.clipBehavior = QSvgIconConstant.clipBehavior,
    this.iconType = IconType.asset
  });

  @override
  Widget build(BuildContext context) {
    String url=getDarkLightModeUrl(context: context,url:imageName);
    return Visibility(
      //visible: iconType==IconType.asset,
      visible: getIconType(url: url, iconType: iconType) == IconType.asset,
      replacement:RImageNetwork(url: url,
        fit: boxFit,
        color: color,
        alignment: alignment,
        width: width,
        height: height,
      ),
      child:imageType==ImageType.jpeg?
      Image.asset(
        'assets/$imagePath/$imageName.jpg',
        width: width,
        height: height,
        color: color,
        fit: boxFit,
      ):
      imageType==ImageType.png?
      Image.asset(
        'assets/$imagePath/$imageName.png',
        width: width,
        height: height,
        color: color,
        fit: boxFit,
      ):
      imageName!=null && imageName!=""?SvgPicture.asset(
        'assets/$imagePath/$imageName.svg',
        width: width,
        height: height,
        color: color,
        fit: boxFit,
        alignment: alignment,
        matchTextDirection: matchTextDirection,
        allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
        colorBlendMode: colorBlendMode,
        clipBehavior: clipBehavior,
      ):Container(
        width: width,
        height: height,
      ),
    );
  }
}

