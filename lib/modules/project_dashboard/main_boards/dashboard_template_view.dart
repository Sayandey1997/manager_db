import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/editor_dashboard/new_dashboard.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/modules/project_dashboard/main_boards/dashboard_project_card.dart';
import 'package:sql_manager/modules/project_dashboard/popup_list.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_dropdown.dart';
import 'package:sql_manager/r_widget/r_popupmenubutton.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_tabbar.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class DashboardTemplateView extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName)? onMenuTapped;

  const DashboardTemplateView(
      {super.key, this.onNewProjectTap, this.onMenuTapped});

  @override
  State<DashboardTemplateView> createState() => _DashboardTemplateViewState();
}

class _DashboardTemplateViewState extends State<DashboardTemplateView>
    with TickerProviderStateMixin {
  var controller = TextEditingController();
  var flag = 0;
  List<String> filterList = ["All", "Free", "Premium"];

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
    final double cardHeight = cardWidth / 1.11;

    return ScrollConfiguration(
      behavior: MyCustomScrollBehavior(),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: 8.0,
            left: (MediaQuery.sizeOf(context).width) / (30),
            right: (MediaQuery.sizeOf(context).width) / (30),
          ),
          child: Visibility(
            visible: true,//widget.project!.isEmpty,
            replacement: ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 4,
                          child: ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  RText(
                                    text: "My Diagrams",
                                    style: AppThemes.frontStyle18().copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Theme.of(context).colorScheme.onPrimary,
                                    ),
                                  )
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
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      RDropdown(
                                        isDashboard: true,
                                        activeColor: Colors.transparent,
                                        menuItemColor:
                                        AppThemes.getDividerColor(),
                                        height: Constants.widgetHeight,
                                        width: 110,
                                        itemHeight: 24,
                                        bgColor: Colors.transparent,
                                        defaultTextColor:
                                        AppThemes.getIconColor(),
                                        hint: "Sort By",
                                        hintPadding: const EdgeInsets.only(
                                            left: 14,
                                            top: 0,
                                            right: 4,
                                            bottom: 0),
                                        style: TextStyleTypography
                                            .typoSemiBoldStyle14
                                            .copyWith(
                                          color: ColorConstants.white,
                                        ),
                                        itemTextStyle: TextStyle(fontSize: 12),
                                        selectedValue: filterList[0],
                                        items: filterList,
                                        icon: RSVGIcon(
                                          imageName: "down_arrow",
                                          imagePath: "svg",
                                          height: 24,
                                          width: 24,
                                          color: AppThemes.getIconColor(),
                                        ),
                                        expandIcon: RSVGIcon(
                                          imageName: "direction_up",
                                          imagePath: "svg",
                                          height: 24,
                                          width: 24,
                                          color: AppThemes.getIconColor(),
                                        ),
                                        itemAsString: (item) => item,
                                        onChanged: (value) {},
                                      ),
                                      SizedBox(width: 10,),
                                      RContainerButton(
                                        text: "New Diagram",
                                        height: 31, // Adjust as needed
                                        bgColor:  AppThemes.commonTableButtonColor,
                                        borderRadius: 4.0,
                                        isIconSvg: false,
                                        svgIconLeft: Padding(
                                          padding: const EdgeInsets.only(left:5.0),
                                          child: RSVGIcon(
                                            imageName: "contact_plus",
                                            imagePath: "svg",
                                            color:Theme.of(context).colorScheme.onPrimary,
                                            height: 15,
                                            width: 15,
                                          ),
                                        ),
                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: ColorConstants.white
                                        ),
                                        onPressed: () {

                                        },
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
                    const SizedBox(
                      height: 15.0,
                    ),
                  ],
                ),
              ),
            ),
            child: ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 4,
                          child: ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  RText(
                                    text: "My Diagrams",
                                    style: AppThemes.frontStyle18().copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Theme.of(context).colorScheme.onPrimary,
                                    ),
                                  )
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
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      RDropdown(
                                        isDashboard: true,
                                        activeColor: Colors.transparent,
                                        menuItemColor:
                                        AppThemes.getDividerColor(),
                                        height: Constants.widgetHeight,
                                        width: 110,
                                        itemHeight: 24,
                                        bgColor: Colors.transparent,
                                        defaultTextColor:
                                        AppThemes.getIconColor(),
                                        hint: "Sort By",
                                        hintPadding: const EdgeInsets.only(
                                            left: 14,
                                            top: 0,
                                            right: 4,
                                            bottom: 0),
                                        style: TextStyleTypography
                                            .typoSemiBoldStyle14
                                            .copyWith(
                                          color: ColorConstants.white,
                                        ),
                                        itemTextStyle: TextStyle(fontSize: 12),
                                        selectedValue: filterList[0],
                                        items: filterList,
                                        icon: RSVGIcon(
                                          imageName: "down_arrow",
                                          imagePath: "svg",
                                          height: 24,
                                          width: 24,
                                          color: AppThemes.getIconColor(),
                                        ),
                                        expandIcon: RSVGIcon(
                                          imageName: "direction_up",
                                          imagePath: "svg",
                                          height: 24,
                                          width: 24,
                                          color: AppThemes.getIconColor(),
                                        ),
                                        itemAsString: (item) => item,
                                        onChanged: (value) {},
                                      ),
                                      SizedBox(width: 10,),
                                      RContainerButton(
                                        text: "New Diagram",
                                        height: 31, // Adjust as needed
                                        bgColor:  AppThemes.commonTableButtonColor,
                                        borderRadius: 4.0,
                                        isIconSvg: false,
                                        svgIconLeft: Padding(
                                          padding: const EdgeInsets.only(left:5.0),
                                          child: RSVGIcon(
                                            imageName: "contact_plus",
                                            imagePath: "svg",
                                            color:Theme.of(context).colorScheme.onPrimary,
                                            height: 15,
                                            width: 15,
                                          ),
                                        ),
                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: ColorConstants.white
                                        ),
                                        onPressed: () {

                                        },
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
                    const SizedBox(
                      height: 15.0,
                    ),
                    SizedBox(
                      // height: (MediaQuery.sizeOf(context).height - 260)
                      //     .clamp(0.0, double.infinity),
                      child: GridView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: 10,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: rowItemCount,
                          crossAxisSpacing: 30,
                          mainAxisSpacing: 30,
                          childAspectRatio: 1.12,
                        ),
                        itemBuilder: (context, index) => DashboardProjectCard(
                          projectCardWidth: cardWidth,
                          projectCardHeight: cardHeight,
                          //project: widget.project![index],
                          index: index,
                          //projectList: widget.project!,
                          //projectBloc: projectBloc,
                          popUpMenuButton: _buildPopupMenuButton(
                              context,
                              //widget.project![index],
                              index,
                              //projectBloc,
                              widget.onMenuTapped),
                          onTap: (){
                            CustomNavigationHelper.router.go(
                              '${CustomNavigationHelper.diagramEditorPath}/diagramid',
                              extra: {
                                'id': "12",
                              }
                            );
                           /* Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => NewDashboard()),
                            );*/
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }



  Widget _buildPopupMenuButton(
      BuildContext context,
      int index,
      void Function(String menuName)? onMenuTapped) {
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
    // final double cardHeight = cardWidth / 1.11;
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: RSVGIcon(
        color: AppThemes.getTabTextColor(),
        imageName: 'horizontal_menu',
        imagePath: 'svg',
        width: (cardWidth) / (12.5),
        height: (cardWidth) / (50),
      ),
    );


    /*RPopupMenuButton(
      backgroundColor: AppThemes.getDividerColor(),
      tooltip: "",
      clipBehavior: Clip.none,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: RSVGIcon(
          color: AppThemes.getTabTextColor(),
          imageName: 'horizontal_menu',
          imagePath: 'svg',
          width: (cardWidth) / (12.5),
          height: (cardWidth) / (50),
        ),
      ),
      onTap: [
        for (int i = 0; i <= NewProjectPopupList.popupList.length; i++)
          () async {
            if (i == 0) {
              onMenuTapped!(NewProjectPopupList.popupList[0]["name"]);
            } else if (i == 1) {
              onMenuTapped!(NewProjectPopupList.popupList[1]["name"]);
            } else if (i == 2) {
              onMenuTapped!(NewProjectPopupList.popupList[2]["name"]);
            } else if (i == 3) {
              onMenuTapped!(NewProjectPopupList.popupList[3]["name"]);
            } else if (i == 4) {
              onMenuTapped!(NewProjectPopupList.popupList[4]["name"]);
            } else if (i == 5) {
              onMenuTapped!(NewProjectPopupList.popupList[5]["name"]);
            } else if (i == 6) {
              onMenuTapped!(NewProjectPopupList.popupList[6]["name"]);
            }
            else if (i == 7) {}
            else if (i == 8) {}
            else if (i == 9) {}

          },
      ],
      children: [
        for (int i = 0; i < NewProjectPopupList.popupList.length; i++) ...[
          RContainer(
            paddingLeft: 15.0,
            //paddingTop: 5.0,
            paddingRight: 15.0,
            child: Row(
              children: [
                *//*RSVGIcon(
                  imageName: NewProjectPopupList.popupList[i]["icon"],
                  imagePath: NewProjectPopupList.popupList[i]["path"],
                  width: NewProjectPopupList.popupList[i]["width"],
                  height: NewProjectPopupList.popupList[i]["height"],
                  color: Colors.white,
                ),
                const SizedBox(
                  width: 7.0,
                ),*//*
                RText(
                  maxLines: 1,
                  text: NewProjectPopupList.popupList[i]["name"],
                  style: AppThemes.frontStyle12().copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          )
        ],
        // QText(text: "Item $i", padding: 10),
      ],
    );*/
  }


}


///End
