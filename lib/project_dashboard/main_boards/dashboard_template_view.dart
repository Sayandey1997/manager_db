import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_bloc.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_event.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_state.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/connection_creation/create_new_connection.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_project_card.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/project_dashboard/shimmer/dashboard_shimmer.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_dropdown.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class DashboardTemplateView extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName)? onMenuTapped;
  final void Function()? onNewConnectionTap;

  const DashboardTemplateView(
      {super.key, this.onNewProjectTap, this.onMenuTapped, this.onNewConnectionTap});

  @override
  State<DashboardTemplateView> createState() => _DashboardTemplateViewState();
}

class _DashboardTemplateViewState extends State<DashboardTemplateView>
    with TickerProviderStateMixin {
  var controller = TextEditingController();
  var flag = 0;
  List<String> filterList = ["All", "Free", "Premium"];
  ProjectBloc? projectBloc;

  @override
  void initState() {
    super.initState();
    projectBloc = BlocProvider.of<ProjectBloc>(context);
    projectBloc!.add(GetConnectionEvent(params: {}));
    Constants.connectionSlug = Constants.workspaceConnection["inputData"]["user"];
    print("connectionSlug>>>${Constants.connectionSlug}");
  }
  int getCrossAxisCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    if (width < 575) {
      return 1; // Mobile
    } else if (width < 1300) {
      return 3; // Tablet
    } else if (width < 1920) {
      return 4; // Desktop
    } else {
      return 5;
    }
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
                                  text: "My Connections",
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
                                    HoverBuilder(
                                      builder: (isHovered) {
                                        return RContainerButton(
                                          text: "New Connection",
                                          height: 31, // Adjust as needed
                                          bgColor:  isHovered? AppThemes.blueHoverColor : AppThemes.fixColor3,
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
                                            print("New Connection");
                                            if(widget.onNewConnectionTap!=null){
                                              widget.onNewConnectionTap!();
                                            }
                                            },

                                        );
                                      }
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
                  BlocBuilder<ProjectBloc, ProjectState>(
                    buildWhen: (previous, current) => previous.connectionList != current.connectionList
                        || previous.connectLoading != current.connectLoading,
                      builder: (context, projectState) {
                      if(projectState.connectLoading==true) {
                        return DashboardShimmer();
                      }
                      else if(projectState.connectLoading==false && projectState.connectionList!=null && projectState.connectionList.isNotEmpty) {
                        var connectionList = projectState.connectionList;
                        return SizedBox(
                            child:GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: connectionList.length,
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: getCrossAxisCount(context), crossAxisSpacing: 12, mainAxisSpacing: 15, childAspectRatio: 0.77),
                                itemBuilder: (context, index) {
                                  bool firstInRow = index % getCrossAxisCount(context) == 0;
                                  ConnectionData project = connectionList[index];
                                  return SizedBox(
                                    width: cardWidth,
                                    height: cardHeight,
                                    child: DashboardProjectCard(
                                      projectCardWidth: cardWidth,
                                      projectCardHeight: cardHeight,
                                      project: project,
                                      index: index,
                                      projectList: connectionList,
                                      popupMenuXposition: firstInRow ? 155 : 10,
                                      onTap: () async {
                                        var token = (await HiveDBService().hiveGetString("X-DB-Credentials")) ?? '';
                                        if(token==''){
                                          await setHeadersData(xToken:Constants.workspaceConnection);
                                        }
                                        Constants.connectionSlug = Constants.workspaceConnection["inputData"]["user"];
                                        CustomNavigationHelper.router.go( Uri(
                                            path: '/connection/${Constants.connectionSlug}'
                                        ).toString(),);
                                      },
                                      onPopMenu: [],
                                      onPopMenuTap: [],
                                    ),
                                  );
                                })
                        );
                      }else{
                        return Padding(
                          padding: const EdgeInsets.only(top:200.0),
                          child: Center(child: NoDataFounds(color: AppThemes.color8,)),
                        );
                      }

                    }
                  ),
                ],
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
class NoDataFounds extends StatelessWidget {
  final double height;
  final double width;
  final Color? color;
  const NoDataFounds({super.key, this.height=154, this.width=231, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(child: Column(
      children: [
        RSVGIcon(imageName: "no_data_found1", imagePath: "svg",height:height,width:width),
      ],
    ));
  }
}