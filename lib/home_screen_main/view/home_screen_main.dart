import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_state.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/view/account_setting/alert_and_messages.dart';
import 'package:kuick_diagram/home_screen_main/view/account_setting/general.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectState.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:kuick_diagram/home_screen_main/view/email_preferences/email_preferences.dart';
import 'package:kuick_diagram/home_screen_main/view/general_info.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard.dart' show Dashboard;
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_bloc/dashboard_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_bloc/dashboard_state.dart';
import 'package:kuick_diagram/home_screen_main/view/new_home/new_home_appbar_panel.dart';
import 'package:kuick_diagram/home_screen_main/view/new_home_left_panel.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/password_security.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/analytics.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/domain.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/general_setup.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/members.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/seo.dart';
import 'package:kuick_diagram/home_screen_main/view/welcome_popup.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace/workspace_widgets/workspaces_widget.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace_team/team_page.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'create_project/bloc/projectBloc.dart';
import 'create_project/bloc/projectEvent.dart';
import 'main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import 'settings/bloc/commonheader_bloc.dart';
import 'workspace/workspace_project_bloc/workspace_bloc.dart';
import 'workspace/workspace_project_bloc/workspace_event.dart';

ValueNotifier<String> leftItemName = ValueNotifier<String>("All Projects");
var currentPlatform = "Desktop";
class HomeScreenMain extends StatefulWidget {
  final bool isLoaded;
  const HomeScreenMain({super.key, this.isLoaded = false});

  @override
  State<HomeScreenMain> createState() => _HomeScreenMainState();
}

class _HomeScreenMainState extends State<HomeScreenMain> {
  int? projectId;
  String appName = '';
  Project project = Project();
  ValueNotifier<bool> isEditRoles = ValueNotifier<bool>(false);
  ValueNotifier<bool> isAddMember = ValueNotifier<bool>(false);
  List<Project>? projectLists;

  @override
  void initState() {
    super.initState();
    String userId = ApiHeaders.headers['userId'] ?? "";
    if (!checkEmpty(userId) && !widget.isLoaded) {
      getOnBoarding(userId, context, isLoginUser: true);
    }
    // Fetch workspaceId and trigger GetSpecificProject
    callBlocFunc();
    _fetchWorkspaceAndProject();
  }
 
 Future<void> callBlocFunc() async {
  final workspaceBloc = context.read<WorkspaceBloc>();

  // Fire the first event (which eventually updates Hive with workspace ID)
  workspaceBloc.add(FetchWorkspaceEvent());

  // Wait until loading is false or a specific state is reached
  await workspaceBloc.stream.firstWhere(
    // (state) => state is WorkspaceState && !state.isLoading, => This OG line works if the below doesn't works
    (state) => !state.isLoading,
  );

  // At this point, Hive should have the updated workspaceId
  final currentWorkspaceIdStr = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId);
  final currentWorkspaceId = int.tryParse(currentWorkspaceIdStr ?? '0') ?? 0;

  if (currentWorkspaceId != 0) {
    // Now dispatch your second bloc event
    callSecondBloc();
  } else {
    print('second bloc is not called. ');

  }
}



  callSecondBloc()async {
    String? workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId);
    if (!mounted) return;
    context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(int.tryParse(workSpaceId ?? '0') ?? 0));
    context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId ?? '0') ?? 0));

  }

  Future<void> _fetchWorkspaceAndProject() async {
    final workspaceIdStr = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId);
    final workspaceId = int.tryParse(workspaceIdStr ?? '0') ?? 0;
    if (!mounted) return;
    context.read<GetProjectBloc>().add(GetSpecificProject(workspaceId));
  }

  @override
  void dispose() {
    projectId = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: BlocConsumer<GetProjectBloc, ProjectState>(
        listener: (context, state) {
          if (state is FetchProjectsListData) {
            setState(() {
              projectLists = state.projects;
            });
            /*  final foundProject = state.projects?.firstWhere(
              (project) => project.cmsProjectId == projectId, // Use projectId from state
              orElse: () => Project(), // fallback
            );

            if (!checkEmpty(foundProject)) {
              setState(() {
                // _project = foundProject;
                appName = foundProject?.cmsProjectName ?? ''; // Update appName
                project = foundProject!;
              });
              print(projectId);
              print(foundProject?.cmsProjectName);
            } */
          }
        },
        builder: (context, state) {
          return BlocBuilder<OnBoardingBloc, OnBoardingState>(
            builder: (context, state) {
              getWelcomePopup(state, context, () {});
              return BlocBuilder<DashboardBloc, DashboardState>(
                builder: (context, dashboardState) {
                  Widget bodyContent;
                  if (dashboardState is AccountSettingsState) {
                    if (!['General', 'Email Preferences', 'Password & Security', 'Alerts and Messages'].contains(leftItemName.value)) {
                      leftItemName.value = "General";
                    }
                    bodyContent = RContainer(
                      bgColor: AppThemes.getCardColor(),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<String>(
                            valueListenable: leftItemName,
                            builder: (context, leftItemsName, child) {
                              return RContainer(
                                color: AppThemes.getCardColor(),
                                width: 260,
                                child: NewHomeLeftPanel(
                                  onTapped: (index, sectionName, itemName) {
                                    leftItemName.value = itemName;
                                  },
                                  leftItemsName: leftItemName.value,
                                  leftMenuType: LeftMenuType.accountSettings,
                                ),
                              );
                            },
                          ),
                          ValueListenableBuilder<String>(
                            valueListenable: leftItemName,
                            builder: (context, leftItemsName, child) {
                              return Expanded(
                                flex: 1,
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 500),
                                  switchInCurve: Curves.easeInOut,
                                  switchOutCurve: Curves.easeInOut,
                                  child: getBody(context, leftItemsName),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  } else if (dashboardState is WorkspaceSettingsState) {
                    leftItemName.value = "Workspace";
                    bodyContent = getBody(context, "Workspace");
                  } else {
                    LeftMenuType leftMenuType = LeftMenuType.projectSettings;
                    bodyContent = ValueListenableBuilder<String>(
                      valueListenable: leftItemName,
                      builder: (context, leftItemsName, child) {
                        if (leftItemsName == 'Project Overview' ||
                            leftItemsName == 'General Setup' ||
                            leftItemsName == 'SEO' ||
                            leftItemsName == 'Domain' ||
                            leftItemsName == 'Analytics' ||
                            leftItemsName == 'Members') {
                          leftMenuType = LeftMenuType.projectSettings;
                        } else {
                          leftMenuType = LeftMenuType.mainBoards;
                        }
                        return RContainer(
                          bgColor: AppThemes.getCardColor(),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RContainer(
                                color: AppThemes.getCardColor(),
                                width: 260,
                                child: NewHomeLeftPanel(
                                  onTapped: (index, sectionName, itemName) {
                                    leftItemName.value = itemName;
                                  },
                                  leftItemsName: leftItemName.value,
                                  leftMenuType: leftMenuType,
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 500),
                                  switchInCurve: Curves.easeInOut,
                                  switchOutCurve: Curves.easeInOut,
                                  child: BlocBuilder<ThemeBloc, ThemeState>(
                                    builder: (context, state) {
                                      final foundProject = projectLists?.firstWhere(
                                        (project) => project.cmsProjectId == projectId,
                                        orElse: () => Project(),
                                      );
                                      // context.read<CommonHeaderBloc>().add(UpdateHeaderTitle(foundProject?.cmsProjectName ?? ''));
                                      context.read<CommonheaderBloc>().add(UpdateHeaderText(foundProject?.cmsProjectName ?? ''));
                                      return getBody(context, leftItemsName);
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                  return Scaffold(
                    appBar: NewHomeAppbarPanel(isLoaded: widget.isLoaded),
                    body: bodyContent,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget getBody(context, leftItemsName) {
    if (leftItemsName == 'All Projects') {
      return Dashboard(
        onNewProjectTap: onNewProjectTap,
        onMenuTapped: (value, id, project) async {
          leftItemName.value = value;
          projectId = project?.cmsProjectId ?? 0;
        },
        leftItemClickIndex: leftItemsName,
      );
    }
    if (leftItemsName == 'General Info') {
       return GeneralInfo(
        onNewProjectTap: onNewProjectTap,
        onMenuTapped: (value, project) async {
          leftItemName.value = value;
        },
        leftItemClickIndex: leftItemsName,
      ); 
    }
    if (leftItemsName == 'Team') {
      return TeamPage(
        onNewProjectTap: onNewProjectTap,
        onMenuTapped: (value, project) async {
          leftItemName.value = value;
        },
        leftItemClickIndex: leftItemsName,
      );
    } else if (leftItemsName == 'Workspace') {
      return WorkspacesWidget(
        onNewProjectTap: onNewProjectTap,
        onAddWorkspaceTap: (addWorkspaceTap, projectId) {
          // isEditRoles.value = false;
          // isAddWorkspace.value = addWorkspaceTap;
        },
        onEditWorkspaceRoleTap: (editRoleTap, projectId, roleId) {
          // isAddWorkspace.value = false;
          // isEditRoles.value = editRoleTap;
        },
      );
    } else if (leftItemsName == 'General Setup') {
      final foundProject = projectLists?.firstWhere(
        (project) => project.cmsProjectId == projectId,
        orElse: () => Project(),
      );
      return GeneralSetup(
        projectId: checkEmpty(projectId) ? int.tryParse(ApiConstants.projectId) : projectId,
        leftItemClickIndex: leftItemsName,
        appName: foundProject?.cmsProjectName ?? '',
        project: foundProject ?? Project(),
      );
    } else if (leftItemsName == 'Domain') {
      final foundProject = projectLists?.firstWhere(
        (project) => project.cmsProjectId == projectId,
        orElse: () => Project(),
      );
      return Domain(
        projectId: checkEmpty(projectId) ? int.tryParse(ApiConstants.projectId) : projectId,
        appName: foundProject?.cmsProjectName ?? '',
        project: foundProject ?? Project(),
      );
    } else if (leftItemsName == 'SEO') {
      final foundProject = projectLists?.firstWhere(
        (project) => project.cmsProjectId == projectId,
        orElse: () => Project(),
      );

      return SEO(
        projectId: checkEmpty(projectId) ? int.tryParse(ApiConstants.projectId) : projectId,
        appName: foundProject?.cmsProjectName ?? '',
        project: foundProject ?? Project(),
      );
    } else if (leftItemsName == 'Members') {
      final foundProject = projectLists?.firstWhere(
        (project) => project.cmsProjectId == projectId,
        orElse: () => Project(),
      );
      return Members(
        projectId: checkEmpty(projectId) ? int.tryParse(ApiConstants.projectId) : projectId,
        appName: foundProject?.cmsProjectName ?? '',
        project: foundProject ?? Project(),
      );
    } else if (leftItemsName == 'Analytics') {
      final foundProject = projectLists?.firstWhere(
        (project) => project.cmsProjectId == projectId,
        orElse: () => Project(),
      );
      return Analytics(
        projectId: checkEmpty(projectId) ? int.tryParse(ApiConstants.projectId) : projectId,
        appName: foundProject?.cmsProjectName ?? '',
        project: foundProject ?? Project(),
      );
    } else if (leftItemsName == 'General') {
      return General(onNewProjectTap: onNewProjectTap);
    } else if (leftItemsName == 'Email Preferences') {
      return EmailPreferences(onNewProjectTap: onNewProjectTap);
    } else if (leftItemsName == 'Password & Security') {
      return PasswordSecurity(onNewProjectTap: onNewProjectTap);
    } else if (leftItemsName == 'Alerts and Messages') {
      return AlertAndMessages(onNewProjectTap: onNewProjectTap);
    } else {
      return Container();
    }
  }

  onNewProjectTap() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) => CreateProjectStep(isWelcomePopup: false, createProjectStep: 1),
      );
    });
  }
}

/*
Widget editRoleMemberWidgetRightPanel() {
  bool isPopUpOpen = false;
  return SizedBox();
  // return Padding(
  //   padding: const EdgeInsets.only(left: 35.0, right: 35.0, top: 20.0, bottom: 20.0),
  //   child: RColumn(
  //     children: [
  //       Row(
  //         children: [
  //           RText(
  //             text: 'Edit Details',
  //             style: TextStyleTypography.typoSemiBoldStyle18,
  //             color: AppThemes.getIconColor(),
  //           ),
  //           const Spacer(),
  //           InkWell(
  //             onTap: () {
  //               isEditRoles.value = false;
  //             },
  //             child: RSVGIcon(
  //               imageName: "cross",
  //               imagePath: "svg",
  //               height: 15.0,
  //               width: 15.0,
  //               color: AppThemes.getTabTextColor(),
  //             ),
  //           ),
  //         ],
  //       ),
  //       //  Divider(
  //       //   color: Theme.of(context).colorScheme.onPrimary,
  //       //   height: 1,
  //       // ),
  //       const SizedBox(
  //         height: 15,
  //       ),
  //       Form(
  //         key: _editRoleMemberFormKey,
  //         child: RColumn(alignment: Alignment.topLeft, children: [
  //           RText(
  //             text: 'Name',
  //             style: AppThemes.frontStyle14(),
  //             color: AppThemes.getTabTextColor(),
  //           ),
  //           const SizedBox(
  //             height: 15,
  //           ),
  //           RInputText(
  //             key: _editRoleMemberNameFieldKey,
  //             labelText: '',
  //             controller: _roleMemberNameTextController,
  //             isEndContainerShow: true,
  //             horizontalGap: 20,
  //             height: isRoleMemberNameErrorShow ? 64 : 44,
  //             borderWidth: 1,
  //             borderType: BorderType.Default,
  //             width: double.infinity,
  //             textColor: isRoleMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             color: isRoleMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             errorMessage: "Please enter Member Name",
  //             contentPadding: const EdgeInsets.only(left: 14.0, top: 10.0, right: 14, bottom: 10),
  //             enabled: true,
  //             cursorColor: isRoleMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             bgColor: isRoleMemberNameErrorShow ? ColorConstants.transparent : AppThemes.getBackgroundColor(),
  //             hintTextColor: isRoleMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             hintTextString: 'Full Name',
  //             fontSize: 14,
  //             verticalGap: 14,
  //             focusColor: AppThemes.getTabTextColor(),
  //             cornerRadius: 4,
  //             borderColor: AppThemes.getTabTextColor(),
  //             fontWeight: FontWeight.w400,
  //             inputType: InputType.Text,
  //             isDropDownShow: false,
  //             inputTextSuffixShow: false,
  //             isValidationRequired: true,
  //             onEditingComplete: () {},
  //             onValued: (val) {},
  //           ),
  //           const SizedBox(
  //             height: 20,
  //           ),
  //           RText(
  //             text: 'Email',
  //             style: AppThemes.frontStyle14(),
  //             color: AppThemes.getTabTextColor(),
  //           ),
  //           const SizedBox(
  //             height: 15,
  //           ),
  //           RInputText(
  //             key: _editRoleMemberEmailFieldKey,
  //             labelText: '',
  //             controller: _roleMemberMailTextController,
  //             isEndContainerShow: true,
  //             prefixIcon: Padding(
  //               padding: EdgeInsets.only(left: 14.0, right: 8.0),
  //               child: RSVGIcon(
  //                 color: AppThemes.getTabTextColor(),
  //                 imageName: "mail",
  //                 imagePath: "svg",
  //                 height: 20.0,
  //                 width: 20.0,
  //               ),
  //             ),
  //             prefixBoxContraints: const BoxConstraints(
  //               minWidth: 20,
  //               minHeight: 20,
  //             ),
  //             horizontalGap: 20,
  //             height: !isRoleMemberEmailErrorShow ? 44 : 64,
  //             borderWidth: 1,
  //             borderType: BorderType.Default,
  //             width: double.infinity,
  //             textColor: isRoleMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             color: isRoleMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             errorMessage: "Please enter the Email Id",
  //             contentPadding: const EdgeInsets.only(left: 14.0, top: 10.0, right: 14, bottom: 10),
  //             enabled: true,
  //             cursorColor: isRoleMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             bgColor: isRoleMemberEmailErrorShow ? ColorConstants.transparent : AppThemes.getBackgroundColor(),
  //             hintTextColor: isRoleMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
  //             hintTextString: 'olivia@untitledui.com',
  //             fontSize: 14,
  //             verticalGap: 14,
  //             focusColor: AppThemes.getTabTextColor(),
  //             cornerRadius: 4,
  //             borderColor: AppThemes.getTabTextColor(),
  //             fontWeight: FontWeight.w400,
  //             inputType: InputType.Email,
  //             isDropDownShow: false,
  //             inputTextSuffixShow: false,
  //             isValidationRequired: true,
  //             onEditingComplete: () {},
  //             onValued: (val) {},
  //           ),
  //           const SizedBox(
  //             height: 20,
  //           ),
  //           RText(
  //             text: 'Status',
  //             style: AppThemes.frontStyle14(),
  //             color: AppThemes.getTabTextColor(),
  //           ),
  //           const SizedBox(
  //             height: 15,
  //           ),
  //           RContainer(
  //             decoration: ShapeDecoration(
  //               color: AppThemes.getBackgroundColor(),
  //               shape: RoundedRectangleBorder(
  //                 side: BorderSide(
  //                   width: 1,
  //                   color: AppThemes.getDividerColor(),
  //                 ),
  //                 borderRadius: BorderRadius.circular(4),
  //               ),
  //             ),
  //             child: Padding(
  //               padding: const EdgeInsets.only(right: 8.0),
  //               child: RDropdown(
  //                 isDashboard: true,
  //                 height: 44,
  //                 width: MediaQuery.sizeOf(context).width,
  //                 alignment: Alignment.centerLeft,
  //                 selectedValue: editSelectedStatus,
  //                 items: statusItem,
  //                 hint: editSelectedStatus!,
  //                 defaultTextColor: AppThemes.getTabTextColor(),
  //                 showCheckIcon: false,
  //                 cornerRadius: 2,
  //                 bgColor: AppThemes.getBackgroundColor(),
  //                 menuItemColor: AppThemes.getCardColor(),
  //                 style: AppThemes.frontStyle14().copyWith(
  //                   color: AppThemes.getTabTextColor(),
  //                 ),
  //                 expandIcon: RSVGIcon(
  //                   imageName: "direction_up",
  //                   imagePath: "svg",
  //                   width: 20,
  //                   height: 20,
  //                   color: AppThemes.getTabTextColor(),
  //                 ),
  //                 icon: RSVGIcon(
  //                   imageName: "down_arrow",
  //                   imagePath: "svg",
  //                   width: 20,
  //                   height: 20,
  //                   color: AppThemes.getTabTextColor(),
  //                 ),
  //                 itemAsString: (item) => item,
  //                 onChanged: (value) {
  //                   // print("editSelectedStatus#### - $value");
  //                   setState(() {
  //                     editSelectedStatus = value;
  //                   });
  //                 },
  //               ),
  //             ),
  //           ),
  //           const SizedBox(
  //             height: 20,
  //           ),
  //           RText(
  //             text: 'Role',
  //             style: AppThemes.frontStyle14(),
  //             color: AppThemes.getTabTextColor(),
  //           ),
  //           const SizedBox(
  //             height: 15,
  //           ),
  //           InkWell(
  //             onTap: () {
  //               _showCustomPopupMenu(context, roles);
  //             },
  //             child: RContainer(
  //               height: 40,
  //               paddingLeft: 10,
  //               paddingRight: 10,
  //               decoration: ShapeDecoration(
  //                 color: AppThemes.getBackgroundColor(),
  //                 shape: RoundedRectangleBorder(
  //                   side: BorderSide(
  //                     width: 1,
  //                     color: AppThemes.getDividerColor(),
  //                   ),
  //                   borderRadius: BorderRadius.circular(4),
  //                 ),
  //               ),
  //               child: Padding(
  //                 padding: const EdgeInsets.only(right: 0.0),
  //                 child: Container(
  //                     alignment: Alignment.centerLeft,
  //                     width: MediaQuery.sizeOf(context).width,
  //                     child: RRow(
  //                       children: [
  //                         Expanded(
  //                           flex: 1,
  //                           child: RText(
  //                             text: selectedRoles.isEmpty ? "Select Role" : selectedRoles.join(","),
  //                             color: AppThemes.getTabTextColor(),
  //                             style: AppThemes.frontStyle14().copyWith(color: ColorConstants.gray900),
  //                           ),
  //                         ),
  //                         RSVGIcon(
  //                           imageName: "down_arrow",
  //                           imagePath: "svg",
  //                           height: 23.12,
  //                           width: 23.19,
  //                           color: AppThemes.getTextIconColor(),
  //                         ),
  //                       ],
  //                     )
  //                 ),
  //               ),
  //             ),
  //           ),
  //           const SizedBox(
  //             height: 20,
  //           ),
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //             children: [
  //               Expanded(
  //                 child: InkWell(
  //                   onTap: () {
  //                     setState(() {
  //                       _roleMemberNameTextController.clear();
  //                       _roleMemberMailTextController.clear();
  //                     });
  //                   },
  //                   child: RContainer(
  //                     height: 44,
  //                     width: double.infinity,
  //                     alignment: Alignment.center,
  //                     decoration: BoxDecoration(
  //                         color: Theme.of(context).colorScheme.onPrimary,
  //                         borderRadius: BorderRadius.circular(4),
  //                         border: Border.all(
  //                           width: 1,
  //                           color: ColorConstants.gray300,
  //                         )),
  //                     child: Align(
  //                       alignment: Alignment.center,
  //                       child: RText(
  //                         text: 'Cancel',
  //                         style: AppThemes.frontStyle14().copyWith(
  //                           color: AppThemes.getBackgroundColor(),
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //               const SizedBox(
  //                 width: 20,
  //               ),
  //               Expanded(
  //                 child: RContainer(
  //                   height: 44,
  //                   width: double.infinity,
  //                   alignment: Alignment.center,
  //                   decoration: BoxDecoration(
  //                       color: ColorConstants.information0,
  //                       borderRadius: BorderRadius.circular(4),
  //                       border: Border.all(
  //                         width: 1,
  //                         color: ColorConstants.information0,
  //                       )),
  //                   child: Align(
  //                     alignment: Alignment.center,
  //                     child: Row(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       crossAxisAlignment: CrossAxisAlignment.center,
  //                       children: [
  //                         Visibility(
  //                           visible: false,
  //                           child: SizedBox(
  //                             height: 15,
  //                             width: 15,
  //                             child: CircularProgressIndicator(
  //                               color: Theme.of(context).colorScheme.onPrimary,
  //                               strokeWidth: 1.5,
  //                             ),
  //                           ),
  //                         ),
  //                         Visibility(
  //                           visible: false,
  //                           child: const SizedBox(width: 5),
  //                         ),
  //                         RText(
  //                           text: 'Save Details',
  //                           style: AppThemes.frontStyle14().copyWith(
  //                             color: ColorConstants.white,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ]),
  //       ),
  //       const SizedBox(
  //         height: 18,
  //       ),
  //     ],
  //   ),
  // );
}
Widget memberWidgetRightPanel() {
  return SizedBox();
*/
/*  return Padding(
    padding: const EdgeInsets.only(left: 35.0, right: 35.0, top: 20.0, bottom: 20.0),
    child: RColumn(
      children: [
        Row(
          children: [
            RText(
              text: 'Add New Member',
              style: TextStyleTypography.typoSemiBoldStyle18,
              color: AppThemes.getIconColor(),
            ),
            const Spacer(),
            InkWell(
              onTap: () {
                isAddMember.value = false;
              },
              child: RSVGIcon(
                imageName: "cross",
                imagePath: "svg",
                height: 15.0,
                width: 15.0,
                color: AppThemes.getTabTextColor(),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        //  Divider(
        //   color: Theme.of(context).colorScheme.onPrimary,
        //   height: 1,
        // ),
        Form(
          key: _editMemberFormKey,
          child: RColumn(alignment: Alignment.topLeft, children: [
            RText(
              text: 'Name',
              style: AppThemes.frontStyle14(),
              color: AppThemes.getTabTextColor(),
            ),
            const SizedBox(
              height: 15,
            ),
            RInputText(
              containerBgColor: AppThemes.getBackgroundColor(),
              key: _editMemberNameFieldKey,
              labelText: '',
              controller: _memberNameTextController,
              isEndContainerShow: true,
              horizontalGap: 20,
              height: isMemberNameErrorShow ? 64 : 44,
              borderWidth: 1,
              borderType: BorderType.Default,
              width: double.infinity,
              textColor: isMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              color: isMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              errorMessage: "Please enter Member Name",
              contentPadding: const EdgeInsets.only(left: 14.0, top: 10.0, right: 14, bottom: 10),
              enabled: true,
              cursorColor: isMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              bgColor: isMemberNameErrorShow ? ColorConstants.transparent : AppThemes.getBackgroundColor(),
              hintTextColor: isMemberNameErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              hintTextString: 'Enter Full Name',
              fontSize: 14,
              verticalGap: 14,
              focusColor: Colors.white,
              cornerRadius: 4,
              borderColor: AppThemes.getTabTextColor(),
              fontWeight: FontWeight.w400,
              inputType: InputType.Text,
              isDropDownShow: false,
              inputTextSuffixShow: false,
              isValidationRequired: true,
              onEditingComplete: () {},
              onValued: (val) {},
            ),
            const SizedBox(
              height: 20,
            ),
            RText(
              text: 'Email',
              style: AppThemes.frontStyle14(),
              color: AppThemes.getTabTextColor(),
            ),
            const SizedBox(
              height: 15,
            ),
            RInputText(
              key: _editMemberEmailFieldKey,
              labelText: '',
              controller: _memberMailTextController,
              isEndContainerShow: true,
              prefixIcon: Padding(
                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                child: RSVGIcon(
                  color: AppThemes.getTabTextColor(),
                  imageName: "mail",
                  imagePath: "svg",
                  height: 20.0,
                  width: 20.0,
                ),
              ),
              prefixBoxContraints: const BoxConstraints(
                minWidth: 20,
                minHeight: 20,
              ),
              horizontalGap: 20,
              height: !isMemberEmailErrorShow ? 44 : 64,
              borderWidth: 1,
              borderType: BorderType.Default,
              width: double.infinity,
              textColor: isMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              color: isMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              errorMessage: "Please enter the Email Id",
              contentPadding: const EdgeInsets.only(left: 14.0, top: 10.0, right: 14, bottom: 10),
              enabled: true,
              cursorColor: isMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              bgColor: isMemberEmailErrorShow ? ColorConstants.transparent : AppThemes.getBackgroundColor(),
              hintTextColor: isMemberEmailErrorShow ? Theme.of(context).colorScheme.onPrimary : AppThemes.getTabTextColor(),
              hintTextString: 'olivia@untitledui.com',
              fontSize: 14,
              verticalGap: 14,
              focusColor: Colors.white,
              cornerRadius: 4,
              borderColor: AppThemes.getTabTextColor(),
              fontWeight: FontWeight.w400,
              inputType: InputType.Email,
              isDropDownShow: false,
              inputTextSuffixShow: false,
              isValidationRequired: true,
              onEditingComplete: () {},
              onValued: (val) {},
            ),
            const SizedBox(
              height: 20,
            ),
            RText(
              text: 'Role',
              style: AppThemes.frontStyle14(),
              color: AppThemes.getTabTextColor(),
            ),
            const SizedBox(
              height: 15,
            ),
            InkWell(
              onTap: () {
                _showCustomPopupMenu(context, roles, top: 352);
              },
              child: RContainer(
                height: 40,
                paddingLeft: 10,
                paddingRight: 10,
                decoration: ShapeDecoration(
                  color: AppThemes.getBackgroundColor(),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 0.5,
                      color: AppThemes.getDividerColor(),
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 0.0),
                  child: Container(
                      alignment: Alignment.centerLeft,
                      width: MediaQuery.sizeOf(context).width,
                      child: RRow(
                        children: [
                          Expanded(
                            flex: 1,
                            child: RText(
                              text: selectedRoles.isEmpty ? "Select Role" : selectedRoles.join(","),
                              color: AppThemes.getTabTextColor(),
                              style: AppThemes.frontStyle14().copyWith(color: ColorConstants.gray900),
                            ),
                          ),
                          RSVGIcon(
                            imageName: "down_arrow",
                            imagePath: "svg",
                            height: 23.12,
                            width: 23.19,
                            color: AppThemes.getTabTextColor(),
                          ),
                        ],
                      )),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _memberNameTextController.clear();
                        _memberMailTextController.clear();
                      });
                    },
                    child: RContainer(
                      height: 44,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.onPrimary,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            width: 1,
                            color: ColorConstants.gray300,
                          )),
                      child: Align(
                        alignment: Alignment.center,
                        child: RText(
                          text: 'Cancel',
                          style: AppThemes.frontStyle14().copyWith(
                            color: AppThemes.getBackgroundColor(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: ColorConstants.information0,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          width: 1,
                          color: ColorConstants.information0,
                        )),
                    child: Align(
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Visibility(
                            visible: false,
                            child: SizedBox(
                              height: 15,
                              width: 15,
                              child: CircularProgressIndicator(
                                color: Theme.of(context).colorScheme.onPrimary,
                                strokeWidth: 1.5,
                              ),
                            ),
                          ),
                          Visibility(
                            visible: false,
                            child: const SizedBox(width: 5),
                          ),
                          RText(
                            text: 'Send Invite',
                            style: AppThemes.frontStyle14().copyWith(
                              color: ColorConstants.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ]),
        ),
        const SizedBox(
          height: 18,
        ),
      ],
    ),
  );*/ /*

}*/
