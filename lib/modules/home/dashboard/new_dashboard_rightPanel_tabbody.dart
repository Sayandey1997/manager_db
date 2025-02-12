import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class NewDashboardRightPanelTabBody extends StatefulWidget {
  const NewDashboardRightPanelTabBody({super.key});

  @override
  State<NewDashboardRightPanelTabBody> createState() => _NewDashboardRightPanelTabBodyState();
}

class _NewDashboardRightPanelTabBodyState extends State<NewDashboardRightPanelTabBody> {


  @override
  void initState() {
    super.initState();
  }
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top:200.0, bottom: 200.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            RText(text: "No logs. Hit refresh.", style: TextStyleTypography.typoNormalStyle14.copyWith(color: ColorConstants.white12, fontWeight: FontWeight.w500,fontSize: 14),),
            SizedBox(height: 15,),
            RContainer(
              height: 34,
              decoration: BoxDecoration(
                  color: ColorConstants.black23,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: ColorConstants.black25, width: 1)
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RSVGIcon(
                      imageName: "icon_reload",
                      imagePath: "svg",
                      height: 24.0,
                      width: 24.0,
                      color: ColorConstants.white12,
                    ),
                    SizedBox(width: 8.0,),
                    RText(text: "Refresh.", style: TextStyleTypography.typoNormalStyle14.copyWith(color: ColorConstants.white, fontWeight: FontWeight.w500,fontSize: 14),),

                  ],),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
