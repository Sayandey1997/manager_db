import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';


class WorkspaceProjectItem {
  final String name;
  final bool isLast;
  
  WorkspaceProjectItem({required this.name, required this.isLast});
}

Widget workSpaceProjectItem(String name, bool isLast) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        height: 93,
        width: 93,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: ColorConstants.information0,
        ),
        child: Align(
          alignment: Alignment.center,
          child: isLast
              ? RSVGIcon(
                  imageName: 'plus_icon',
                  imagePath: 'SVG',
                  height: 14,
                  width: 14,
                  color: ColorConstants.white,
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl:
                        "https://images.pexels.com/photos/64221/flower-sunflower-karnataka-india-64221.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
                    width: 93.0,
                    height: 93.0,
                    fit: BoxFit.cover,
                  ),
                ),
        ),
      ),
      const SizedBox(height: 15), 
      SizedBox(
        child: Text(
          name,
          style: TextStyle(
            color: AppThemes.getIconColor(),
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
      ),
    ],
  );
}