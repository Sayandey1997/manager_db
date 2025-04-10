import 'package:flutter/material.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';


class UploadImageContainer extends StatefulWidget {
  const UploadImageContainer({super.key});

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
        height: isHover ? 80 : 78,
        width: 78,
        child: Center(
          child: RSVGIcon(
            //removeImageColor: true,
            imageName: isHover
                ? "upload_logo" 
                : (AppThemes.getIconColor() != const Color(0xFFFFFFFF)
                    ? "upload_photo_light"
                    : "upload_photo"),
            imagePath: "SVG",
            height: 78.0,
            width: 78.0,
            color: AppThemes.getIconColor(),
          ),
        ),
      ),
    );
  }
}
