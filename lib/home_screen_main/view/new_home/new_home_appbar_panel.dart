import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_locales/flutter_locales.dart';
import 'package:website_builder/common/mouse_scroll_behaviour.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/commonwidget/nameBatch.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/new_home/widgets/hoverable_notification.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/new_home/widgets/menu_item.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/new_home/widgets/workspace_hover_row.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/notifications/notification.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workSpace_dialog/workspace_list_dialog.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/theme/bloc/bloc.dart';
import 'package:website_builder/features/theme/bloc/state.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../../../auth/model/login_data.dart';
import '../../../utils/title_utils.dart';

class NewHomeAppbarPanel extends StatefulWidget implements PreferredSizeWidget {
  final bool isLoaded;
  const NewHomeAppbarPanel({super.key, this.isLoaded = false});

  @override
  State<NewHomeAppbarPanel> createState() => _NewHomeAppbarPanelState();

  @override
  Size get preferredSize => const Size.fromHeight(66);
}

class _NewHomeAppbarPanelState extends State<NewHomeAppbarPanel> {
  ScrollController? appBarController1 = ScrollController();
  int? currentWorkspaceId;
  String? currentWorkspaceName;
  ValueNotifier<bool> isSearchVisible = ValueNotifier(false);
  TextEditingController searchController = TextEditingController();

  void getCurrentWorkspaceId() async {
    currentWorkspaceId = int.tryParse(await HiveDBService()
                .hiveGetString(HiveConstants.currentWorkspaceId) ??
            '0') ??
        0;
  }

  WorkspaceBloc? workspaceBloc;

  @override
  void initState() {
    if (!widget.isLoaded) {
      getCurrentWorkspaceId();
      workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
      workspaceBloc?.add(FetchWorkspaceEvent());
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppThemes.canvasBg,
          border: Border(
            bottom: BorderSide(
              color: AppThemes.color7,
              width: 1.0,
            ),
          )),
      child: BlocBuilder<ThemeBloc, ThemeState>(builder: (ctx, state) {
        return RRow(
          paddingRight: 16,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              color: AppThemes.canvasBg,
              width: 260,
              height: 66,
              child: Row(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 6.0, bottom: 8.0, top: 7.0),
                    child: state.themeData == AppThemes.lightTheme
                        ? RSVGIcon(
                            imageName: "kuick_logo_light",
                            imagePath: "svg",
                            height: 60,
                            width: 117.70,
                            removeImageColor: true,
                          )
                        : RSVGIcon(
                            imageName: "kuick_logo",
                            imagePath: "svg",
                            height: 60,
                            width: 117.70,
                            removeImageColor: true,
                          ),
                  )
                ],
              ),
            ),
            ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                controller: appBarController1,
                scrollDirection: Axis.horizontal,
                child: BlocBuilder<WorkspaceBloc, WorkspaceState>(
                  builder: (context, state) {
                    try {
                      if (!checkEmpty(state.items) &&
                          !checkEmpty(state.items.first.workspaceLogo)) {
                        currentWorkspaceName = state.items.first.workspaceLogo;
                      } else if (!checkEmpty(state.items) &&
                          !checkEmpty(state.items.first.workspaceName)) {
                        state.items.first.workspaceName != null
                            ? currentWorkspaceName =
                                state.items.first.workspaceName!
                            : currentWorkspaceName = "";
                      }
                    } catch (e) {}
                    return InkWell(
                      onTap: () {
                        workSpaceList(context);
                      },
                      child: WorkspaceHoverRow(
                          currentWorkspaceName: currentWorkspaceName ?? ""),
                    );
                  },
                ),
              ),
            ),
            SizedBox(),
            Flexible(
              child: Container(
                color: AppThemes.canvasBg,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ScrollConfiguration(
                    behavior: MyCustomScrollBehavior(),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 10,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _notificationBtn(context),
                          _profileBatchBtn(context),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        );
      }),
    );
  }

  BlocBuilder<ThemeBloc, ThemeState> _notificationBtn(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        // Get theme colors
        final cardColor = AppThemes.color5;
        return InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Stack(
                  children: [
                    Positioned.fill(
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Container(color: Colors.transparent),
                      ),
                    ),
                    Positioned(
                      top: 40,
                      right: 50,
                      child: NotificationsPopup(),
                    ),
                  ],
                );
              },
            );
          },
          child: Stack(
            children: [
              HoverableNotification(
                  bgColor: cardColor, hoverBgColor: AppThemes.color7),
              /* RContainer(
                width: 36,
                height: 31,
                bgColor: AppThemes.color5,//cardColor,
                borderRadius: 4.0,
                padding: 6,
                child: RSVGIcon(
                  imageName: "icon_notification",
                  imagePath: "icon",
                  height: 17.0,
                  width: 17.0,
                  color: AppThemes.color9//iconColor,
                ),
              ),*/
              Positioned(
                right: 6,
                top: -2,
                child: RContainer(
                  padding: 4,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppThemes
                          .fixColor3 //themeState.themeData.colorScheme.secondary ?? ColorConstants.information0,
                      ),
                  child: Center(
                    child: RText(
                      text: '2',
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                        color: AppThemes.fixColor1,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _profileBatchBtn(BuildContext parentContext) {
    return FutureBuilder<String>(
      future: getUserInitials(),
      builder: (context, snapshot) {
        String initials = snapshot.data ?? "?";
        return InkWell(
          onTap: () {
            showDialog(
              context: parentContext,
              barrierColor: AppThemes.canvasBg.withOpacity(0.5),
              builder: (BuildContext dialogContext) {
                return Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 60, right: 20),
                    child: Material(
                      type: MaterialType.transparency,
                      child: RContainer(
                        paddingBottom: 10,
                        paddingTop: 10,
                        width: 197,
                        // height: 135,
                        decoration: BoxDecoration(
                          color: AppThemes.color2,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Wrap(
                          children: [
                            MenuItem(
                                iconName: "setting_icon",
                                text: "Account Settings",
                                onTap: () {
                                  parentContext.read<DashboardBloc>().add(
                                      ShowAccountSettingsEvent(
                                          comingFromProjects: false));
                                  Navigator.pop(dialogContext);
                                }),
                            MenuItem(
                                iconName: "workspaces",
                                text: "Workspaces",
                                onTap: () {
                                  parentContext
                                      .read<DashboardBloc>()
                                      .add(ShowWorkspaceEvent());
                                  Navigator.pop(dialogContext);
                                }),
                            MenuItem(
                                iconName: "sign_out",
                                text: "Sign Out",
                                onTap: () {
                                  Navigator.pop(dialogContext);
                                  doLogout(
                                      context,
                                      context.localeString('are_you_sure'),
                                      "1");
                                }),

                            /* _menuItem(
                              iconName: 'setting_icon',
                              text: "Account Settings",
                              context: parentContext,
                              onTap: () {
                                parentContext.read<DashboardBloc>().add(ShowAccountSettingsEvent());
                                Navigator.pop(dialogContext);
                              },
                            ),
                            const SizedBox(height: 20),
                            _menuItem(
                              iconName: 'workspaces',
                              text: "Workspaces",
                              context: parentContext,
                              onTap: () {
                                parentContext.read<DashboardBloc>().add(ShowWorkspaceEvent());
                                Navigator.pop(dialogContext);
                              },
                            ),
                            const SizedBox(height: 20),
                            _menuItem(
                              iconName: 'sign_out',
                              text: "Sign Out",
                              context: parentContext,
                              onTap: () {
                                Navigator.pop(dialogContext);
                                doLogout(context, context.localeString('are_you_sure'), "1");
                              },
                            ),*/
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
          child: WorkspaceHoverRow(
            currentWorkspaceName: initials,
            isBoxShapeCircle: true,
          ),
        );
      },
    );
  }

  workSpaceList(BuildContext pContext) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return WorkspaceListDialog(pContext: pContext);
      },
    );
  }
}

Widget _menuItem({
  required String iconName,
  required String text,
  required BuildContext context,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: RContainer(
      child: Row(
        children: [
          RSVGIcon(
              imageName: iconName,
              imagePath: 'svg',
              height: 19,
              width: 19,
              color: AppThemes.color9 //Colors.white,
              ),
          const SizedBox(width: 10),
          CommonTemplateText(
            // maxLines: 1,
            text: text, textType: TextType.subtitle,
            style: AppThemes.frontStyle12().copyWith(
              color:
                  AppThemes.color9, //Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    ),
  );
}

Future<String> getUserInitials() async {
  try {
    Map<String, dynamic>? data =
        await HiveDBService().hiveUserDataGet(HiveConstants.userData);
    UserDetails? finalData = UserDetails.fromMap(data ?? {});
    String name = finalData.userName ?? "";
    String email = finalData.userEmail ?? "";
    if (name.trim().isNotEmpty) {
      final parts = name.trim().split(RegExp(r'\s+'));
      if (parts.length >= 2) {
        return (parts[0][0] + parts[1][0]).toUpperCase();
      }
      return parts[0][0].toUpperCase();
    } else if (email.contains('@')) {
      final prefix = email.split('@').first;
      return prefix.length >= 2
          ? prefix.substring(0, 2).toUpperCase()
          : prefix[0].toUpperCase();
    } else {
      return "";
    }
  } catch (e) {
    debugPrint("getUserInitials:: Error:: $e");
  }
  return "";
}
