import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


Widget createProjectSectionItem(String itemIndex, String name,bool isActive,bool isDone) {
    return SizedBox(
      // width: 170,
      height: 47,
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:isDone||isActive ? AppThemes.fixColor3 : AppThemes.color1,
            radius: 20.5,
            child: isDone
                ? RSVGIcon(
                    imageName: 'checkmark_2',
                    imagePath: 'svg',
                    color: AppThemes.fixColor1,
                  )
                : Text(
                    itemIndex,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isActive ? AppThemes.fixColor1 : AppThemes.color8,
                      fontSize: 12,
                    ),
                  ),
          ),
          SizedBox(
            width: 10,
          ),
          RText(
           text:name,
            style: AppThemes.frontStyle14(
              color: isActive ? AppThemes.errorColor : AppThemes.color8,
            ),
            color:  isActive ? AppThemes.getIconColor() : AppThemes.getShadowColor(),
          )
        ],
      ),
    );
  }