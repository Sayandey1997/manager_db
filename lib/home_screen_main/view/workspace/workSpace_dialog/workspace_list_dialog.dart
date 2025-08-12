// ignore_for_file: use_build_context_synchronously

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/common/helper/navigation_helper.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/commonwidget/no_data_found.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/extensions/extensions.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectEvent.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/home_screen_main.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workSpace_dialog/setup_workspace_dialog.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_widgets/workspace_items.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/hive_db_provider.dart';

import '../../../../../../core/common/constants/api_constants.dart';
import '../../../../../auth/ui/auth_common.dart';
import '../../../../utils/title_utils.dart';
import '../../main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import '../../main_boards/dashboard_bloc/dashboard_state.dart';
import '../../main_boards/widgets/bloc/searchbutton_bloc.dart';

class WorkspaceListDialog extends StatelessWidget {
  final BuildContext pContext;
  WorkspaceListDialog({super.key, required this.pContext});
  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(top: 60, bottom: 60, left: 260),
          // padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 21),
          constraints: BoxConstraints(maxWidth: 310, minWidth: 310, minHeight: 10, maxHeight: MediaQuery.of(context).size.height),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: AppThemes.color2,
          ),
          child: BlocBuilder<WorkspaceBloc, WorkspaceState>(
            builder: (context, state) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Visibility(
                    visible: !checkEmpty(state.items),
                    replacement: NoDataFounds(),
                    child: Flexible(
                      child: ScrollbarTheme(
                        data: ScrollbarThemeData(
                          thumbVisibility: WidgetStateProperty.all(false),
                          trackVisibility: WidgetStateProperty.all(true),
                          thumbColor: WidgetStateProperty.all(Colors.grey),
                          trackColor: WidgetStateProperty.all(Colors.black),
                          trackBorderColor: WidgetStateProperty.all(Colors.transparent),
                          thickness: WidgetStateProperty.all(3),
                          radius: const Radius.circular(8),
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          controller: _scrollController,
                          itemCount: state.items.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                InkWell(
                                  onTap: state.items.first.workspaceId == state.items[index].workspaceId
                                      ? () {
                                          Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                                        }
                                      : () async {

                                        context.read<SearchbuttonBloc>().add(ClearSearchButtonEvent(Random().nextInt(100)));
                                          await HiveDBService().hiveSetString(HiveConstants.currentWorkspaceId, state.items[index].workspaceId.toString());

                                          String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
                                          // if (!mounted) return;
                                          context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
                                          context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId) ?? 0));

                                          await Future.delayed(Duration(seconds: 0)).then((value) {
                                            WorkspaceBloc workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
                                            workspaceBloc.add(WorkspaceUpdateEvent(state.items[index].workspaceId));
                                            context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(state.items[index].workspaceId));
                                            context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId) ?? 0));
                                          });
                                          Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                                          // EasyLoading.show();

                                          await Future.delayed(Duration(seconds: 0)).then((value) {
                                            GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
                                            projectBloc.add(FetchWorkspaceProjectDataEvent(state.items[index].workspaceId));
                                          });

                                          final dashboardState = context.read<DashboardBloc>().state;
                                          debugPrint("check::::: $dashboardState, ${dashboardState is DefaultState}");
                                          if (dashboardState is DefaultState && dashboardState.comingFromProjects == true) {
                                            CustomNavigationHelper.router.go('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}');
                                          } else {
                                            leftItemName.value = "All Projects";
                                            globalContext.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
                                          }
                                          // EasyLoading.dismiss();
                                        },
                                  child: HoverBuilder(builder: (isHovered) {
                                    return Container(
                                      color: isHovered ? AppThemes.color5 : Colors.transparent,
                                      child: Padding(
                                        padding: const EdgeInsets.only(right: 21.0, top: 16, bottom: 16, left: 21),
                                        child: WorkspaceItems(
                                          name: state.items[index].workspaceName ?? '',
                                          index: index,
                                          projectCount: state.items[index].workspaceProjectCount,
                                          workspaceLogo: state.items[index].workspaceLogo,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                                RContainer(
                                  bgColor: AppThemes.color7,
                                  height: 0.3,
                                  marginLeft: 21,
                                  marginRight: 21,
                                )
                                // Divider(
                                //   color: AppThemes.getDividerColor(),
                                // )
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 21, right: 21, bottom: 25, top: 5),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTemplateText(
                          text: 'Have another agency?',
                          style: AppThemes.frontStyle14(color: AppThemes.color9),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            HoverBuilder(builder: (isHovered) {
                              return InkWell(
                                onTap: () async {
                                  Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                                  WidgetsBinding.instance.addPostFrameCallback((_) async {
                                    await showDialog(
                                        barrierColor: AppThemes.canvasBg.withValues(alpha: 0.75),
                                        barrierDismissible: false,
                                        context: context,
                                        builder: (context) => SetupWorkspace(isShowClose: true, isWelcomePopUp: true));
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border(bottom: BorderSide(width: 1, color: isHovered ? AppThemes.blueHoverColor : Colors.transparent)),
                                  ),
                                  child: Text(
                                    'Create workspace',
                                    style: TextStyle(
                                      height: 1,
                                      // decoration: isHovered ?  TextDecoration.underline : TextDecoration.none,
                                      decorationColor: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                    ),
                                  ),
                                ),
                              );
                            }),
                            HoverBuilder(builder: (isHovered) {
                              return InkWell(
                                onTap: () {
                                  BlocProvider.of<DashboardBloc>(pContext).add(ShowWorkspaceEvent());
                                  Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border(bottom: BorderSide(width: 1, color: isHovered ? AppThemes.blueHoverColor : Colors.transparent)),
                                  ),
                                  child: Text(
                                    'Manage Workspaces',
                                    style: TextStyle(
                                      height: 1,
                                      // decoration: isHovered ?  TextDecoration.underline : TextDecoration.none,
                                      decorationColor: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                    ),
                                  ),
                                ),
                              );
                            })
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
 








/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/commonwidget/no_data_found.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectEvent.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/home_screen_main.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/bloc/updated_work_space_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workSpace_dialog/setup_workspace_dialog.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_widgets/workspace_items.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../../../utils/title_utils.dart';
import '../../main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import '../updated_workspace_model/new_workspace_model.dart';

class WorkspaceListDialog extends StatefulWidget {
  final BuildContext pContext;
  const WorkspaceListDialog({super.key, required this.pContext});

  @override
  State<WorkspaceListDialog> createState() => _WorkspaceListDialogState();
}

class _WorkspaceListDialogState extends State<WorkspaceListDialog> {
  final ScrollController _scrollController = ScrollController();
  String workSpaceId = '';

  @override
  void initState() {
    super.initState();
    getWorkSpaceIdAsync();
    callBLocFunc();
  }

  Future<void> getWorkSpaceIdAsync() async {
    String id = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    setState(() {
      workSpaceId = id;
    });
  }

   void callBLocFunc() {
    if (!mounted) return;
    context.read<UpdatedWorkSpaceBloc>().add(UpdatedWorkSpaceGetEvent(
          cmsprojectId: 0,
          cmsWorkspaceId: int.tryParse(workSpaceId) ?? 0,
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(top: 60, bottom: 60, left: 260),
          constraints: BoxConstraints(
            maxWidth: 310,
            minWidth: 310,
            minHeight: 10,
            maxHeight: MediaQuery.of(context).size.height,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: AppThemes.color2,
          ),
          child: BlocBuilder<UpdatedWorkSpaceBloc, UpdatedWorkSpaceState>(
            builder: (context, state) {
              List<WorkSpaceData> items = state is UpdatedWorkSpaceLoadedState
                  ? state.newWorkSpaceData.data
                  : [];
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Visibility(
                    visible: !checkEmpty(items),
                    replacement: NoDataFounds(),
                    child: Flexible(
                      child: ScrollbarTheme(
                        data: ScrollbarThemeData(
                          thumbVisibility: WidgetStateProperty.all(false),
                          trackVisibility: WidgetStateProperty.all(true),
                          thumbColor: WidgetStateProperty.all(Colors.grey),
                          trackColor: WidgetStateProperty.all(Colors.black),
                          trackBorderColor: WidgetStateProperty.all(Colors.transparent),
                          thickness: WidgetStateProperty.all(3),
                          radius: const Radius.circular(8),
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          controller: _scrollController,
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                InkWell(
                                  onTap: items.first.cmsWorkspaceId == items[index].cmsWorkspaceId
                                      ? () {
                                          Navigator.of(context, rootNavigator: true)
                                              .popUntil((route) => route.isFirst);
                                        }
                                      : () async {
                                          await HiveDBService().hiveRemSetString(
                                              HiveConstants.currentWorkspaceId,
                                              items[index].cmsWorkspaceId);
                                          await Future.delayed(Duration(seconds: 0)).then((value) {
                                            /* context.read<UpdatedWorkSpaceBloc>().add(
                                                  UpdatedWorkSpaceUpdateEvent(
                                                    workSpaceData: items[index],
                                                  ),
                                                ); */
                                            context.read<DashboardOperationsBloc>().add(
                                                  GetForAllProjectEvent(
                                                      int.tryParse(items[index].cmsWorkspaceId) ?? 0),
                                                );
                                          });
                                          Navigator.of(context, rootNavigator: true)
                                              .popUntil((route) => route.isFirst);
                                          EasyLoading.show();
                                          await Future.delayed(Duration(seconds: 0)).then((value) {
                                            GetProjectBloc projectBloc =
                                                BlocProvider.of<GetProjectBloc>(context);
                                            projectBloc.add(FetchWorkspaceProjectDataEvent(
                                                int.tryParse(items[index].cmsWorkspaceId) ?? 0));
                                          });
                                          EasyLoading.dismiss();
                                        },
                                  child: HoverBuilder(builder: (isHovered) {
                                    return Container(
                                      color: isHovered ? AppThemes.color5 : Colors.transparent,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            right: 21.0, top: 16, bottom: 16, left: 21),
                                        child: WorkspaceItems(
                                          name: items[index].cmsWorkspaceName,
                                          index: index,
                                          projectCount: int.tryParse(items[index].projectCount) ?? 0,
                                          workspaceLogo: items[index].cmsWorkspaceLogo,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                                RContainer(
                                  bgColor: AppThemes.color7,
                                  height: 0.3,
                                  marginLeft: 21,
                                  marginRight: 21,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 21, right: 21, bottom: 25, top: 5),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTemplateText(
                          text: 'Have another agency?',
                          style: AppThemes.frontStyle14(color: AppThemes.color9),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            HoverBuilder(builder: (isHovered) {
                              return InkWell(
                                onTap: () async {
                                  Navigator.of(context, rootNavigator: true)
                                      .popUntil((route) => route.isFirst);
                                  WidgetsBinding.instance.addPostFrameCallback((_) async {
                                    await showDialog(
                                      barrierColor: AppThemes.canvasBg.withValues(alpha: 0.75),
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (context) => SetupWorkspace(
                                        isShowClose: true,
                                        isWelcomePopUp: false,
                                      ),
                                    );
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        width: 1,
                                        color: isHovered
                                            ? AppThemes.blueHoverColor
                                            : Colors.transparent,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Create workspace',
                                    style: TextStyle(
                                      height: 1,
                                      decorationColor: isHovered
                                          ? AppThemes.blueHoverColor
                                          : AppThemes.infoShade2,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: isHovered
                                          ? AppThemes.blueHoverColor
                                          : AppThemes.infoShade2,
                                    ),
                                  ),
                                ),
                              );
                            }),
                            HoverBuilder(builder: (isHovered) {
                              return InkWell(
                                onTap: () {
                                  BlocProvider.of<DashboardBloc>(widget.pContext)
                                      .add(ShowWorkspaceEvent());
                                  Navigator.of(context, rootNavigator: true)
                                      .popUntil((route) => route.isFirst);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        width: 1,
                                        color: isHovered
                                            ? AppThemes.blueHoverColor
                                            : Colors.transparent,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Manage Workspaces',
                                    style: TextStyle(
                                      height: 1,
                                      decorationColor: isHovered
                                          ? AppThemes.blueHoverColor
                                          : AppThemes.infoShade2,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: isHovered
                                          ? AppThemes.blueHoverColor
                                          : AppThemes.infoShade2,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
*/