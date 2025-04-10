import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sql_manager/Common/helper/widget_converter.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';

class RImageNetwork extends StatefulWidget {
  final String url;
  final String? bgUrl;
  final BoxFit fit;
  final Alignment? alignment;
  final ImageType errorStaticImageType;
  final String errorStaticImagePath;
  final String errorStaticImageName;
  final BoxFit? errorBoxFit;
  final double? height;
  final double? width;
  final Color? color;
  const RImageNetwork({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.color,
    this.bgUrl,
    this.alignment,
    this.fit = BoxFit.cover,
    this.errorStaticImageType=ImageType.svg,
    this.errorStaticImagePath="svg",
    this.errorStaticImageName="image_load_faild",
    this.errorBoxFit
  });

  @override
  State<RImageNetwork> createState() => _RImageNetworkState();
}

class _RImageNetworkState extends State<RImageNetwork> {
  @override
  Widget build(BuildContext context) {
    String url=getDarkLightModeUrl(context: context,url:widget.bgUrl??widget.url);
    return buildImageNetwork(url:url);
  }
  Widget buildImageNetwork({required String url}) {
    return Container(
        height: widget.height,
        width: widget.width,
        alignment: widget.alignment,
        child: isSvgImage(url) ? SvgPicture.network(
          url,
          fit: widget.fit,
          // headers: crossOriginHeader,
          placeholderBuilder: (BuildContext context) =>  const Center(child: SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(strokeWidth: 2,),
          ),),
          colorFilter: widget.color!=null?ColorFilter.mode(widget.color!, BlendMode.srcIn):null,
        ):
        CachedNetworkImage(
            imageUrl:url,
            httpHeaders: crossOriginHeader,
            fit: widget.fit,
            color: widget.color,
            errorWidget: (context, url, error) {
              return widget.errorStaticImageType==ImageType.svg?RSVGIcon(
                  boxFit: widget.errorBoxFit??QSvgIconConstant.boxFit,
                  imageType: ImageType.svg,
                  height: 100,
                  width: 100,
                  imageName: widget.errorStaticImageName, imagePath:widget.errorStaticImagePath):
              widget.errorStaticImageType==ImageType.png?
              RSVGIcon(
                  boxFit: widget.errorBoxFit??QSvgIconConstant.boxFit,
                  imageType: ImageType.png,
                  height: widget.height,
                  width: widget.width,
                  imageName: widget.errorStaticImageName, imagePath: widget.errorStaticImagePath
              ):
              RSVGIcon(
                  boxFit: widget.errorBoxFit??QSvgIconConstant.boxFit,
                  imageType: ImageType.svg,
                  height: 100,
                  width: 100,
                  imageName: "image_load_faild", imagePath: "svg"
              );
            }
        )
    );
  }
}
