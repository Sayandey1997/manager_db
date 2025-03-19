import 'package:flutter/material.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';


class SvgIconContainer extends StatelessWidget {
  final String? imageName;
  final String? imagePath;
  final double? height;
  final double? width;

  const SvgIconContainer({
    super.key,
    required this.imageName,
    required this.imagePath,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    // final double cardWidth = MediaQuery.sizeOf(context).width / 4.33 < 247.5
    //     ? 247.5
    //     : MediaQuery.sizeOf(context).width / 4.33;
    final int rowItemCount = (MediaQuery.sizeOf(context).width - 260) < 550
        ? 1
        : (MediaQuery.sizeOf(context).width - 260) < 850
            ? 2
            : 3;

    final double cardWidth = rowItemCount == 3
        ? (MediaQuery.sizeOf(context).width - 260) / 3.58
        : rowItemCount == 2
            ? (MediaQuery.sizeOf(context).width - 260) / 2.3
            : (MediaQuery.sizeOf(context).width - 260) / 1.2;
    final double cardHeight = cardWidth / 1.1;
    return CircleAvatar(
      // radius: (cardWidth) / (13.2 * 2),
      radius: (cardWidth) / (13.2 * 2) < 7 ? 7 : (cardWidth) / (13.2 * 2),
      backgroundColor: AppThemes.getDividerColor(),
      child: RSVGIcon(
        imageName: imageName,
        imagePath: imagePath,
        color: AppThemes.getIconColor(),
        height: height,
        width: width,
        boxFit: BoxFit.cover,
      ),
    );
  }
}
