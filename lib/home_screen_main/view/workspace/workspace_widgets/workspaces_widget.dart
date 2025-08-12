import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/commonwidget/nameBatch.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/home_screen_main.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workSpace_dialog/setup_workspace_dialog.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/select_template/settings/bloc/setting_bloc.dart';
import 'package:website_builder/features/select_template/utils/button_utils.dart';
import 'package:website_builder/features/theme/data.dart';

import '../../../../../../core/common/common_functions.dart';
import '../../../../../../core/r_widgets/r_row.dart';
import '../../../../../../hive_db_provider.dart';
import '../../../../template/del_custom_popup.dart';
import '../../../../utils/title_utils.dart';
import '../../../shimmer/workspace_list_shimmer.dart';
import '../../create_project/bloc/projectBloc.dart';
import '../../create_project/bloc/projectEvent.dart';
import '../../main_boards/dashboard_bloc/dashboard_bloc.dart';
import '../../main_boards/dashboard_bloc/dashboard_event.dart';
import '../../new_home/widgets/member_row_item.dart';
import '../workspace_project_bloc/workspace_event.dart';

class WorkspacesWidget extends StatefulWidget {
  final void Function(bool, String?)? onAddWorkspaceTap;
  final void Function(bool, String?, String?)? onEditWorkspaceRoleTap;
  final void Function()? onNewProjectTap;
  final String? Function(String?)? validate;
  final bool isValidationRequired;
  final bool isProfile;
  final void Function(TextEditingController controller)? onTap;
  const WorkspacesWidget({
    super.key,
    this.onAddWorkspaceTap,
    this.onEditWorkspaceRoleTap,
    this.onNewProjectTap,
    this.isProfile = false,
    this.validate,
    this.isValidationRequired = true,
    this.onTap,
  });

  @override
  State<WorkspacesWidget> createState() => _WorkspacesWidgetState();
}

class _WorkspacesWidgetState extends State<WorkspacesWidget> {
  // int _currentPage = 1;
  // final int _itemsPerPage = 10;

  WorkspaceBloc? workspaceBloc;
  // final _formKey = GlobalKey<FormState>();
  // final TextEditingController _controller = TextEditingController();
  // final TextEditingController _urlController = TextEditingController();
  late ValueNotifier<bool> isUrlVisible;
  // final _createFieldKey = GlobalKey<FormFieldState>();
  // var headers, token, userId, prj, email, password, userName;
  var createWorkspaceValue = "";
  var createWorkspaceUrlValue = "";
  String currentWorkspaceName = "";
  final workspaceType = ['Personal', 'Business', 'Enterprise', 'Agency', 'Other'];
  String returnType = 'Personal';
  // final _urlFieldKey = GlobalKey<FormFieldState>();
  // bool _dragging = false;
  String? keyImageUrl;
  GetSettingBloc? settingBloc;
  bool isUploadClick = true;
  bool isError = false;
  // final TextEditingController _nameTextController = TextEditingController();
  // final TextEditingController _emailTextController = TextEditingController();
  // final TextEditingController _editNameTextController = TextEditingController();

  @override
  initState() {
    settingBloc = BlocProvider.of<GetSettingBloc>(context);
    // workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
    // workspaceBloc?.add(FetchWorkspaceEvent());
    // workspaceBloc?.add(FetchWorkspaceType());
    isUrlVisible = ValueNotifier(false);
    returnType = workspaceType[0];
    super.initState();
  }

// Flex ratios for columns (must match between header and rows)
  static const int workspaceNameFlex = 3;
  static const int workspaceTypeFlex = 2;
  static const int yourProjectFlex = 2;
  // static const int roleFlex = 2;
  // static const int teamSizeFlex = 2;
  static const int createdDateFlex = 3;
  static const double actionWidth = 110;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WorkspaceBloc, WorkspaceState>(
        builder: (context, state) {
          return RContainer(
            color: AppThemes.color2,
            height: double.infinity,
            width: double.infinity,
            child: RColumn(
              children: [
                Expanded(
                  child: RContainer(
                    bgColor: AppThemes.color2,
                    paddingLeft: 30,
                    paddingRight: 30,
                    paddingTop: 30,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        widget.isProfile
                            ? SizedBox.shrink()
                            : RRow(
                                children: [
                                  HoverBuilder(builder: (isHover) {
                                    return InkWell(
                                      onTap: () {
                                        leftItemName.value = "All Projects";
                                        context.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
                                      },
                                      child: Container(
                                        decoration: !isHover
                                            ? null
                                            : BoxDecoration(
                                                border: Border(
                                                  bottom: BorderSide(
                                                    color: AppThemes.color9,
                                                    width: 1.0,
                                                  ),
                                                ),
                                              ),
                                        child: RRow(
                                          children: [
                                            RSVGIcon(
                                              imageName: "arrow_left_icon",
                                              imagePath: "svg",
                                              height: 20.0,
                                              width: 20.0,
                                              boxFit: BoxFit.fitWidth,
                                              color: AppThemes.color9,
                                            ),
                                            const SizedBox(width: 4.0),
                                            CommonTemplateText(text: 'Workspace', textType: TextType.headingTitle),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                                  const Spacer(),
                                  CommonTemplateButton(
                                    onPressed: () {
                                      Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                                      WidgetsBinding.instance.addPostFrameCallback((_) async {
                                        await showDialog(
                                            barrierDismissible: false,
                                            context: context,
                                            builder: (context) => SetupWorkspace(isShowClose: true, isWelcomePopUp: false));
                                      });
                                    },
                                    text: "New Workspace",
                                    buttonType: ButtonType.fillButton,
                                    backgroundColor: AppThemes.appBlueColor,
                                  ),
                                ],
                              ),
                        Padding(
                          padding: const EdgeInsets.only(left: 2, top: 2),
                          child: CommonTemplateText(
                            textType: TextType.headingSubTitle,
                            text: 'Overview to track your workspace essentials at a glance.',
                          ),
                        ),
                        SizedBox(height: 30),
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(4)), color: AppThemes.color4),
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 13.5,
                                  right: 13.5,
                                ),
                                child: Row(
                                  children: [
                                    _buildHeaderCell('Workspace Name', workspaceNameFlex),
                                    _buildHeaderCell('Workspace Type', workspaceTypeFlex),
                                    _buildHeaderCell('Projects', yourProjectFlex),
                                    /* _buildHeaderCell('Role', roleFlex),
                                    _buildHeaderCell('Team Size', teamSizeFlex), */
                                    _buildHeaderCell('Created Date', createdDateFlex),
                                    _buildHeaderCellForAction('Action', actionWidth),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Expanded(child: SingleChildScrollView(child: state.isLoading ? WorkSpaceShimmer() : _buildMemberList(state.items, state))),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

/*
  Widget _buildPageNumber(int page) {
    return InkWell(
      onTap: () {
        setState(() {
          _currentPage = page;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _currentPage == page ? AppThemes.getBackgroundColor() : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: RText(
          text: '$page',
          style: TextStyleTypography.typoMediumStyle14.copyWith(
            color: _currentPage == page ? Colors.white : Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
*/

  workSpaceEdit(Workspace item) {
    Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await showDialog(
          barrierColor: AppThemes.canvasBg.withValues(alpha: 0.75),
          barrierDismissible: false,
          context: context,
          builder: (context) => SetupWorkspace(
                isShowClose: true,
                isWelcomePopUp: false,
                item: item,
              ));
    });
  }

  Widget _buildHeaderCell(String text, int flex) {
    return Expanded(
      flex: flex,
      child: RText(
        text: text,
        style: TextStyleTypography.typoMediumStyle14.copyWith(
          fontWeight: FontWeight.w400,
        ),
        color: AppThemes.color9,
      ),
    );
  }

  Widget _buildHeaderCellForAction(String text, double actionWidth) {
    return RText(
      width: actionWidth,
      text: text,
      style: TextStyleTypography.typoMediumStyle14.copyWith(
        fontWeight: FontWeight.w400,
      ),
      color: AppThemes.color9,
    );
  }

  Widget _buildMemberList(List<Workspace> items, WorkspaceState state) {
    return ListView.builder(
      padding: EdgeInsets.only(bottom: 30),
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(), //NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildMemberRow(items[index], state, index),
    );
  }

  Widget _buildMemberRow(Workspace item, WorkspaceState state, int index) {
    return MemberRowItem(
      children: [
        _buildUserCell(
          item.workspaceName ?? "",
          !checkEmpty(item.workspaceLogo) ? item.workspaceLogo! : (item.workspaceName ?? ""),
          workspaceNameFlex,
          state,
          index,
        ),
        _buildMemberCell(item.workspaceType ?? "", workspaceTypeFlex),
        _buildMemberCell(item.workspaceProjectCount.toString(), yourProjectFlex),
        /* _buildMemberCell("", roleFlex),
        _buildMemberCell("" ?? "", teamSizeFlex), */
        _buildMemberCell(item.createdAt ?? "", createdDateFlex),
        _buildActionCell(context, item),
      ],
    );
  }

  Widget _buildMemberCell(String text, int flex) {
    return Expanded(
      flex: flex,
      child: Row(
        children: [
          RText(
            text: text,
            style: TextStyleTypography.typoMediumStyle12.copyWith(fontFamily: 'Inter', fontWeight: FontWeight.w500),
            color: AppThemes.color8,
          ),
          SizedBox(
            width: 10,
          )
        ],
      ),
    );
  }

  Widget _buildUserCell(String text, String batchTitle, int flex, WorkspaceState state, int index) {
    return Expanded(
      flex: flex,
      child: Row(
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: (!checkEmpty(batchTitle) && batchTitle.contains('://')) ? Colors.transparent : ColorConstants.information0,
            ),
            child: NameBatch(
              fullName: batchTitle,
            ),
          ),
          const SizedBox(width: 14),

          /// Wrap the whole text section in Expanded to give proper constraints
          Expanded(
            child: HoverBuilder(builder: (isHovered) {
              return Container(
                padding: EdgeInsets.zero,
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(
                    /* border: Border(
                    bottom: BorderSide(
                      // color: isHovered ? AppThemes.blueHoverColor : Colors.transparent,
                      width: 1.0,
                    ),
                  ), */
                    ),
                child: GestureDetector(
                  /* onTap: state.items.first.workspaceId != state.items[index].workspaceId
                      ? () {
                          Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                        }
                      : () async {
                          /* old code
                         await HiveDBService().hiveRemSetString(
                            HiveConstants.currentWorkspaceId,
                            state.items[index].workspaceId.toString(),
                          );
                          await Future.delayed(Duration.zero).then((_) {
                            if (!mounted) return;
                            final workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
                            workspaceBloc.add(WorkspaceUpdateEvent(state.items[index].workspaceId ?? 0));
                          });
                          if (!mounted) return;
                          Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                          EasyLoading.show();
                          await Future.delayed(Duration.zero).then((_) {
                            if (!mounted) return;
                            final projectBloc = BlocProvider.of<GetProjectBloc>(context);
                            projectBloc.add(FetchWorkspaceProjectDataEvent(state.items[index].workspaceId ?? 0));
                          });
                          leftItemName.value = "All Projects";
                          if (!mounted) return; */

                          await HiveDBService().hiveSetString(
                            HiveConstants.currentWorkspaceId,
                            state.items[index].workspaceId.toString(),
                          );
                          await Future.delayed(Duration.zero).then((_) {
                            if (!mounted) return;
                            final workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
                            workspaceBloc.add(WorkspaceUpdateEvent(state.items[index].workspaceId));
                          });
                          if (!mounted) return;
                          Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                          await Future.delayed(Duration.zero).then((_) {
                            if (!mounted) return;
                            final projectBloc = BlocProvider.of<GetProjectBloc>(context);
                            projectBloc.add(FetchWorkspaceProjectDataEvent(state.items[index].workspaceId));
                          });
                          leftItemName.value = "All Projects";
                          if (!mounted) return;

                          context.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
                          EasyLoading.dismiss();
                        }, */

                  /* onTap: () async {
                       final workspaceIdStr = state.items[index].workspaceId.toString();

                     
                      await HiveDBService().hiveSetString(
                      HiveConstants.currentWorkspaceId,
                      state.items[index].workspaceId.toString(),
                    );
                  
                    await Future.delayed(Duration.zero).then((_) {
                      if (!mounted) return;
                      final workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
                      workspaceBloc.add(WorkspaceUpdateEvent(state.items[index].workspaceId));
                    });
                    if (!mounted) return;
                    Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                    await Future.delayed(Duration.zero).then((_) {
                      if (!mounted) return;
                      final projectBloc = BlocProvider.of<GetProjectBloc>(context);
                      projectBloc.add(FetchWorkspaceProjectDataEvent(state.items[index].workspaceId));
                    });
                    leftItemName.value = "All Projects";
                    if (!mounted) return;
                  

                    context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(int.tryParse(workspaceIdStr) ?? 0));
                    context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workspaceIdStr) ?? 0));

                    context.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
                    EasyLoading.dismiss();
                  }, */
                  onTap: () async {
                    final workspaceIdStr = state.items[index].workspaceId.toString();
                    final workspaceId = state.items[index].workspaceId;

                    // sve workspace id to Hive
                    await HiveDBService().hiveSetString(
                      HiveConstants.currentWorkspaceId,
                      workspaceIdStr,
                    );

                    // navigate back to root
                    if (mounted) {
                      Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                    }

                    // update workspace bloc
                    /*  if (mounted) {
                      BlocProvider.of<WorkspaceBloc>(context).add(WorkspaceUpdateEvent(workspaceId));
                    }
 */
                    // fetch workspace project data
                    if (mounted) {
                      BlocProvider.of<GetProjectBloc>(context).add(FetchWorkspaceProjectDataEvent(workspaceId));
                    }

                    leftItemName.value = "All Projects";

                    if (mounted) {
                      final parsedWorkspaceId = int.tryParse(workspaceIdStr) ?? 0;
                      context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(parsedWorkspaceId));
                      context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(parsedWorkspaceId));
                      context.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
                    }

                    EasyLoading.dismiss();
                  },
                  child: Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.0,
                      fontWeight: FontWeight.w400,
                      color: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                      decoration: isHovered ? TextDecoration.underline : TextDecoration.none,
                      decorationColor: isHovered ? AppThemes.blueHoverColor : Colors.transparent,
                      decorationThickness: 2.0,
                    ),
                    textHeightBehavior: const TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                  ),
                ),
              );
            }),
          ),

          const SizedBox(width: 10),
        ],
      ),
    );
  }

/*
  Widget _buildUserCell(String text, String batchTitle, int flex, WorkspaceState state, int index) {
    return Expanded(
      flex: flex,
      child: Row(
        children: [
          Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                // color: ColorConstants.information0,
                color: (!checkEmpty(batchTitle) && batchTitle.contains('://')) ? Colors.transparent : ColorConstants.information0,
              ),
              child: NameBatch(
                fullName: batchTitle,
              )),
          const SizedBox(
            width: 14,
          ),
          Expanded(
            child: Row(
              children: [
                HoverBuilder(builder: (isHovered) {
                  return Container(
                    padding: EdgeInsets.zero,
                    margin: EdgeInsets.zero,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: isHovered ? AppThemes.blueHoverColor : Colors.transparent,
                          width: 1.0,
                        ),
                      ),
                    ),
                    child: GestureDetector(
                      onTap: state.items.first.workspaceId == state.items[index].workspaceId
                          ? () {
                              Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                            }
                          : () async {
                              await HiveDBService().hiveSetString(HiveConstants.currentWorkspaceId, state.items[index].workspaceId.toString());
                              await Future.delayed(Duration(seconds: 0)).then((value) {
                                if (!mounted) return;
                                WorkspaceBloc workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
                                workspaceBloc.add(WorkspaceUpdateEvent(state.items[index].workspaceId ?? 0));
                              });
                              if (!mounted) return;
                              Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
                              EasyLoading.show();
                              await Future.delayed(Duration(seconds: 0)).then((value) {
                                if (!mounted) return;
                                GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
                                projectBloc.add(FetchWorkspaceProjectDataEvent(state.items[index].workspaceId ?? 0));
                              });

                              leftItemName.value = "All Projects";
                              if (!mounted) return;
                              context.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));

                              EasyLoading.dismiss();
                            },
                      child: Expanded(
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.0,
                            fontWeight: FontWeight.w400,
                            color: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          textHeightBehavior: const TextHeightBehavior(
                            applyHeightToFirstAscent: false,
                            applyHeightToLastDescent: false,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          SizedBox(
            width: 10,
          )
        ],
      ),
    );
  }
*/

  Widget _buildActionCell(BuildContext context, Workspace item) {
    return RRow(
      width: actionWidth,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTemplateButton(
          buttonType: ButtonType.fillButton,
          onPressed: () {
            workSpaceEdit(item);
          },
          text: "Edit",
          buttonWidth: 42,
          buttonHeight: 31,
          backgroundColor: AppThemes.appColor,
          hoverBgColor: AppThemes.blueHoverColor,
        ),
        const SizedBox(
          width: 10.0,
        ),
        CommonTemplateButton(
          buttonType: ButtonType.fillButton,
          onPressed: () {
            showDeleteDialog(context, item);
          },
          text: "Delete",
          buttonWidth: 57,
          backgroundColor: AppThemes.errorColor,
          hoverBgColor: AppThemes.redHoverColor,
        ),
      ],
    );
  }
}

void showDeleteDialog(BuildContext context, Workspace item) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return DelCustomPopup(
          title: "Delete Item",
          onCancelTap: () {},
          onDeleteTap: () {
            WorkspaceBloc workspaceBloc = BlocProvider.of<WorkspaceBloc>(context);
            workspaceBloc.add(DeleteWorkspaceEvent(item.workspaceId));
          });
    },
  );
}
