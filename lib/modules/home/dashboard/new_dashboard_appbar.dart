import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/dashboard/custom_popup_upload_query.dart';
import 'package:sql_manager/r_widget/r_button.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';
import 'package:sql_manager/util/utility.dart';

class NewDashboardAppbar extends StatefulWidget implements PreferredSizeWidget {


  const NewDashboardAppbar({super.key,});

  @override
  State<NewDashboardAppbar> createState() => _NewDashboardAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _NewDashboardAppbarState extends State<NewDashboardAppbar> {

  ScrollController appBarController1= ScrollController();
  ScrollController appBarController2= ScrollController();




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
      elevation: 1.5,
      shadowColor: ColorConstants.shadow,
      color: ColorConstants.black11,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                controller: appBarController1,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    RContainer(
                        marginLeft: 18,
                        marginRight: 21,
                        child: RSVGIcon(
                          imageName: "icon_home",
                          imagePath: "svg",
                          height: 24.0,
                          width: 24.0,
                        )),
                    RText(text: "Database Manager", style: TextStyleTypography.typoBoldStyle16.copyWith(fontStyle: FontStyle.italic), color: ColorConstants.white),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            flex: 6,
            child: SizedBox(
              height: 60.0,
              child: Align(
                alignment: Alignment.centerRight,
                child: ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: SingleChildScrollView(
                    controller: appBarController2,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: (){
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return CustomPopupUploadQuery(
                                  onTap: (value) {

                                  },
                                );
                              },
                            );
                          },
                          child: RContainer(
                            paddingTop: 5,
                            paddingBottom: 5,
                            paddingLeft: 10,
                            paddingRight: 10,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: ColorConstants.black0,
                            ),
                            child: Row(
                              children: [
                                RSVGIcon(
                                  imageName: "upload",
                                  imagePath: "svg",
                                  height: 24.0,
                                  width: 24.0,
                                ),
                                SizedBox(width: 7),
                                RText(text: "Upload", style:
                                  TextStyleTypography.typoNormalStyle12.copyWith(fontStyle: FontStyle.italic,color: ColorConstants.white8,
                                      fontWeight: FontWeight.w400,fontSize: 12),),
                              ],
                            ),
                          ),
                        ),


                        const SizedBox(
                          width: 20.0,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )

        ],
      ),
    );
  }

}


