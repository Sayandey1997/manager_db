import 'package:flutter/material.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/create_project_widgets/create_project.dart';
import 'package:website_builder/features/select_template/models/search_invite_member.dart';
import 'package:website_builder/features/theme/data.dart';

import '../../../../../../core/common/commonwidget/steps.dart';
import 'add_domain.dart';
import 'invite_member.dart';

class CreateProjectStep extends StatefulWidget {
  final bool? isWelcomePopup;
  final int? createProjectStep;

  final int? workspaceId;
  final int? projectId;
  final String? projectName;
  final String? projectDec;

  final ValueNotifier<List<SearchUser>>? invitedMemberList;

  const CreateProjectStep({super.key, this.isWelcomePopup = false, this.createProjectStep = 1, this.workspaceId, this.projectId, this.projectName, this.projectDec, this.invitedMemberList});

  @override
  State<CreateProjectStep> createState() => _CreateProjectStepState();
}

class _CreateProjectStepState extends State<CreateProjectStep> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.createProjectStep == 1) {
      return CreateProjectDialog(isWelcomePopup: widget.isWelcomePopup);
    } else if (widget.createProjectStep == 2) {
      return InviteMemberDialog(
          /*isWelcomePopup: widget.isWelcomePopup*/ projectDec: widget.projectDec, projectId: widget.projectId ?? 0, projectName: widget.projectName ?? '', workspaceId: widget.workspaceId ?? 0);
    } else if (widget.createProjectStep == 3) {
      return AddDomainDialog(
          isWelcomePopup: widget.isWelcomePopup,
          projectDec: widget.projectDec,
          projectId: widget.projectId ?? 0,
          projectName: widget.projectName ?? '',
          workspaceId: widget.workspaceId ?? 0,
          invitedMemberList: widget.invitedMemberList);
    }
    return SizedBox();
  }
}

Widget buildStepHeader(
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
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, spacing: 20, children: [
                  if (whichStep == 1) ...[
                    createProjectSectionItem('01', 'Project Name', true, false),
                    createProjectSectionItem('02', 'Invite', false, false),
                    createProjectSectionItem('03', 'Domain', false, false),
                  ] else if (whichStep == 2) ...[
                    createProjectSectionItem('01', 'Project Name', true, true),
                    createProjectSectionItem('02', 'Invite', true, false),
                    createProjectSectionItem('03', 'Domain', false, false),
                  ] else if (whichStep == 3) ...[
                    createProjectSectionItem('01', 'Project Name', true, true),
                    createProjectSectionItem('02', 'Invite', true, true),
                    createProjectSectionItem('03', 'Domain', true, false),
                  ]
                ]),
                SizedBox(height: middleGap),
                Divider(height: 1, color: AppThemes.color4.withValues(alpha: 0.3)),
                SizedBox(height: middleGap),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RText(
                      text: title ?? "",
                      style: AppThemes.frontStyle18().copyWith(fontSize: 24),
                      color: AppThemes.color9,
                    ),
                    Visibility(
                      visible: onSkip != null,
                      child: InkWell(
                        onTap: onSkip,
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: HoverBuilder(builder: (isHovered) {
                            return Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: isHovered ? AppThemes.blueHoverColor : Colors.transparent,
                                  ),
                                ),
                              ),
                              child: RText(
                                text: 'Skip',
                                style: AppThemes.frontStyle14(),
                                color: isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                              ),
                            );
                          }),
                        ),
                      ),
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

class CreateProjectData {
  final bool? isWelcomePopup;
  final String? projectName;
  final String? projectId;
  final String? workspaceId;
  final String? decription;
  final String? projectUrl;
  final List<SearchUser>? invitedMemberList;
  final String? domainName;

  const CreateProjectData({
    this.isWelcomePopup,
    this.projectName,
    this.projectId,
    this.workspaceId,
    this.decription,
    this.projectUrl,
    this.invitedMemberList,
    this.domainName,
  });

  CreateProjectData copyWith({
    bool? isWelcomePopup,
    String? projectName,
    String? projectId,
    String? workspaceId,
    String? decription,
    String? projectUrl,
    List<SearchUser>? invitedMemberList,
    String? domainName,
  }) {
    return CreateProjectData(
      isWelcomePopup: isWelcomePopup ?? this.isWelcomePopup,
      projectName: projectName ?? this.projectName,
      projectId: projectId ?? this.projectId,
      workspaceId: workspaceId ?? this.workspaceId,
      decription: decription ?? this.decription,
      projectUrl: projectUrl ?? this.projectUrl,
      invitedMemberList: invitedMemberList ?? this.invitedMemberList,
      domainName: domainName ?? this.domainName,
    );
  }
}

class ProjectDataStore {
  static final ProjectDataStore _instance = ProjectDataStore._internal();

  factory ProjectDataStore() => _instance;

  ProjectDataStore._internal();

  CreateProjectData? _data;

  void setProjectData(CreateProjectData newData) {
    _data = _data?.copyWith(
          isWelcomePopup: newData.isWelcomePopup,
          projectName: newData.projectName,
          projectId: newData.projectId,
          workspaceId: newData.workspaceId,
          decription: newData.decription,
          projectUrl: newData.projectUrl,
          invitedMemberList: newData.invitedMemberList,
          domainName: newData.domainName,
        ) ??
        newData;
  }

  CreateProjectData? getProjectData() => _data;

  void clearData() {
    _data = null;
  }

  void closePopUp({bool? needClearData}) {
    if (needClearData == true) {
      _data = null;
    }
    Navigator.of(globalContext, rootNavigator: true).popUntil((route) => route.isFirst);
  }

  Future<void> navigateProjectStep(
      {required int createProjectStep, bool? isWelcomePopup, int? projectId, String? projectName, int? workspaceId, ValueNotifier<List<SearchUser>>? invitedMemberList, String? projectDec}) async {
    await Future.delayed(Duration.zero, () {
      showDialog(
          barrierDismissible: false,
          context: globalContext,
          builder: (context) => CreateProjectStep(
                isWelcomePopup: isWelcomePopup ?? false,
                createProjectStep: createProjectStep,
                projectId: projectId,
                projectName: projectName,
                workspaceId: workspaceId,
                invitedMemberList: invitedMemberList,
                projectDec: projectDec,
              ));
    });
  }
}
