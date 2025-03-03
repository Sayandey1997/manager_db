import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/modules/home/dashboard/custom_popup_upload_query.dart';
import 'package:sql_manager/r_widget/r_button.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';
import 'package:sql_manager/util/utility.dart';

class NewDashboardAppbar extends StatefulWidget implements PreferredSizeWidget {

  final Function(bool isCreateTable)? onCreateTable;
  const NewDashboardAppbar({super.key, this.onCreateTable});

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
      color: ColorConstants.black0,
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
                        RContainer(
                          height: 31,
                          decoration: BoxDecoration(
                            color: ColorConstants.black23,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    RSVGIcon(
                                      imageName: "tabler_icon_search",
                                      imagePath: "svg",
                                      height: 24.0,
                                      width: 24.0,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0, right: 8.0, top:8.0, bottom: 8.0),
                                      child: Container(
                                        width: 2,
                                        height: double.infinity,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    RSVGIcon(
                                      imageName: "folder2",
                                      imagePath: "svg",
                                      height: 24.0,
                                      width: 24.0,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left:10.0),
                          child: RContainerButton(
                            text: "Add Table",
                            height: 31, // Adjust as needed
                            bgColor: ColorConstants.information0,
                            color: ColorConstants.white,
                            borderRadius: 4.0,
                            isIconSvg: true,
                            svgIconLeft: RSVGIcon(
                              imageName: "plus",
                              imagePath: "svg",
                              color: ColorConstants.white,
                              height: 22,
                              width: 22,
                            ),
                            textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                              fontWeight: FontWeight.w700,
                              color: ColorConstants.white,
                            ),
                            onPressed: () {
                              widget.onCreateTable!(true);
                            },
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


