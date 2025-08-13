import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/extensions/extensions.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/shimmer/dashboard_shimmer.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectEvent.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_project_card.dart';
import 'package:kuick_diagram/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:kuick_diagram/home_screen_main/view/template/custom_popup_project.dart';
import 'package:kuick_diagram/home_screen_main/view/template/trash_custom_popup.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/project_dashboard/popup_list.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class MyDesignFileView extends StatefulWidget {
  final void Function(String menuName, String menuId, Project project)? onMenuTapped;
  final int tabIndex;
  const MyDesignFileView({super.key, this.onMenuTapped, required this.tabIndex});

  @override
  State<MyDesignFileView> createState() => _MyDesignFileViewState();
}

class _MyDesignFileViewState extends State<MyDesignFileView> {
  TextEditingController controller = TextEditingController();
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
  void initState() {
    // callBloc();
    super.initState();
  }

  callBloc() async {
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    if (!mounted) return;
    // context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    print('object:::::::::::::::Object');
    final double screenWidth = MediaQuery.of(context).size.width;
    const double cardSpacing = 30;
    const int cardsPerRow = 5;
    final double totalSpacing = cardSpacing * (cardsPerRow - 1);
    final double availableWidth = screenWidth - 260 - totalSpacing;
    final double cardWidth = availableWidth / cardsPerRow;
    final double cardHeight = cardWidth * 1.35;

    return BlocBuilder<DashboardOperationsBloc, DashboardOperationsState>(
      builder: (context, state) {
        if (state.dashboardLoading) {
          return Center(
            child: DashboardShimmer(),
          );

        } else if (state.allProjectList.isNotEmpty)
        {
          return
          (state.allProjectList.isNotEmpty)
              ?
          SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  child: Center(
                    child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.allProjectList.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: getCrossAxisCount(context), crossAxisSpacing: 12, mainAxisSpacing: 15, childAspectRatio: 0.77),
                        itemBuilder: (context, index) {
                          bool firstInRow = index % getCrossAxisCount(context) == 0||index % getCrossAxisCount(context) == 1;
                          Project project = state.allProjectList[index];
                          return state.allProjectList.isNotEmpty
                              ? SizedBox(
                                  width: cardWidth,
                                  height: cardHeight,
                                  child: DashboardProjectCard(
                                    projectCardWidth: cardWidth,
                                    projectCardHeight: cardHeight,
                                    project: project,
                                    index: index,
                                    projectList: state.allProjectList,
                                    popupMenuXposition: firstInRow ? 155 : 10,
                                    onTap: () => onMyDesignTemplateClick(project, context),
                                    onPopMenu: [
                                      for (int i = 0; i < NewProjectPopupList.popupList.length; i++) ...[
                                        RContainer(
                                          paddingLeft: 21.0,
                                          paddingTop: 9.0,
                                          paddingBottom: 9.0,
                                          paddingRight: 21.0,
                                          child: Row(
                                            children: [
                                              RSVGIcon(
                                                imageName: NewProjectPopupList.popupList[i]["icon"],
                                                imagePath: 'svg',
                                                width: 18,
                                                height: 18,
                                                color: AppThemes.color9,
                                              ),
                                              const RContainer(width: 6.0),
                                              RText(
                                                maxLines: 1,
                                                text: NewProjectPopupList.popupList[i]["name"],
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
                                      for (int i = 0; i <= NewProjectPopupList.popupList.length; i++)
                                        () async {
                                          // print(i);
                                          if (NewProjectPopupList.popupList[i]["id"].toString() == "7") {
                                            showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return TrashCustomPopup(
                                                    onCancelTap: () {
                                                      CustomNavigationHelper.router.pop();
                                                    },
                                                    onDeleteTap: () async {
                                                      CustomNavigationHelper.router.pop();
                                                      // BlocProvider.of<GetProjectBloc>(context).add(DeleteItemEvent(project.cmsProjectId!, index, "d"));
                                                      final bloc = context.read<DashboardOperationsBloc>();
                                                      String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
                                                      // bloc.add(DeleteFromAllProjectEvent(widget.itemId, widget.index, 'dp', workSpaceId.toInt ?? 0));
                                                      //   CustomNavigationHelper.router.pop();
                                                      // bloc.add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
                                                      bloc.add(DeleteFromAllProjectEvent(project.cmsProjectId!, index, 'd', workSpaceId.toInt ?? 0));
                                                    },
                                                    itemId: project.cmsProjectId!,
                                                    index: index,
                                                  );
                                                });
                                          } else if (NewProjectPopupList.popupList[i]["id"].toString() == "6") {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return CustomPopup(
                                                  controller: controller..text = project.cmsProjectName ?? "",
                                                  onTap: (value) {
                                                    BlocProvider.of<GetProjectBloc>(context).add(EditItemEvent(project.cmsProjectId!, controller.text, index));
                                                  },
                                                );
                                              },
                                            );
                                          } else {
                                            widget.onMenuTapped!(NewProjectPopupList.popupList[i]["value"], (NewProjectPopupList.popupList[i]["id"].toString()), project);
                                          }
                                        },
                                    ],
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
    );
  }



  Future<void> onMyDesignTemplateClick(Project project, BuildContext context) async {
    await setHeaderData(project: project);
    String userId = await HiveDBService().hiveGetString(HiveConstants.userId) ?? "";
    ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(projectId: project.cmsProjectId.toString(), projectName: project.cmsProjectName, userId: userId));
    // ProjectInfoData? data = ProjectInfoDataStore().getProjectInfoData();/
    Constants.isCameBackFromPreviewSection = false;
    CustomNavigationHelper.router.go('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}', extra: {'id': ApiConstants.projectId, 'pageId': ApiConstants.pageId});
  }

}

///End
