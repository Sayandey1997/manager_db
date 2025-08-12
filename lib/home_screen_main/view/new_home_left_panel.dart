import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/common/helper/navigation_helper.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/commonwidget/nameBatch.dart';
import 'package:website_builder/core/common/constants/api_constants.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/home_screen_main.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import '../../../auth/ui/auth_common.dart';
import '../../../theme/data.dart';
import '../../utils/title_utils.dart';

enum LeftMenuType {
  mainBoards,
  workspace,
  accountSettings,
  projectSettings,
}

class NewHomeLeftPanel extends StatefulWidget {
  final void Function(int sectionIndex, String sectionName, String item)? onTapped;
  final String? leftItemsName;
  final LeftMenuType leftMenuType;

  const NewHomeLeftPanel({
    super.key,
    this.onTapped,
    this.leftItemsName,
    this.leftMenuType = LeftMenuType.projectSettings,
  });

  @override
  State<NewHomeLeftPanel> createState() => _NewHomeLeftPanelState();
}

class _NewHomeLeftPanelState extends State<NewHomeLeftPanel> {
  final ValueNotifier<String> _selectionTitle = ValueNotifier<String>("All Projects");
  List<Map<String, dynamic>> mainBoardList = [
    {
      "section": "Main Boards",
      "items": [
        {
          "id": 1,
          "title": "All Projects",
          "prefix_icon": "dashboard",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF949494",
          "suffix_icon_color": "0xFF949494",
          "title_color": "0xFF949494",
        },
        {
          "id": 2,
          "title": "General Info",
          "prefix_icon": "info",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 3,
          "title": "Team",
          "prefix_icon": "team",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
      ],
    },
  ];
  List<Map<String, dynamic>> projectSettingsMenuList = [
    {
      "section": "Settings",
      "items": [
        {
          "id": 2,
          "title": "General Setup",
          "prefix_icon": "general_setup",
          "suffix_icon": "check_circle_tran",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 3,
          "title": "Domain",
          "prefix_icon": "domain",
          "suffix_icon": "check_circle_tran",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 4,
          "title": "SEO",
          "prefix_icon": "seo",
          "suffix_icon": "check_circle_tran",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 6,
          "title": "Members",
          "prefix_icon": "members",
          "suffix_icon": "warning",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFF2D2B",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 5,
          "title": "Analytics",
          "prefix_icon": "analytics",
          "suffix_icon": "warning",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFF2D2B",
          "title_color": "0xFF6E6B67",
        },
      ],
    },
  ];
  List<Map<String, dynamic>> accountSettingsMenuList = [
    {
      "section": "Account Settings",
      "items": [
        {
          "id": 1,
          "title": "General",
          "prefix_icon": "general_setup",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 2,
          "title": "Email Preferences",
          "prefix_icon": "email_general",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 3,
          "title": "Password & Security",
          "prefix_icon": "security",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 4,
          "title": "Alerts and Messages",
          "prefix_icon": "notification_alerts",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
      ],
    },
  ];

  bool _isBackHovered = false;

  @override
  Widget build(BuildContext context) {
    return RContainer(
      bgColor: AppThemes.canvasBg,
      child: Column(
        children: [
          Expanded(
            flex: 80,
            child: RContainer(
              child: SingleChildScrollView(
                child: Container(
                  margin: EdgeInsets.only(left: 16.0, right: 16.0,top: 28,bottom: 20),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    if (widget.leftMenuType == LeftMenuType.projectSettings) ...[
                      MouseRegion(
                        onEnter: (_) => setState(() => _isBackHovered = true),
                        onExit: (_) => setState(() => _isBackHovered = false),
                        child: InkWell(
                          onTap: () {
                            final dashboardState = context.read<DashboardBloc>().state;
                            print("check::::: ${dashboardState}, ${dashboardState is DefaultState}");
                            if (dashboardState is DefaultState && dashboardState.comingFromProjects == true) {
                              CustomNavigationHelper.router.go('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}');
                            } else {
                              leftItemName.value = "All Projects";
                              globalContext.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
                            }
                          },
                          borderRadius: BorderRadius.circular(6),
                          child: Container(
                            decoration: BoxDecoration(
                              color: _isBackHovered ? AppThemes.color7 : Colors.transparent,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                RSVGIcon(
                                  imageName: "arrow_left_icon",
                                  imagePath: "svg",
                                  height: 20.0,
                                  width: 20.0,
                                  color: AppThemes.color9,
                                ),
                                const SizedBox(width: 10.0),
                                Text(
                                  "Account Settings",
                                  style: TextStyleTypography.typoMediumStyle14.copyWith(
                                    fontFamily: 'Inter',
                                    color: AppThemes.color9,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // RRow(
                      //   marginBottom: 22,
                      //   children: [
                      //     InkWell(
                      //       onTap: () {
                      //         leftItemName.value = "All Projects";
                      //         context.read<DashboardBloc>().add(ShowDefaultEvent());
                      //       },
                      //       child: RRow(
                      //         children: [
                      //           RSVGIcon(
                      //             imageName: "arrow_left_icon",
                      //             imagePath: "svg",
                      //             height: 20.0,
                      //             width: 20.0,
                      //             color: AppThemes.color9,
                      //           ),
                      //           const SizedBox(width: 10.0),
                      //           Text(
                      //             "Account Settings",
                      //             style: TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Inter', color: AppThemes.color9),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: AlwaysScrollableScrollPhysics(),
                        itemCount: projectSettingsMenuList.length,
                        itemBuilder: (context, index) {
                          final section = projectSettingsMenuList[index]['section'];
                          final items = projectSettingsMenuList[index]['items'] as List<Map<String, dynamic>>;

                          return ToggleableSection(
                              section: section,
                              items: items,
                              onTapped: (index1) {
                                _selectionTitle.value = items[index1]['title'];
                                widget.onTapped!(index, section, items[index1]['title']);
                              },
                              sectionIndex: index,
                              selectionTitle: widget.leftItemsName ?? _selectionTitle.value);
                        },
                      )
                    ]
                    else if (widget.leftMenuType == LeftMenuType.mainBoards) ...[
                      BlocBuilder<WorkspaceBloc, WorkspaceState>(builder: (context, state) {
                        try {
                          return Visibility(
                            visible: !checkEmpty(state.items) && !checkEmpty(state.items.first.workspaceName),
                            replacement: SizedBox(height: 40,),
                            child: RRow(
                              marginBottom: 22,
                              children: [
                                
                                NameBatch(fullName: !checkEmpty(state.items.first.workspaceLogo)? state.items.first.workspaceLogo : state.items.first.workspaceName?? '',  width: 40, height: 40, isBoxShapeCircle: true,),
                                SizedBox(width: 10),
                                Expanded(
                                  child: CommonTemplateText(
                                    text:state.items.first.workspaceName ?? "",
                                    style: TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Inter', color: AppThemes.fixColor3, fontWeight: FontWeight.w500, overflow: TextOverflow.ellipsis),
                                  ),
                                ),
                                
                              ],
                            ),
                          );
                        } catch (e) {
                          debugPrint("get current workspace error ${e.toString()}");
                          return Container();
                        }
                      }),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: AlwaysScrollableScrollPhysics(),
                        itemCount: mainBoardList.length,
                        itemBuilder: (context, index) {
                          final menuList = mainBoardList;
                          final section = menuList[index]['section'];
                          final items = menuList[index]['items'] as List<Map<String, dynamic>>;

                          return ToggleableSection(
                              section: section,
                              items: items,
                              onTapped: (index1) {
                                _selectionTitle.value = items[index1]['title'];
                                widget.onTapped!(index, section, items[index1]['title']);
                              },
                              sectionIndex: index,
                              selectionTitle: widget.leftItemsName ?? _selectionTitle.value);
                        },
                      ),
                    ] else if (widget.leftMenuType == LeftMenuType.accountSettings) ...[
                      MouseRegion(
                        onEnter: (_) => setState(() => _isBackHovered = true),
                        onExit: (_) => setState(() => _isBackHovered = false),
                        child: InkWell(
                          onTap: () {
                            final dashboardState = context.read<DashboardBloc>().state;
                            if (dashboardState is AccountSettingsState && dashboardState.comingFromProjects == true) {
                              CustomNavigationHelper.router.go('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}');
                            } else {
                            leftItemName.value = "All Projects";
                            globalContext.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
                            }
                          },
                          borderRadius: BorderRadius.circular(6),
                          child: Container(
                            decoration: BoxDecoration(
                              color: _isBackHovered ? AppThemes.color7 : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                RSVGIcon(
                                  imageName: "arrow_left_icon",
                                  imagePath: "svg",
                                  height: 20.0,
                                  width: 20.0,
                                  color: AppThemes.color9,
                                ),
                                const SizedBox(width: 10.0),
                                Text(
                                  "Account Settings",
                                  style: TextStyleTypography.typoMediumStyle14.copyWith(
                                    fontFamily: 'Inter',
                                    color: AppThemes.color9,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // RRow(
                      //   marginBottom: 22,
                      //   children: [
                      //     InkWell(
                      //       onTap: () {
                      //         leftItemName.value = "All Projects";
                      //         context.read<DashboardBloc>().add(ShowDefaultEvent());
                      //       },
                      //       child: RRow(
                      //         children: [
                      //           RSVGIcon(
                      //             imageName: "arrow_left_icon",
                      //             imagePath: "svg",
                      //             height: 20.0,
                      //             width: 20.0,
                      //             color: AppThemes.color9,
                      //           ),
                      //           const SizedBox(width: 10.0),
                      //           Text(
                      //             "Account Settings",
                      //             style: TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Inter', color: AppThemes.color9),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: AlwaysScrollableScrollPhysics(),
                        itemCount: accountSettingsMenuList.length,
                        itemBuilder: (context, index) {
                          final section = accountSettingsMenuList[index]['section'];
                          final items = accountSettingsMenuList[index]['items'] as List<Map<String, dynamic>>;
                          return ToggleableSection(
                              section: section,
                              items: items,
                              onTapped: (index1) {
                                _selectionTitle.value = items[index1]['title'];
                                widget.onTapped!(index, section, items[index1]['title']);
                              },
                              sectionIndex: index,
                              selectionTitle: widget.leftItemsName ?? _selectionTitle.value);
                        },
                      )
                    ],
                  ]),
                ),
              ),
            ),
          ),
          if (widget.leftMenuType == LeftMenuType.mainBoards) ...[
            Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(left: 16.0, right: 16.0,bottom: 20),
              child: Container(
                height: 107,
                padding:  EdgeInsets.only(left: 16.0, right: 16.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppThemes.color1//AppThemes.getCardColor(),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommonTemplateText(
                      text: "Upgrade account",
                      textType: TextType.title,
                      style: AppThemes.frontStyle14().copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppThemes.color9,//Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    CommonTemplateText(
                      text: "Your trial ends in 3 days, upgrade your plan.",
                      textType: TextType.subtitle,
                      style: AppThemes.frontStyle12().copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color8,//AppThemes.getTabTextColor(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: LinearProgressIndicator(
                        value: 0.6, // 60% progress
                        minHeight: 4,
                        color: AppThemes.appBlueColor,//ColorConstants.information0,
                        backgroundColor: AppThemes.color4,//AppThemes.getBackgroundColor(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }
}

class ToggleableSection extends StatefulWidget {
  final String section;
  final List<Map<String, dynamic>> items;
  final ValueChanged<int> onTapped;
  final int sectionIndex;
  final String selectionTitle;

  const ToggleableSection({
    Key? key,
    required this.section,
    required this.items,
    required this.onTapped,
    required this.sectionIndex,
    required this.selectionTitle,
  }) : super(key: key);

  @override
  _ToggleableSectionState createState() => _ToggleableSectionState();
}

class _ToggleableSectionState extends State<ToggleableSection> {
  ValueNotifier<bool> _isExpanded = ValueNotifier<bool>(true);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isExpanded,
      builder: (context, isExpanded, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            // Toggleable Items
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isExpanded
                  ? ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: widget.items.length,
                      itemBuilder: (context, index1) {
                        bool isItem = widget.items[index1]['title'] == widget.selectionTitle;
                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HoverableIconTextButton(
                              iconName: widget.items[index1]['prefix_icon'],
                              iconColor: isItem ? AppThemes.fixColor1 : AppThemes.color8,
                              iconHeight: 16,
                              iconWidth: 16,
                              title: widget.items[index1]['title'],
                              titleStyle: AppThemes.frontStyle12()
                                  .copyWith(color: isItem ? AppThemes.fixColor1 : AppThemes.color8, fontWeight: isItem ? FontWeight.w500 : FontWeight.w400),
                              borderRadius: BorderRadius.circular(4),
                              hoverColor: isItem ? AppThemes.blueHoverColor : AppThemes.color5,
                              backgroundColor: isItem ? AppThemes.fixColor3 : AppThemes.canvasBg,
                              onTap: () {
                                widget.onTapped(index1);
                              },
                            ),
                            const SizedBox(height: 4),
                          ],
                        );
                      },
                    )
                  : Container(),
            ),

            const SizedBox(height: 30),
          ],
        );
      },
    );
  }
}

class HoverableIconTextButton extends StatefulWidget {
  final String? iconName;
  final Color? iconColor;
  final double? iconHeight;
  final double? iconWidth;
  final String? title;
  final TextStyle? titleStyle;
  final VoidCallback? onTap;
  final Color? hoverColor;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const HoverableIconTextButton({
    Key? key,
    this.iconName,
    this.iconColor,
    this.iconHeight,
    this.iconWidth,
    this.title,
    this.titleStyle,
    this.onTap,
    this.hoverColor = const Color(0xFFE0F7FA),
    this.backgroundColor = Colors.transparent,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.borderRadius = const BorderRadius.all(Radius.circular(4)),
  }) : super(key: key);

  @override
  State<HoverableIconTextButton> createState() => _HoverableIconTextButtonState();
}

class _HoverableIconTextButtonState extends State<HoverableIconTextButton> {
  bool _hovered = false;

  void _setHovered(bool value) {
    if (_hovered != value) {
      setState(() => _hovered = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedContainer(
          width: double.infinity,
          duration: const Duration(milliseconds: 150),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: _hovered ? widget.hoverColor : widget.backgroundColor,
            borderRadius: widget.borderRadius,
            border: Border.all(color: AppThemes.color5, width: 0.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              RSVGIcon(
                imagePath: "svg",
                imageName: widget.iconName,
                color: widget.iconColor,
                height: widget.iconHeight,
                width: widget.iconWidth,
              ),
              SizedBox(width: 10),
              RText(
                text: widget.title!,
                style: widget.titleStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
