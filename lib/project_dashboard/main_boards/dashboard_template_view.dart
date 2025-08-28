import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_bloc.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_event.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_state.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_project_card.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/delete_connection_custom_popup.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/project_dashboard/popup_list.dart';
import 'package:kuick_diagram/project_dashboard/shimmer/dashboard_shimmer.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

class DashboardTemplateView extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName)? onMenuTapped;
  final void Function()? onNewConnectionTap;
  final void Function(ConnectionData?)? onEditConnectionTap;

  const DashboardTemplateView(
      {super.key, this.onNewProjectTap, this.onMenuTapped, this.onNewConnectionTap, this.onEditConnectionTap});

  @override
  State<DashboardTemplateView> createState() => _DashboardTemplateViewState();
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
class _DashboardTemplateViewState extends State<DashboardTemplateView> {
  final ValueNotifier<ConnectionData?> selectedProjectNotifier = ValueNotifier(null);
  ProjectBloc? projectBloc;
  TextEditingController controller = TextEditingController();


  @override
  void initState() {
    super.initState();
    projectBloc = BlocProvider.of<ProjectBloc>(context);
    projectBloc!.add(GetConnectionEvent(params: {}));
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    const double cardSpacing = 30;
    const int cardsPerRow = 5;
    final double totalSpacing = cardSpacing * (cardsPerRow - 1);
    final double availableWidth = screenWidth - 260 - totalSpacing;
    final double cardWidth = availableWidth / cardsPerRow;
    final double cardHeight = cardWidth * 1.35;

    return ScrollConfiguration(
      behavior: MyCustomScrollBehavior(),
      child: SingleChildScrollView(
        child: BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, themeState) {
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: 30,
                    right: 30,
                    top:13
                  ),
                  child: Row(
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
                ),
                const SizedBox(
                  height: 15.0,
                ),
                BlocBuilder<ProjectBloc, ProjectState>(
                  buildWhen: (previous, current) => previous.connectionList != current.connectionList
                      || previous.connectLoading != current.connectLoading,
                  builder: (context, state) {
                    if(state.connectLoading==true) {
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: 8.0,
                          left: 30,
                          right: 30,
                        ),
                        child: DashboardShimmer(),
                      );
                    } else if(state.connectionList!=null && state.connectionList.isNotEmpty) {
                      return
                        (state.connectionList.isNotEmpty)
                            ?
                        SingleChildScrollView(
                          padding: const EdgeInsets.only(left: 30, right: 30),
                          child: Center(
                            child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: state.connectionList.length,
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: getCrossAxisCount(context), crossAxisSpacing: 12, mainAxisSpacing: 15, childAspectRatio: 0.77),
                                itemBuilder: (context, index) {
                                  bool firstInRow = index % getCrossAxisCount(context) == 0;
                                  ConnectionData project = state.connectionList[index];
                                  return state.connectionList.isNotEmpty
                                      ?
                                      BlocListener<ProjectBloc, ProjectState>(
                                        listenWhen: (previous, current) => previous.connectionTestErrorLoading != current.connectionTestErrorLoading&&
                                            current.connectionTestErrorLoading == false && project==selectedProjectNotifier.value,
                                        listener: (context, state) async {
                                          print("isError::");
                                          var inputData = selectedProjectNotifier.value!.toJson();
                                          await setHeadersData(xToken: {"inputData": inputData},connectionName: selectedProjectNotifier.value!.connectionName);
                                          Constants.connectionSlug = selectedProjectNotifier.value!.connectionName==null || selectedProjectNotifier.value!.connectionName==""?"connection_slug":selectedProjectNotifier.value!.connectionName??"connection_slug";
                                          CustomNavigationHelper.router.go( Uri(
                                              path: '/connection/${Constants.connectionSlug}'
                                          ).toString(),);
                                        },
                                        child: SizedBox(
                                          width: cardWidth,
                                          height: cardHeight,
                                        child: DashboardProjectCard(
                                        projectCardWidth: cardWidth,
                                        projectCardHeight: cardHeight,
                                        project: project,
                                        index: index,
                                        projectList: state.connectionList,
                                        popupMenuXposition: firstInRow ? 100 : 10,
                                        onTap: () async {
                                          selectedProjectNotifier.value=project;
                                          connectionTest(project.toJson());
                                        },
                                        onPopMenu: [
                                          for (int i = 0; i < NewConnectionPopupList.popupList.length; i++) ...[
                                            RContainer(
                                              paddingLeft: 21.0,
                                              paddingTop: 9.0,
                                              paddingBottom: 9.0,
                                              paddingRight: 21.0,
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: NewConnectionPopupList.popupList[i]["icon"],
                                                    imagePath: 'svg',
                                                    width: 18,
                                                    height: 18,
                                                    color: AppThemes.color9,
                                                  ),
                                                  const RContainer(width: 6.0),
                                                  RText(
                                                    maxLines: 1,
                                                    text: NewConnectionPopupList.popupList[i]["name"],
                                                    style: AppThemes.frontStyle12().copyWith(
                                                      color: AppThemes.color9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ],
                                        onPopMenuTap: [
                                          for (int i = 0; i <= NewConnectionPopupList.popupList.length; i++)
                                                () async {
                                              // print(i);
                                              if (NewConnectionPopupList.popupList[i]["id"].toString() == "0") {
                                                if(widget.onEditConnectionTap!=null){
                                                  widget.onEditConnectionTap!(project);
                                                }
                                              }
                                              else if (NewConnectionPopupList.popupList[i]["id"].toString() == "1") {
                                                showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      return DeleteConnectionCustomPopup(
                                                        onCancelTap: () {
                                                          CustomNavigationHelper.router.pop();
                                                        },
                                                        onDeleteTap: () async {
                                                          projectBloc!.add(DeleteConnectionEvent(connectionId: project.connectionId!));
                                                        },
                                                        index: i,
                                                        itemId: 1,

                                                      );
                                                    });
                                              }
                                            },
                                        ],
                                                                ),
                                                              ),
                                      )
                                      : Center(child: NoDataFounds());
                                }),
                          ),
                        )
                            : const Center(child: NoDataFounds());
                    }
                    else
                    {
                      return const Center(child: NoDataFounds());
                    }
                  },
                ),
              ],
            );
          }
        ),
      ),
    );
  }
  Future<void> connectionTest(Map<String, dynamic> inputData) async {
    projectBloc!.add(TestingConnectionEvent(connectionParams: inputData));
  }
}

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

///End

