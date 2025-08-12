import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/commonwidget/nameBatch.dart';
import 'package:website_builder/core/extensions/extensions.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_common_dialog.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_dropdown.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/invite_member_bloc/invite_member_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/invite_member_bloc/invite_member_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/invite_member_bloc/invite_member_state.dart';
import 'package:website_builder/features/select_template/models/search_invite_member.dart';
import 'package:website_builder/features/select_template/models/user_role_data_model.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';

class InviteMemberDialog extends StatefulWidget {
  final bool? isWelcomePopup;

  final int workspaceId;
  final int projectId;
  final String projectName;
  final String? projectDec;

  const InviteMemberDialog({super.key, this.isWelcomePopup = false, required this.workspaceId, required this.projectId, required this.projectName, this.projectDec});

  @override
  State<InviteMemberDialog> createState() => _InviteMemberDialogState();
}

class _InviteMemberDialogState extends State<InviteMemberDialog> {
  final ValueNotifier<List<SearchUser>> invitedMemberList = ValueNotifier([]);
  bool? isWelcomePopup;
  InviteMemberBloc? inviteMember;
  String? projectUrl;
  String? projectId;

  List<SearchUser>? searchList;
  Timer? _debounce;
  final TextEditingController _controller = TextEditingController();
  FocusNode focusNode = FocusNode();
  List<UserRoleData> roleList = [];
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _dropdownVisible = false;
  final GlobalKey _textFieldKey = GlobalKey();

  @override
  void initState() {
    inviteMember = BlocProvider.of<InviteMemberBloc>(context);
    inviteMember?.add(FetchInviteMemberRole());

    CreateProjectData? data = ProjectDataStore().getProjectData();
    projectUrl = data?.projectUrl;
    projectId = data?.projectId;
    isWelcomePopup = data?.isWelcomePopup ?? widget.isWelcomePopup;
    invitedMemberList.value = data?.invitedMemberList ?? [];
    searchList = inviteMember?.state.searchInvitedMemberList;
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    focusNode.dispose();
    _overlayEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double middleGap = 30;
    return buildStepHeader(
        onClose: isWelcomePopup == true
            ? null
            : () async {
                ProjectDataStore().closePopUp(needClearData: true);
              },
        middleGap: middleGap,
        context: context,
        title: 'Invite Members',
        subtitle: 'Add team members to collaborate seamlessly.',
        onSkip: () async {
          await _onSkip();
        },
        children: [
          _buildCopyLink(middleGap, context),
          _addMember(middleGap),
          RRow(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            HoverBuilder(builder: (isHover) {
              return CommonButton(
                width: 270,
                color: Colors.transparent,
                textColor: isHover ? AppThemes.color9 : AppThemes.color8,
                text: 'Back',
                borderColor: isHover ? AppThemes.color9 : AppThemes.color8,
                buttonType: ButtonType.outline,
                onTap: () async {
                  _setData();
                  ProjectDataStore().closePopUp(needClearData: false);
                  await ProjectDataStore().navigateProjectStep(
                      createProjectStep: 1,
                      isWelcomePopup: isWelcomePopup,
                      workspaceId: widget.workspaceId,
                      projectId: widget.projectId,
                      projectName: widget.projectName,
                      projectDec: widget.projectDec);
                },
              );
            }),
            SizedBox(width: 10),
            HoverBuilder(builder: (isHover) {
              return CommonButton(
                  color: isHover ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                  textColor: AppThemes.fixColor1,
                  text: 'Continue',
                  width: 270,
                  onTap: () async {
                    _setData();
                    await _onSkip();

                    if (invitedMemberList.value.isNotEmpty) {
                      ProjectDataStore().closePopUp(needClearData: false);
                      ProjectDataStore().navigateProjectStep(
                          createProjectStep: 3,
                          isWelcomePopup: isWelcomePopup,
                          workspaceId: widget.workspaceId,
                          projectId: widget.projectId,
                          projectName: widget.projectName,
                          projectDec: widget.projectDec,
                          invitedMemberList: invitedMemberList);
                    } else {
                      await _onSkip();
                    }
                    // inviteMember?.add(AddProjectInviteMemberEvent(projectId, invitedMemberList.value, isWelcomePopup));
                  });
            })
          ])
        ],
        whichStep: 2);
  }

  /* void _showDropdown(List<SearchUser> results, void Function(SearchUser) onSelect) {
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
            child: StatefulBuilder(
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

    Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
    _dropdownVisible = true;
    debugPrint("Line no 159:- $_dropdownVisible");
  } */

  void _showDropdown(List<SearchUser> results, void Function(SearchUser) onSelect) {
  _hideDropdown();

  final renderBox = _textFieldKey.currentContext?.findRenderObject() as RenderBox?;
  final size = renderBox?.size;

  if (size == null || !mounted) return;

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
          child: StatefulBuilder(
            builder: (context, setState) {
              return _buildAutoFillView(results, onSelect);
            },
          ),
        ),
      ),
    ),
  );

  Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
  _dropdownVisible = true;
  debugPrint("Dropdown shown");
}

void _hideDropdown() {
  if (_overlayEntry != null) {
    _overlayEntry!.remove();
    _overlayEntry = null;
  }
  _dropdownVisible = false;
  debugPrint("Dropdown hidden");
}

  /* void _hideDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _dropdownVisible = false;
  } */

  Future<void> _onSkip() async {
    _setData();
    ProjectDataStore().closePopUp(needClearData: false);
    await ProjectDataStore().navigateProjectStep(
        createProjectStep: 3, isWelcomePopup: isWelcomePopup, workspaceId: widget.workspaceId, projectId: widget.projectId, projectName: widget.projectName, projectDec: widget.projectDec);
  }

  Widget _buildCopyLink(double middleGap, BuildContext context) {
    return HoverBuilder(
        cursor: MouseCursor.defer,
        builder: (isHover) {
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
                  HoverBuilder(
                      cursor: MouseCursor.defer,
                      builder: (isHover) {
                        return CommonButton(
                          // color: isHover? AppThemes.blueHoverColor: AppThemes.fixColor3,
                          color: AppThemes.fixColor3.withValues(alpha: 0.4),
                          textColor: AppThemes.fixColor1,
                          text: 'Copy Link',
                          width: 123,
                          imageName: 'icon_link',
                          imagePath: 'icon',
                          /* onTap: checkEmpty(projectUrl)
                                ? null
                                : () async {
                                    await Clipboard.setData(ClipboardData(text: projectUrl ?? ""));
                                    // showToastMessage(context, true, 'Link Successfully Copied');
                                  } */
                          onTap: null,
                        );
                      })
                ],
              ),
            ),
          );
        });
  }

  /// add Member AutoComplete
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

/* if still error then add this
Widget _addMember(double middleGap) {
  return ValueListenableBuilder(
    valueListenable: invitedMemberList,
    builder: (context, invitedMemberData, child) {
      return BlocBuilder<InviteMemberBloc, InviteMemberState>(
        builder: (context, state) {
          roleList = state.userRoleDataList ?? [];
          var results = state.searchInvitedMemberList ?? [];

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            bool isValidInput = _controller.text.isNotEmpty &&
                _controller.text.isValidEmail &&
                invitedMemberData.where((element) => element.loginUserEmail == _controller.text).isEmpty;

            if (isValidInput) {
              if (results.isEmpty && (state.needAddEmail ?? false)) {
                results = [
                  SearchUser(
                    loginUserEmail: _controller.text,
                    userRole: defaultRole(roleList: roleList),
                    userRoleId: defaultRole(roleList: roleList, needId: true),
                  ),
                ];
              }

              if ((results.isNotEmpty || (state.needAddEmail ?? false)) && !_dropdownVisible) {
                _showDropdown(results, _handleUserSelection);
              }
            } else if (_dropdownVisible) {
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
*/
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

  String? defaultRole({bool? needId, List<UserRoleData>? roleList}) {
    if (needId == true) {
      String? roleId = !checkEmpty(roleList) && !checkEmpty(roleList?.first) ? roleList?.first.roleId : "";
      return roleId;
    } else {
      String? roleName = !checkEmpty(roleList) && !checkEmpty(roleList?.first) ? roleList?.first.roleName : "";
      return roleName;
    }
  }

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
      if (!checkEmpty(roleList) && !checkEmpty(roleList.first)) ...{
        Row(
          children: [
            HoverBuilder(builder: (isHover) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: isHover ? AppThemes.color4 : AppThemes.color7,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RDropdown<UserRoleData>(
                      itemHoverColor: AppThemes.color7,
                      dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
                      activeColor: AppThemes.color4,
                      menuItemColor: AppThemes.color5,
                      itemBorderColor: Colors.transparent,
                      padding: EdgeInsets.only(top: 5, bottom: 5),
                      hintPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      isDashboard: true,
                      showCheckIcon: false,
                      height: 31,
                      width: 97,
                      bgColor: isHover ? AppThemes.color4 : AppThemes.color7,
                      itemTextStyle: AppThemes.frontStyle12().copyWith(color: AppThemes.color9),
                      alignment: Alignment.topCenter,
                      selectedValue: item.userRole == null || item.userRole!.isEmpty ? null : findUserRole(item.userRole!, roleList),
                      hint: item.userRole ?? 'Admin',
                      hintStyle: TextStyle(
                        fontSize: 12,
                        height: 1.3,
                        color: AppThemes.color9,
                      ),
                      defaultTextColor: AppThemes.color9,
                      cornerRadius: 4,
                      expandIcon: RSVGIcon(
                        imageName: "direction_up",
                        imagePath: "svg",
                        width: 18,
                        height: 18,
                        color: AppThemes.color9,
                      ),
                      icon: RSVGIcon(
                        imageName: "down_arrow",
                        imagePath: "svg",
                        width: 18,
                        height: 18,
                        color: AppThemes.color9,
                      ),
                      itemAsString: (item) => item.roleName ?? "Editor",
                      items: roleList,
                      onChanged: (value) {
                        item.userRole = value.roleName;
                        item.userRoleId = value.roleId;
                      },
                    ),

                    /* RDropdown<UserRoleData>(
                        itemHoverColor: AppThemes.color7,
                        activeColor: AppThemes.color4,
                        menuItemColor: AppThemes.color5,
                        itemBorderColor: AppThemes.color4,
                        padding: EdgeInsets.only(top:5, bottom:5),
                        hintPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                        //marginRight: 10,
                        isDashboard: true,
                        showCheckIcon:false,
                        height: 32,
                        width: 92,
                        bgColor: isHover? AppThemes.color4:AppThemes.color7,
                        itemTextStyle: AppThemes.frontStyle12().copyWith(
                          color:AppThemes.color9,
                        ),
                        alignment: Alignment.topCenter,
                        selectedValue: item.userRole == null || item.userRole!.isEmpty
                            ? null
                            : findUserRole(item.userRole!, roleList),
                        hint: "Can Edit",

                        */ /*selectedValue: findUserRole(item.userRole ?? defaultRole(roleList: roleList) ?? "", roleList),
                        hint: findUserRole(item.userRole ?? defaultRole(roleList: roleList) ?? "", roleList)?.roleName ?? "Can Edit",*/ /*
                        items: roleList,
                        defaultTextColor:AppThemes.color9,
                        cornerRadius: 4,

                        expandIcon: RSVGIcon(
                          imageName: "direction_up",
                          imagePath: "svg",
                          width: 18,
                          height: 18,
                          color: AppThemes.color9,
                        ),
                        icon: RSVGIcon(
                          imageName: "down_arrow",
                          imagePath: "svg",
                          width: 18,
                          height: 18,
                          color: AppThemes.color9,
                        ),
                        itemAsString: (item) => item.roleName ?? "Editor",
                        onChanged: (value) {
                          item.userRole = value.roleName;
                          item.userRoleId = value.roleId;
                        },
                      ),*/
                  ],
                ),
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
            // Trigger the event for any input change, including empty or invalid emails
            inviteMember?.add(InviteMemberSearchEvent(
              projectBloc.state.currentProjectId ?? "0",
              value.trim(),
            ));
          });
        },
      );
    });
  }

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
                            marginBottom: 5,
                            text: item.loginUserName ?? "",
                            style: AppThemes.frontStyle16(),
                            color: AppThemes.color9,
                          ),
                        ),
                        /* RText(
                          text: item.loginUserEmail ?? "",
                          style: AppThemes.frontStyle16(),
                          color: AppThemes.color9,
                          overflow: TextOverflow.ellipsis,
                        ), */
                        Text(
                          item.loginUserEmail ?? "",
                          style: AppThemes.frontStyle16(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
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

  Widget getNameBatch({String? name}) {
    return NameBatch(
      width: 40,
      height: 40,
      fullName: name,
      isBoxShapeCircle: true,
      bgColor: AppThemes.fixColor3,
      textColor: AppThemes.color9,
    );
  }

  Widget getDivider() {
    return RContainer(
      marginTop: 12,
      marginBottom: 12,
      height: 1,
      bgColor: AppThemes.color4,
    );
  }

  /// add Member AutoComplete

  void _setData() {
    ProjectDataStore().setProjectData(
      CreateProjectData(
        isWelcomePopup: isWelcomePopup,
        invitedMemberList: invitedMemberList.value,
      ),
    );
  }
}
