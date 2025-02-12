import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_text.dart';


enum IconType{asset, network, file}

class RSVGIcon extends StatelessWidget {
  final String? imageName;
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

  const RSVGIcon({super.key,
    required this.imageName,
    required this.imagePath,
    this.width,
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
    return Visibility(
      visible: iconType==IconType.asset,
      replacement:CachedNetworkImage(
        imageUrl:  imageName??"",
        httpHeaders: crossOriginHeader,
        fit: boxFit ,
        color: color,
        alignment: alignment,
        matchTextDirection: matchTextDirection,
        errorWidget: (context,error,e){
          return RText(text:  imageName??"",maxLines: 1, style: TextStyleTypography.typoNormalStyle12, color: ColorConstants.white);
        },),
      child: imageName!=null && imageName!=""?SvgPicture.asset(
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
