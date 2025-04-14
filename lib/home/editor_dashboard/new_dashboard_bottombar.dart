import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_text.dart';



class NewDashboardBottombar extends StatefulWidget implements PreferredSizeWidget {
  const NewDashboardBottombar({super.key});

  @override
  State<NewDashboardBottombar> createState() => _NewDashboardBottombarState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _NewDashboardBottombarState extends State<NewDashboardBottombar> {

  ScrollController appBarController1= ScrollController();
  @override
  void initState() {
    super.initState();

  }

  @override
  void dispose(){
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      shadowColor: Theme.of(context).colorScheme.shadow,
      color: AppThemes.commonTabIndicatorColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                controller: appBarController1,
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  height: 30,
                  child: Row(
                    children: [
                      SizedBox(width: 12,),
                      RText(text: "data 1", style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: ColorConstants.white
                      )),
                      SizedBox(width: 12,),
                      RText(text: "data 2", style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: ColorConstants.white
                      )),
                      SizedBox(width: 12,),
                      RText(text: "data 3", style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: ColorConstants.white
                      )),
                      SizedBox(width: 12,),
                      RText(text: "data 4", style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: ColorConstants.white
                      )),
                      SizedBox(width: 12,),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}


