import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/q_editor/helper/dottedBorder.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/features/theme/data.dart';

import '../../../../../../core/q_editor/helper/hoverbuilder.dart';
import '../../../../../../core/r_widgets/r_svgicon.dart';
import '../../file_upload/bloc/file_upload_bloc.dart';
import '../../file_upload/bloc/file_upload_state.dart';

class UploadImageContainer extends StatefulWidget {
  final String? imageUrl;
  final void Function()? onTap;
  const UploadImageContainer({super.key, this.imageUrl, this.onTap});

  @override
  State<UploadImageContainer> createState() => _UploadImageContainerState();
}

class _UploadImageContainerState extends State<UploadImageContainer> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: SizedBox(
        height: 78,
        width: 78,
        child: Center(
          child: !checkEmpty(widget.imageUrl)
              ? Container(
                  padding: const EdgeInsets.all(4.0),
                  width: 75,
                  height: 75,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4), // Match container radius
                    child: Stack(
                      children: [
                        CachedNetworkImage(
                          imageUrl: widget.imageUrl ?? '',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          placeholder: (context, url) => Container(
                            color: AppThemes.color3,
                            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                          ),
                          errorWidget: (context, url, error) => Center(
                            child: Icon(Icons.error, color: Colors.red),
                          ),
                        ),
                        if (isHover)
                          Container(
                            width: double.infinity,
                            height: double.infinity,
                            color: Colors.black.withValues(alpha: 0.4),
                          ),
                        if (isHover)
                          GestureDetector(
                            onTap: widget.onTap,
                            child: Align(
                              alignment: Alignment.center,
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isHover ? AppThemes.alertColor : AppThemes.color3, // Outer ash circle
                                ),
                                child: RSVGIcon(
                                  iconType: IconType.asset,
                                  removeImageColor: false,
                                  imageName: "delete",
                                  imagePath: "svg",
                                  height: 26.0,
                                  width: 26.0,
                                  color: AppThemes.backgroundColor,
                                ),
                                /*  child: SizedBox(
                                  width: 26,
                                  height: 26,
                                  child: SvgPicture.asset(
                                    'assets/images/svg/delete.svg',
                                    colorFilter: ColorFilter.mode(AppThemes.alertColor, BlendMode.srcIn),
                                    fit: QSvgIconConstant.boxFit,
                                    alignment: QSvgIconConstant.alignment,
                                    matchTextDirection: QSvgIconConstant.matchTextDirection,
                                    allowDrawingOutsideViewBox: QSvgIconConstant.allowDrawingOutsideViewBox,
                                    clipBehavior: QSvgIconConstant.clipBehavior,
                                  ),
                                ), */
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                )
              : CustomPaint(
                  painter: DottedBorderPainter(color: isHover ? AppThemes.fixColor3 : AppThemes.color9, borderWidth: 1.5),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      padding: const EdgeInsets.all(4.0),
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isHover ? AppThemes.fixColor3 : AppThemes.color3, // Outer ash circle
                      ),
                      child: RSVGIcon(
                        iconType: isHover
                            ? IconType.asset
                            : !checkEmpty(widget.imageUrl)
                                ? IconType.network
                                : IconType.asset,
                        removeImageColor: false,
                        imageName: isHover
                            ? "add"
                            : !checkEmpty(widget.imageUrl)
                                ? widget.imageUrl
                                : "favicon1",
                        imagePath: "svg",
                        height: 26.0,
                        width: 26.0,
                        color: isHover ? AppThemes.fixColor1 : AppThemes.color4,
                      ),
                      /* child: SizedBox(
                        width: 26,
                        height: 26,
                        child: SvgPicture.asset(
                          'assets/images/svg/add.svg',
                          colorFilter: ColorFilter.mode(isHover ? AppThemes.fixColor1 : AppThemes.color4, BlendMode.srcIn),
                          fit: QSvgIconConstant.boxFit,
                          alignment: QSvgIconConstant.alignment,
                          matchTextDirection: QSvgIconConstant.matchTextDirection,
                          allowDrawingOutsideViewBox: QSvgIconConstant.allowDrawingOutsideViewBox,
                          clipBehavior: QSvgIconConstant.clipBehavior,
                        ),
                      ), */
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

Widget getFileUploadUI({
  String? label,
  VoidCallback? onTap,
  String? logo,
  String? fav,
  String? labelText,
  Function(String? logoUrl, String? favUrl)? onUpdateUrls,
  void Function()? onDeleteTap,
}) {
  return BlocBuilder<FileUploadBloc, FileUploadState>(
    builder: (context, state) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (onUpdateUrls != null) {
          onUpdateUrls(state.logoUrl, state.favUrl);
        }
      });
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Align(
          //   alignment: Alignment.centerLeft,
          //   child: RText(
          //     marginBottom: 6,
          //     text: label ?? '',
          //     style: AppThemes.frontStyle14(),
          //   ),
          // ),
          RContainer(
            height: 78,
            width: 305,
            child: Row(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                  onTap: onTap,
                  child: UploadImageContainer(
                    imageUrl: label.toString().toLowerCase() == "favicon" ? state.favUrl ?? fav : state.logoUrl ?? logo,
                    onTap: onDeleteTap,
                  ),
                ),
                Align(
                  child: Container(
                    padding: EdgeInsets.only(top: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        HoverBuilder(builder: (isHover) {
                          return RichText(
                            text: TextSpan(
                              children: <TextSpan>[
                                TextSpan(
                                  text: label.toString().toLowerCase() == "logo"
                                      ? (!checkEmpty(state.logoUrl) || !checkEmpty(logo) ? 'Replace your logo here' : 'Upload your logo here')
                                      : label.toString().toLowerCase() == "favicon"
                                          ? (!checkEmpty(state.favUrl) || !checkEmpty(logo) ? 'Replace your favicon here' : 'Upload your favicon here')
                                          : label.toString().toLowerCase() == "image"
                                              ? (!checkEmpty(state.logoUrl) || !checkEmpty(logo) ? 'Replace your image here' : 'Upload your image here')
                                              : 'Upload your file here',
                                  style: AppThemes.frontStyle14().copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: isHover ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                    decoration: isHover ? TextDecoration.underline : null,
                                    decorationColor: AppThemes.appColor,
                                  ),
                                  recognizer: TapGestureRecognizer()..onTap = onTap,
                                ),
                              ],
                            ),
                          );
                        }),
                        RichText(
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: '400 x 400 px min, 4MB max',
                                style: AppThemes.frontStyle12().copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AppThemes.color8,
                                ),
                              ),
                            ],
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: 'Allowed file type: jpg, jpeg, png',
                                style: AppThemes.frontStyle12().copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AppThemes.color8,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}


/* 
Widget getFileUploadUI(String? imageUrl,void Function()? onTap) {
  return RContainer(
    height: 75,
    width: 305,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(
          onTap:onTap,// _onFileUpload,
          child: UploadImageContainer(
            imageUrl: imageUrl,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Container(
            padding: const EdgeInsets.only(top: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                HoverBuilder(builder: (isHovered) {
                  return InkWell(
                    onTap:onTap,// _onFileUpload,
                    child: Container(
                      height: 20,
                      padding: const EdgeInsets.only(bottom: 2),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isHovered ? AppThemes.blueHoverColor : Colors.transparent,
                            width: 1,
                          ),
                        ),
                      ),
                      child: RText(
                        text: 'Upload your image here',
                        style: AppThemes.frontStyle14().copyWith(
                          fontWeight: FontWeight.w500,
                          color: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 4),
                RText(
                  text: '100 x 100 px minimum',
                  style: AppThemes.frontStyle12().copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppThemes.color8,
                  ),
                ),
                const SizedBox(height: 2),
                RText(
                  text: 'Allowed file type: jpeg, png, svg',
                  style: AppThemes.frontStyle12().copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppThemes.color8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
} */