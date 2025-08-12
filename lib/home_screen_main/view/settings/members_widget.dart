import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/extensions/extensions.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_common_dialog.dart' as rCommonbutton;
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/invite_member_bloc/invite_member_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/invite_member_bloc/invite_member_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_bloc/member_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/seo.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/models/get_project_response.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/hive_db_provider.dart';

import '../../../../../common/helper/navigation_helper.dart';
import '../../../../../core/common/commonwidget/nameBatch.dart';
import '../../../../../core/common/constants/api_constants.dart';
import '../../../../../core/r_widgets/r_dropdown.dart';
import '../../../../../core/r_widgets/r_svgicon.dart';
import '../../../../editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import '../../../models/search_invite_member.dart';
import '../../../models/user_role_data_model.dart';
import '../../../template/del_custom_popup.dart';
import '../../../utils/button_utils.dart';
import '../../../utils/title_utils.dart';
import '../../shimmer/members_shimmer.dart';
import '../create_project/invite_member_bloc/invite_member_event.dart';
import '../new_home/widgets/member_row_item.dart';
import '../project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'members_bloc/member_repo_model.dart';

class MembersWidget extends StatefulWidget {
  final int? projectId;
  final bool isProfile;
  final Project project;
  final String appName;
  const MembersWidget({super.key, this.isProfile = false, this.projectId, required this.project, required this.appName});

  @override
  State<MembersWidget> createState() => _MembersWidgetState();
}

class _MembersWidgetState extends State<MembersWidget> {
  String? selectedValue;
  // List<String> listItems = ['Can Edit', 'Can View', 'Admin'];
  List<String> listItems = ['Admin', 'Can Edit', 'Can View'];
  // List<String> listItems = ['admin', 'editor', 'viewer'];
  final TextEditingController _controller = TextEditingController();
  final ValueNotifier<List<SearchUser>> invitedMemberList = ValueNotifier([]);
  List<UserRoleData> roleList = [];
  bool _dropdownVisible = false;
  OverlayEntry? _overlayEntry;
  FocusNode focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();
  String? projectUrl;
  final GlobalKey _textFieldKey = GlobalKey();
  // Timer? _debounce;
  InviteMemberBloc? inviteMember;
  MembersBloc? membersBloc;
  String? projectId;
  bool? isWelcomePopup;
  List<SearchUser>? searchList;
  bool _editorButtonLoading = true;
  @override
  initState() {
    super.initState();
    inviteMember = BlocProvider.of<InviteMemberBloc>(context);
    membersBloc = BlocProvider.of<MembersBloc>(context);
    inviteMember?.add(FetchInviteMemberRole());
    CreateProjectData? data = ProjectDataStore().getProjectData();
    projectUrl = data?.projectUrl;
    projectId = data?.projectId;
    invitedMemberList.value = data?.invitedMemberList ?? [];
    searchList = inviteMember?.state.searchInvitedMemberList;
    int workSpaceId = getWorkSpaceId();
    membersBloc?.add(FetchMembers(projectId: widget.projectId!, workspaceId: workSpaceId));
  }

  @override
  void dispose() {
    _controller.dispose();
    focusNode.dispose();
    _overlayEntry?.remove();
    super.dispose();
  }

  int getWorkSpaceId() {
    try {
      List<Workspace>? items = context.read<WorkspaceBloc>().state.items;
      if (!checkEmpty(items)) {
        return context.read<WorkspaceBloc>().state.items.first.workspaceId;
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  bool isValidAndNotDuplicate(List<UserRoleData>? roleList, UserRoleData newRole) {
    return roleList != null && roleList.isNotEmpty && roleList.first.roleId?.isNotEmpty == true && !roleList.any((r) => r.roleId == newRole.roleId);
  }

  static const int indexFlex = 1;
  static const int userNameFlex = 4;
  // static const int emailFlex = 3;
  static const int lastLoginFlex = 3;
  static const int statusFlex = 2;
  static const int actionWidth = 2;

  @override
  Widget build(BuildContext context) {
    return RContainer(
      color: AppThemes.canvasBg,
      child: BlocConsumer<InviteMemberBloc, InviteMemberState>(
        listener: (context, state) {
          if (state is InviteMemberReloadState) {
            context.read<MembersBloc>().add(FetchMembers(projectId: widget.projectId!, workspaceId: getWorkSpaceId()));
          }
          if (state is InviteMemberSuccessState) {
            showToastMessage(context, true, state.successMessage);
          }
          if (state is MembersLoadSuccess) {
            setState(() {
              _editorButtonLoading = false;
            });
          }

          // print('Checking::: ${state.userRoleDataList![2].roleName}');
        },
        builder: (context, state) {
          return RColumn(
            children: [
              Expanded(
                child: RContainer(
                  bgColor: AppThemes.color2,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /* BlocBuilder<GetProjectBloc, ProjectState>(
                            builder: (context, state) {
                              return CommonHeader(
                                  text: state.items
                                          .firstWhere((e) =>
                                              e.cmsProjectId ==
                                              widget.projectId)
                                          .cmsProjectName ??
                                      "",
                                  onSave: () async {
                                    onMyDesignTemplateClick(
                                        _onSearch(state)[state.items.length],
                                        context);
                                  },
                                  projectId: widget.projectId ?? 0,
                                  );
                            },
                          ), */
                          (state is MembersLoadSuccess)
                              ? CommonHeader(
                            appName: widget.appName,
                            project: widget.project,
                            isLoading: true,
                          )
                              : CommonHeader(
                            appName: widget.appName,
                            project: widget.project,
                            isLoading: false,
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Divider(
                            color: AppThemes.color7,
                            height: 1,
                          ),
                          SizedBox(
                            height: 30.0,
                          ),
                          _buildHeader(),
                          const SizedBox(height: 30),
                          _buildTable(widget.projectId ?? 0, getWorkSpaceId()),
                          const SizedBox(height: 58),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTemplateText(text: "Members List", textType: TextType.headingTitle),
              const SizedBox(height: 5.0),
              CommonTemplateText(text: "Update members and roles here.", textType: TextType.headingSubTitle),
            ],
          ),
        ),
        CommonTemplateButton(
            onPressed: () {
              showAddMemberDialog(context);
            },
            text: '+  Add Members',
            buttonType: ButtonType.fillButton,
            buttonWidth: 130)
      ],
    );
  }

  ///Ui Tables for Memebers

  Widget _buildTable(int projectId, int workSpaceId) {
    return Column(
      children: [
        _buildTableHeader(),
        const SizedBox(height: 5),
        _buildMemberList(projectId, workSpaceId),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppThemes.color4, width: 1),
        borderRadius: BorderRadius.circular(4),
        color: AppThemes.color4,
      ),
      height: 45,
      child: Padding(
        padding: const EdgeInsets.only(left: 10, right: 20),
        child: Row(
          children: [
            // SizedBox(width: 10),
            _buildHeaderCellFirst('#', indexFlex),
            _buildHeaderCell('User Name', userNameFlex),
            // _buildHeaderCell('Email', emailFlex),
            _buildHeaderCell('Last Login', lastLoginFlex),
            _buildHeaderCell('Status', statusFlex),
            _buildHeaderCellForAction('Action', actionWidth),
            // SizedBox(width: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCellFirst(String text, int flex) {
    return SizedBox(
      width: 45,
      // color: Colors.red,
      child: CommonTemplateText(
        text: '#',
        textType: TextType.title,
      ),
    );
  }

  Widget _buildHeaderCell(String text, int flex) {
    return Expanded(
      flex: flex,
      child: CommonTemplateText(
        text: text,
        textType: TextType.title,
      ),
    );
  }

  Widget _buildHeaderCellForAction(String text, int actionWidth) {
    return SizedBox(
       width: 170,
      child: RText(
        text: text,
        style: AppThemes.frontStyle14().copyWith(
          fontWeight: FontWeight.w500,
          color: AppThemes.getColor9(context),
        ),
      ),
    );
  }

  Widget _buildMemberList(int projectId, int workSpaceId) {
    return BlocBuilder<MembersBloc, MembersState>(builder: (context, state) {
      if (state is MembersLoadSuccess) {
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.response.members.length,
          itemBuilder: (context, index) => _buildMemberRow(index, state.response.members, projectId, workSpaceId),
        );
      } else {
        return MembersShimmer();
      }
    });
  }

  Widget _buildMemberRow(int index, List<Member> members, int projectId, int workSpaceId) {
    final member = members[index];

    return MemberRowItem(
      children: [
        _buildMemberCellFirst('${index + 1}', indexFlex),
        // _buildUserCell(member.imgUrl , members[index].name),
        _buildUserCell(members[index].name, member.email, _getInitials(member.email), userNameFlex),
        // _buildMemberCell(member.email, emailFlex),
        // _buildMemberCell('2024-07-15, 10:23 AM', lastLoginFlex),
        _buildMemberCell(members[index].lastLogin ?? '', lastLoginFlex),
        // _buildMemberCell(member.access, lastLoginFlex),
        _buildStatusCell(members[index].accessStatus),
        _buildActionCell(member.id.toInt ?? 0, projectId, workSpaceId, member.access, actionWidth),
      ],
    );
  }

  Widget _buildMemberCell(String text, int flex) {
    return Expanded(
      flex: flex,
      child: CommonTemplateText(
        textType: TextType.subtitle,
        text: text,
      ),
    );
  }

  Widget _buildMemberCellFirst(String text, int flex) {
    return SizedBox(
      width: 45,
      child: CommonTemplateText(
        textType: TextType.subtitle,
        text: text,
      ),
    );
  }

  /* Old UI
 Widget _buildUserCell(String? url, String name) {
  return Builder(builder: (context) {
    return BlocBuilder<MembersBloc, MembersState>(builder: (context, state) {
      return Expanded(
        flex: userNameFlex,
        child: Row(
          children: [
            ClipOval(
              child: url != null && url.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: url,
                      width: 32,
                      height: 32,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 32,
                      height: 32,
                      color: AppThemes.appColor,
                      alignment: Alignment.center,
                      child: Text(
                        name.isNotEmpty ? name[0].toUpperCase() : '',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CommonTemplateText(
                text: name,
                textType: TextType.subtitle,
                style: TextStyle(color: AppThemes.color8),
              ),
            ),
          ],
        ),
      );
    });
  });
} */

  Widget _buildUserCell(String? name, String email, String batchTitle, int flex) {
  return Expanded(
    flex: flex,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center, // Centers vertically
      children: [
        NameBatch(
          fullName: batchTitle,
          height: 32,
          width: 32,
          isBoxShapeCircle: true,
        ),
        const SizedBox(width: 10),
        Flexible( // Constrain the text content to prevent overflow
          child: name?.isNotEmpty ?? false
              ? Column(
                  mainAxisSize: MainAxisSize.min, // Minimize vertical space
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RText(
                      text: name ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTypography.typoMediumStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color9,
                      ),
                    ),
                    RText(
                      text: email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTypography.typoMediumStyle12.copyWith(
                        color: AppThemes.color9.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                )
              : RText(
                  text: email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyleTypography.typoMediumStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppThemes.color9,
                  ),
                ),
        ),
      ],
    ),
  );
}

  Widget _buildStatusCell(String? status) {
    return Expanded(
      flex: statusFlex,
      child: CommonTemplateText(
        text: (status != null && status != '') ? status : '',
        // style: TextStyle(color: AppThemes.color3),
        textType: TextType.subtitle,
      ),
    );
  }

  Widget _buildActionCell(int loginUserId, int projectId, int workSpaceId, String access, int actionWidth) {
//   selectedValue = {
//   'admin': 'Admin',
//   'editor': 'Can Edit',
// }[access] ?? 'Can View';
// selectedValue = 'Admin';

// List<String> listItems = ['Can Edit', 'Can View', 'Admin'];
    // List<String> listItems = ['admin', 'editor', 'viewer'];
    return SizedBox(
      width: 170,
      child: Row(
        // width: 160,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          HoverBuilder(builder: (isHover) {
            return RDropdown<String>(
              dropdownMargin: const EdgeInsets.only(top: 5),
              itemBorderColor: AppThemes.color4,
              marginTop: 5,
              borderColor: AppThemes.color5,
              activeColor: Colors.transparent,
    
              dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
              padding: EdgeInsets.only(left: 14.0),
              margin: 0.0,
              iconWidth: 17,
              itemHoverColor: AppThemes.color7, //
              menuItemColor: AppThemes.color5,
              // padding: EdgeInsets.zero,
              hintPadding: const EdgeInsets.only(left: 8),
              marginRight: 0,
              isDashboard: true,
              height: 31,
              width: 89,
              alignment: Alignment.centerLeft,
              selectedValue: (access == 'admin')
                  ? 'Admin'
                  : (access == 'editor')
                  ? 'Can Edit'
                  : 'Can View',
              items: listItems,
              hint: listItems.first,
              defaultTextColor: AppThemes.getIconColor(),
              showCheckIcon: false,
              cornerRadius: 4,
              isSelectedEnable: true,
              bgColor: isHover ? AppThemes.color7 : AppThemes.color4,
              itemTextStyle: TextStyleTypography.typoMediumStyle12.copyWith(
                fontFamily: 'Inter',
                color: AppThemes.color9,
              ),
              style: TextStyleTypography.typoMediumStyle12.copyWith(
                fontFamily: 'Inter',
                color: AppThemes.color9,
              ),
    
              expandIcon: RSVGIcon(
                imageName: "direction_up",
                imagePath: "svg",
                width: 18,
                height: 18,
                color: AppThemes.getIconColor(),
              ),
              icon: RSVGIcon(
                imageName: "down_arrow",
                imagePath: "svg",
                width: 18,
                height: 18,
                color: AppThemes.getIconColor(),
              ),
              itemAsString: (item) => item,
              // onChanged: (value) => setState(() => access = value),
              onChanged: (value) {
                setState(() {
                  access = value;
                });
                context.read<InviteMemberBloc>().add(ChangeInviteMemberRole(projectId, loginUserId, access));
              },
            );
          }),
          const SizedBox(width: 10),
          Container(
            margin: EdgeInsets.only(top: 5),
            child: CommonTemplateButton(
              onPressed: () {
                showDeleteDialog(context, loginUserId, projectId, workSpaceId);
              },
              text: "Remove",
              buttonHeight: 31,
              buttonWidth: 66,
              buttonType: ButtonType.fillButton,
              backgroundColor: AppThemes.alertColor,
              hoverBgColor: AppThemes.redHoverColor,
            ),
          ),
          /* const SizedBox(width: 10),
          Flexible(
            flex: 2,
            child: IconButton(
              hoverColor: Colors.transparent,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              iconSize: 20,
              onPressed: () => showViewAccessDialog(context),
              icon: Icon(Icons.more_vert, color: AppThemes.color8),
            ),
          ), */
        ],
      ),
    );
  }

  ///Adding New Memebers to this role
  String? defaultRole({bool? needId, List<UserRoleData>? roleList}) {
    if (needId == true) {
      String? roleId = !checkEmpty(roleList) && !checkEmpty(roleList?.first) ? roleList?.first.roleId : "";
      return roleId;
    } else {
      String? roleName = !checkEmpty(roleList) && !checkEmpty(roleList?.first) ? roleList?.first.roleName : "";
      return roleName;
    }
  }

  Widget _addMember(double middleGap) {
    return ValueListenableBuilder(
      valueListenable: invitedMemberList,
      builder: (context, invitedMemberData, child) {
        return BlocBuilder<InviteMemberBloc, InviteMemberState>(
          builder: (context, state) {
            roleList = state.userRoleDataList ?? [];
            var results = state.searchInvitedMemberList ?? [];

            // Handle dropdown visibility
            WidgetsBinding.instance.addPostFrameCallback((_) {
              // Check if the email is valid and not already in invitedMemberData
              if (_controller.text.isNotEmpty && _controller.text.isValidEmail && invitedMemberData.where((element) => element.loginUserEmail == _controller.text).isEmpty) {
                // Show dropdown if either results are not empty or needAddEmail is true
                if (results.isNotEmpty || (state.needAddEmail ?? false)) {
                  if (!_dropdownVisible) {
                    // Create a new SearchUser for valid emails when API returns empty results
                    if (results.isEmpty && (state.needAddEmail ?? false)) {
                      results = [
                        SearchUser(
                          loginUserEmail: _controller.text,
                          userRole: defaultRole(roleList: roleList),
                          userRoleId: defaultRole(roleList: roleList, needId: true),
                        ),
                      ];
                    }
                    _showDropdown(results, _handleUserSelection);
                  }
                } else {
                  _hideDropdown();
                }
              } else {
                _hideDropdown();
              }
            });

            return Column(
              children: [
                SizedBox(height: 30),
                CompositedTransformTarget(link: _layerLink, child: _buildAutoFieldView(focusNode, _controller)),
                for (SearchUser item in invitedMemberData) _invitedMemberList(item, invitedMemberData),
                SizedBox(height: middleGap),
              ],
            );
          },
        );
      },
    );
  }

/* Old code
  Widget _addMember(double middleGap) {
    return ValueListenableBuilder(
      valueListenable: invitedMemberList,
      builder: (context, invitedMemberData, child) {
        return BlocBuilder<InviteMemberBloc, InviteMemberState>(
          builder: (context, state) {
            roleList = state.userRoleDataList ?? [];
            var results = state.searchInvitedMemberList ?? [];
            if ((state.needAddEmail ?? false) && _controller.text.isNotEmpty && _controller.text.isValidEmail) {
              if (invitedMemberData.where((element) => element.loginUserEmail == _controller.text).isEmpty) {
                final addData = SearchUser(
                  loginUserEmail: _controller.text,
                  userRole: defaultRole(roleList: roleList),
                  userRoleId: defaultRole(roleList: roleList, needId: true),
                );
                results = [];
                results.add(addData);
                if (results.isNotEmpty && _controller.text.isNotEmpty) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!_dropdownVisible) {
                      _showDropdown(results, _handleUserSelection);
                    }
                  });
                } else {
                  _hideDropdown();
                }
              } else {
                _controller.clear();
              }
              if (!checkEmpty(results)) {
                FocusScope.of(context).unfocus();
                FocusScope.of(context).requestFocus(focusNode);
              }
            } else {
              if (results.isNotEmpty && _controller.text.isNotEmpty) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!_dropdownVisible) {
                    _showDropdown(results, _handleUserSelection);
                  }
                });
              } else {
                _hideDropdown();
              }
            }

            return Column(
              children: [
                SizedBox(height: 30),
                CompositedTransformTarget(link: _layerLink, child: _buildAutoFieldView(focusNode, _controller)),
                for (SearchUser item in invitedMemberData) _invitedMemberList(item, invitedMemberData),
                SizedBox(height: middleGap),
              ],
            );
          },
        );
      },
    );
  }
*/

  Widget getNameBatch({String? name}) {
    return NameBatch(width: 40, height: 40, fullName: name, isBoxShapeCircle: true, bgColor: AppThemes.fixColor3);
  }

  /* ----------------------- The Search DropDown Widget ----------------------- */
  Widget _invitedMemberList(SearchUser item, List<SearchUser> invitedMemberData) {
    return RRow(marginBottom: 10, mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.center, children: [
      Expanded(
        child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.center, children: [
          getNameBatch(
              name: checkEmpty(item.loginUserProfileImage)
                  ? checkEmpty(item.loginUserName)
                  ? item.loginUserEmail
                  : item.loginUserName
                  : item.loginUserProfileImage),
          Flexible(
            child: RText(
              marginLeft: 16,
              maxLines: 1,
              text: (checkEmpty(item.loginUserName) ? item.loginUserEmail : item.loginUserName) ?? "",
              style: AppThemes.frontStyle16(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ]),
      ),
      // if (!checkEmpty(roleList) && !checkEmpty(roleList.first)) ...{
      if (!checkEmpty(roleList) && !checkEmpty(roleList.first) && roleList.any((role) => role.roleId == roleList.first.roleId)) ...{
        Row(
          children: [
            HoverBuilder(builder: (isHover) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RDropdown<UserRoleData>(
                    dropdownMargin: const EdgeInsets.only(top: 5),
                    itemHoverColor: AppThemes.color7,
                    menuItemColor: AppThemes.color5,
                    itemBorderColor: AppThemes.color4,
                    marginTop: 5,
                    dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
                    isDashboard: true,
                    showCheckIcon: false,
                    height: 32,
                    width: 95,
                    bgColor: isHover ? AppThemes.color4 : AppThemes.color7,
                    cornerRadius: 4,
                    iconWidth: 17,
                    padding: EdgeInsets.only(left: 14.0),
                    margin: 0.0,
                    hintPadding: EdgeInsets.only(left: 14),
                    alignment: Alignment.centerLeft,
                    expandIcon: RSVGIcon(imageName: "direction_up", imagePath: "svg", width: 18, height: 18, color: AppThemes.color9),
                    icon: RSVGIcon(imageName: "down_arrow", imagePath: "svg", width: 18, height: 18, color: AppThemes.color9),
                    borderColor: AppThemes.color5,
                    activeColor: Colors.transparent,
                    items: roleList,
                    hint: findUserRole(item.userRole ?? defaultRole(roleList: roleList) ?? "", roleList)?.roleName ?? "Can Edit",
                    selectedValue: findUserRole(item.userRole ?? defaultRole(roleList: roleList) ?? "", roleList),
                    itemAsString: (item) => item.roleName ?? "Editor",
                    onChanged: (value) {
                      item.userRole = value.roleName;
                      item.userRoleId = value.roleId;
                    },
                    style: AppThemes.frontStyle14().copyWith(color: AppThemes.color9),
                    hintStyle: AppThemes.frontStyle14().copyWith(color: AppThemes.color9), // added
                    itemTextStyle: AppThemes.frontStyle14().copyWith(
                      color: AppThemes.color9,
                    ),
                    defaultTextColor: AppThemes.color9,
                    marginRight: 10, // not present at main
                  ),
                ],
              );
            }),
            SizedBox(
              width: 10,
            ),
            if (true /*userList[index].role != "0"*/) ...{
              const SizedBox(
                width: 8,
              ),
              InkWell(
                onTap: () {
                  invitedMemberData.remove(item);
                  invitedMemberList.notifyListeners();
                },
                child: HoverBuilder(builder: (isHover) {
                  return RSVGIcon(
                    imageName: 'remove_icon',
                    imagePath: 'svg',
                    height: 16,
                    width: 16,
                    color: isHover ? AppThemes.errorColor : AppThemes.color9,
                  );
                }),
              )
            },
          ],
        ),
      }
    ]);
  }

  void _handleUserSelection(SearchUser selectedUser) {
    final currentList = invitedMemberList.value;
    if (!currentList.any((e) => e.loginUserEmail == selectedUser.loginUserEmail)) {
      selectedUser.userRole ??= defaultRole(roleList: roleList);
      selectedUser.userRoleId ??= defaultRole(roleList: roleList, needId: true);
      currentList.add(selectedUser);
      invitedMemberList.notifyListeners();
    }

    _controller.clear();
    focusNode.unfocus();

    Future.delayed(Duration(milliseconds: 100), () {
      _hideDropdown();
    });
  }

  Widget getDivider() {
    return RContainer(
      marginTop: 12,
      marginBottom: 12,
      height: 1,
      bgColor: AppThemes.color4,
    );
  }

  void _hideDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _dropdownVisible = false;
  }

  void _showDropdown(List<SearchUser> results, void Function(SearchUser) onSelect) {
    _overlayEntry?.remove();

    final renderBox = _textFieldKey.currentContext?.findRenderObject() as RenderBox?;
    final size = renderBox?.size;

    if (size == null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, 85),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: /*_buildAutoFillView(results, onSelect),*/
            StatefulBuilder(
              builder: (context, setState) {
                return _buildAutoFillView(results, onSelect);
              },
            ),
          ),
        ),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _overlayEntry != null) {
        Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
        _dropdownVisible = true;
        debugPrint("Dropdown shown");
      }
    });

    /* Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
    _dropdownVisible = true;
    debugPrint("Line no 159:- $_dropdownVisible"); */
  }

/* Old code
 void _showDropdown(
    List<SearchUser> results, void Function(SearchUser) onSelect) {
  _overlayEntry?.remove();

  final renderBox =
      _textFieldKey.currentContext?.findRenderObject() as RenderBox?;
  final size = renderBox?.size;

  if (size == null) return;

  _overlayEntry = OverlayEntry(
    builder: (context) => Positioned(
      width: size.width,
      child: CompositedTransformFollower(
        link: _layerLink,
        showWhenUnlinked: false,
        offset: Offset(0, 85),
        child: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(8),
          child: /*_buildAutoFillView(results, onSelect),*/
              StatefulBuilder(
            builder: (context, setState) {
              return _buildAutoFillView(results, onSelect);
            },
          ),
        ),
      ),
    ),
  );

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted && _overlayEntry != null) {
      Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
      _dropdownVisible = true;
      debugPrint("Dropdown shown");
    }
  });

  /* Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
  _dropdownVisible = true;
  debugPrint("Line no 159:- $_dropdownVisible"); */
}
*/

  Widget _buildAutoFillView(Iterable<SearchUser> options, AutocompleteOnSelected<SearchUser> onSelected) {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: AppThemes.color5,
        ),
        constraints: const BoxConstraints(maxHeight: 150, maxWidth: 550),
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: options.length,
          separatorBuilder: (_, __) => getDivider(),
          itemBuilder: (context, index) {
            SearchUser item = options.elementAt(index);
            return InkWell(
              onTap: () {
                onSelected(item);
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  getNameBatch(
                      name: checkEmpty(item.loginUserProfileImage)
                          ? checkEmpty(item.loginUserName)
                          ? item.loginUserEmail
                          : item.loginUserName
                          : item.loginUserProfileImage),
                  Flexible(
                    child: RColumn(
                      marginLeft: 10,
                      alignment: Alignment.centerLeft,
                      children: [
                        Visibility(
                          visible: !checkEmpty(item.loginUserName),
                          child: RText(
                            marginBottom: 0,
                            text: item.loginUserName ?? "",
                            style: AppThemes.frontStyle14(),
                            color: AppThemes.color9,
                          ),
                        ),
                        RText(
                          text: item.loginUserEmail ?? "",
                          style: AppThemes.frontStyle14(),
                          color: AppThemes.color9.withValues(alpha: 0.5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCopyLink(double middleGap, BuildContext context) {
    return HoverBuilder(builder: (isHover) {
      return Visibility(
        visible: !checkEmpty(projectUrl),
        child: Container(
          margin: EdgeInsets.only(bottom: middleGap),
          decoration: BoxDecoration(
            color: isHover ? AppThemes.color3 : AppThemes.color5,
            borderRadius: BorderRadius.circular(4),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: 'Invite members via a sharable link',
                    style: AppThemes.frontStyle14(),
                    color: AppThemes.color9,
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  RText(
                    text: 'Anyone with the link can view',
                    style: AppThemes.frontStyle12(),
                    color: AppThemes.color8,
                  )
                ],
              ),
              HoverBuilder(builder: (isHover) {
                return rCommonbutton.CommonButton(
                    color: isHover ? AppThemes.blueHoverColor : AppThemes.appColor,
                    textColor: AppThemes.color9,
                    text: 'Copy Link',
                    width: 123,
                    imageName: 'icon_link',
                    imagePath: 'icon',
                    onTap: checkEmpty(projectUrl)
                        ? null
                        : () async {
                      await Clipboard.setData(ClipboardData(text: projectUrl ?? ""));
                      showToastMessage(context, true, 'Link Successfully Copied');
                    });
              })
            ],
          ),
        ),
      );
    });
  }

  /* -------------------------- Search User TextField ------------------------- */
  Widget _buildAutoFieldView(FocusNode focusNode, TextEditingController controller) {
    Timer? debounce; // Add debounce timer

    return HoverBuilder(builder: (isHover) {
      return authTextField(
        labelText: 'Add Members',
        labelMiddleGap: 11,
        hintTextString: 'Search for a member to add',
        fillColor: AppThemes.color3,
        borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
        width: double.infinity,
        suffixIcon: Icon(Icons.search),
        context: context,
        maxLength: 254,
        key: _textFieldKey,
        controller: _controller,
        focusNode: focusNode,
        onChange: (value) {
          if (debounce?.isActive ?? false) debounce!.cancel();
          debounce = Timer(const Duration(milliseconds: 300), () {
            final projectBloc = BlocProvider.of<GetProjectBloc>(context);
            inviteMember?.add(InviteMemberSearchEvent(
              projectBloc.state.currentProjectId ?? "0",
              value.trim(),
            ));
          });
        },

        /*  onEditingComplete: () {
        // Optional: Handle when user presses "Enter"
        if (_controller.text.trim().isValidEmail) {
          final projectBloc = BlocProvider.of<GetProjectBloc>(context);
          inviteMember?.add(InviteMemberSearchEvent(
            projectBloc.state.currentProjectId ?? "0",
            _controller.text.trim(),
          ));
        }
      }, */
      );
    });
  }


  Future<void> onMyDesignTemplateClick(Project project, BuildContext context) async {
    await setHeaderData(project: project);
    String userId = await HiveDBService().hiveGetString(HiveConstants.userId) ?? "";
    ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(projectId: project.cmsProjectId.toString(), projectName: project.cmsProjectName, userId: userId));
    ProjectInfoData? data = ProjectInfoDataStore().getProjectInfoData();
    Constants.isCameBackFromPreviewSection = false;
    CustomNavigationHelper.router.go('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}', extra: {'id': ApiConstants.projectId, 'pageId': ApiConstants.pageId});
  }

  /* List<Project> _onSearch(ProjectState state) {
    final query = state.searchQuery?.toLowerCase().trim();
    if (query != null && query.isNotEmpty) {
      return state.items.where((item) => item.cmsProjectName?.toLowerCase().contains(query) ?? false).toList();
    }
    return state.items;
  } */

  ///Invite Members
  void showAddMemberDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          double middleGap = 30;
          return Dialog(
            backgroundColor: Colors.transparent,
            child: buildAddMembers(
              // onClose: isWelcomePopup == true ? null : () async {ProjectDataStore().closePopUp(needClearData: true); },
              middleGap: 0,
              context: context,
              title: 'Invite Members',
              subtitle: 'Add team members to collaborate seamlessly.',
              /* onSkip: () async {
                await _onSkip();
              }, */
              children: [
                _buildCopyLink(middleGap, context),
                _addMember(middleGap),
                RRow(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  HoverBuilder(builder: (isHover) {
                    return CommonTemplateButton(
                      buttonType: ButtonType.outlineButton,
                      buttonWidth: 270,
                      buttonHeight: 44,
                      // color: Colors.transparent,
                      textColor: isHover ? AppThemes.color9 : AppThemes.color8, text: 'Back',
                      borderColor: isHover ? AppThemes.color9 : AppThemes.color8,
                      onPressed: () async {
                        ProjectDataStore().closePopUp(needClearData: true);
                        // _setData();
                        // ProjectDataStore().closePopUp(needClearData: false);
                        // await ProjectDataStore().navigateProjectStep(createProjectStep: 1, isWelcomePopup: isWelcomePopup);
                      },
                    );
                  }),
                  SizedBox(width: 10),
                  HoverBuilder(builder: (isHover) {
                    return CommonTemplateButton(
                        buttonType: ButtonType.fillButton,
                        borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.appColor,
                        textColor: AppThemes.color9,
                        text: 'Invite',
                        buttonWidth: 270,
                        buttonHeight: 44,
                        onPressed: () async {
                          _setData();
                          if (invitedMemberList.value.isNotEmpty) {
                            inviteMember?.add(MembersSetupInviteMemberEvent(widget.projectId.toString(), invitedMemberList.value, isWelcomePopup));
                            invitedMemberList.value = [];
                            // context.read<MembersBloc>().add(FetchMembers(projectId: widget.projectId!, workspaceId: getWorkSpaceId()));

                            // ProjectDataStore().closePopUp(needClearData: true);
                            // ProjectDataStore().clearData();
                            // ProjectDataStore().closePopUp();
                            // Navigator.pop(context);
                          } else {
                            // Navigator.pop(context);
                          }
                          /* if (invitedMemberList.value.isNotEmpty) {
                                inviteMember?.add(AddProjectInviteMemberEvent(
                                    widget.projectId.toString(),
                                    invitedMemberList.value,
                                    isWelcomePopup));
                                    ProjectDataStore().closePopUp(needClearData: true);
                              } else {
                                Navigator.of(context).pop();
                                // await _onSkip();
                              } */
                        });
                  })
                ])
              ],
            ),
          );
        });
  }

  void showViewAccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          backgroundColor: AppThemes.color3,
          child: Container(
            padding: const EdgeInsets.all(16),
            width: 600,
            height: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'View Access',
                      style: TextStyleTypography.typoSemiBoldStyle24.copyWith(fontFamily: 'Inter', fontWeight: FontWeight.w600, color: AppThemes.getColor9(context)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Header row
                Row(
                  children: [
                    Expanded(
                        flex: 3,
                        child: Text('Direct access', style: TextStyleTypography.typoSemiBoldStyle18.copyWith(fontFamily: 'Inter', fontWeight: FontWeight.w600, color: AppThemes.getColor9(context)))),
                    Expanded(
                        flex: 2,
                        child: Text('Permissions', style: TextStyleTypography.typoSemiBoldStyle18.copyWith(fontFamily: 'Inter', fontWeight: FontWeight.w600, color: AppThemes.getColor9(context)))),
                    Expanded(
                        flex: 1, child: Text('Action', style: TextStyleTypography.typoSemiBoldStyle18.copyWith(fontFamily: 'Inter', fontWeight: FontWeight.w600, color: AppThemes.getColor9(context)))),
                  ],
                ),
                const Divider(color: Colors.white24, height: 16),

                _buildAccessRow(
                  initials: 'KS',
                  name: 'kuick_studio_nodejs',
                  avatarColor: AppThemes.lightBlueColor,
                  permission: 'Write',
                ),
                const SizedBox(height: 12),
                _buildAccessRow(
                  initials: 'NJ',
                  name: 'csdservice_nodejs',
                  avatarColor: AppThemes.lightGreenColor,
                  permission: 'Viewer',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAccessRow({
    required String initials,
    required String name,
    required Color avatarColor,
    required String permission,
  }) {
    final Color permissionColor = AppThemes.appColor;
    final double buttonHeight = 29;
    final double buttonWidth = 60;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Direct Access
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: avatarColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: CommonTemplateText(
                    text: initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CommonTemplateText(
                    text: name,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: AppThemes.lightColor5,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Permissions
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: buttonWidth,
                height: buttonHeight,
                child: Container(
                  decoration: BoxDecoration(
                    color: permissionColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  alignment: Alignment.center,
                  child: CommonTemplateText(
                    text: permission,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Action
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 66,
                height: buttonHeight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: AppThemes.alertColor,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: const Text(
                    'Remove',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showDeleteDialog(BuildContext context, int loginUserId, int projectId, int workSpaceId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return DelCustomPopup(
            title: "Delete Member",
            msg: "Do you want to delete the selected member?",
            onCancelTap: () {
              ProjectDataStore().closePopUp(needClearData: false);
            },
            onDeleteTap: () {
              context.read<MembersBloc>().add(RemoveMember(loginUserId: loginUserId, projectId: projectId, workSpaceId: workSpaceId));
            });
      },
    );
  }

  /* Future<void> _onSkip() async {
    _setData();
    ProjectDataStore().closePopUp(needClearData: false);
    await ProjectDataStore().navigateProjectStep(createProjectStep: 3, isWelcomePopup: isWelcomePopup);
  } */

  void _setData() {
    ProjectDataStore().setProjectData(
      CreateProjectData(
        isWelcomePopup: isWelcomePopup,
        invitedMemberList: invitedMemberList.value,
      ),
    );
  }

  String _getInitials(String name) {
    if (name.isEmpty) return "N/A";
    final parts = name.split(" ");
    return parts.map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();
  }
}

Widget buildAddMembers(
    {required double middleGap, required BuildContext context, required List<Widget> children, int whichStep = 1, String? title, String? subtitle, VoidCallback? onSkip, VoidCallback? onClose}) {
  return Center(
    child: Stack(
      children: [
        Container(
          padding: EdgeInsets.only(top: 50),
          width: 650,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: AppThemes.color2,
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 50, right: 50, left: 50),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RText(
                      text: title ?? "",
                      style: AppThemes.frontStyle18().copyWith(fontSize: 24),
                      color: AppThemes.color9,
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: RText(
                    text: subtitle ?? "",
                    style: AppThemes.frontStyle16(),
                    color: AppThemes.color8,
                  ),
                ),
                SizedBox(height: middleGap),
                for (Widget item in children) item
              ],
            ),
          ),
        ),
        Positioned(
          top: 20,
          right: 20,
          child: Visibility(
            visible: onClose != null,
            child: InkWell(
              onTap: onClose,
              borderRadius: BorderRadius.circular(4),
              child: HoverBuilder(builder: (isHover) {
                return Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: isHover ? AppThemes.color5 : Colors.transparent,
                    borderRadius: BorderRadius.circular(4), // rounded box
                  ),
                  child: RSVGIcon(
                    imageName: 'cross',
                    imagePath: 'svg',
                    height: 12,
                    width: 12,
                    color: isHover ? AppThemes.color9 : AppThemes.color9,
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    ),
  );
}
