import 'package:flutter/material.dart';
import 'package:website_builder/core/common/commonwidget/steps.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/Branding.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/CreatePage.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/SetUpProject.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';


class ProjectHeadInfoStep extends StatefulWidget {
  final bool isWelcomePopup;
  final int projectHeadInfoStep;

  const ProjectHeadInfoStep({super.key, this.isWelcomePopup = false, this.projectHeadInfoStep = 1});

  @override
  State<ProjectHeadInfoStep> createState() => _ProjectHeadInfoStepState();
}

class _ProjectHeadInfoStepState extends State<ProjectHeadInfoStep> {

  @override
  Widget build(BuildContext context) {
    if (widget.projectHeadInfoStep == 1) {
      return Container(
        color: AppThemes.canvasBg.withValues(alpha: 0.75),
          child: SetUpProjectDialog(isWelcomePopup: widget.isWelcomePopup));
    } else if (widget.projectHeadInfoStep == 2) {
      return Container(
          color: AppThemes.canvasBg.withValues(alpha: 0.75),
          child: BrandingDialog(isWelcomePopup: widget.isWelcomePopup));
    } else if (widget.projectHeadInfoStep == 3) {
      return Container(
          color: AppThemes.canvasBg.withValues(alpha: 0.75),
          child: CreatePageDialog(isWelcomePopup: widget.isWelcomePopup));
    }
    return SizedBox();
  }
}

Widget buildStepProjectHeader(
    {required double middleGap, required BuildContext context, required List<Widget> children, int whichStep = 1, String? title, String? subtitle, VoidCallback? onSkip, VoidCallback? onClose}) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 75),
    child: Center(
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.only(top: 50),
            width: 800,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: AppThemes.color2,
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 50, left: 50, right: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, spacing: 20, children: [
                    if (whichStep == 1) ...[
                      createProjectSectionItem('01', 'Setup Your Project', true, false),
                      createProjectSectionItem('02', 'Your Branding ', false, false),
                      createProjectSectionItem('03', 'Create Page', false, false),
                    ] else if (whichStep == 2) ...[
                      createProjectSectionItem('01', 'Setup Your Project', true, true),
                      createProjectSectionItem('02', 'Your Branding ', true, false),
                      createProjectSectionItem('03', 'Create Page', false, false),
                    ] else if (whichStep == 3) ...[
                      createProjectSectionItem('01', 'Setup Your Project', true, true),
                      createProjectSectionItem('02', 'Your Branding ', true, true),
                      createProjectSectionItem('03', 'Create Page', true, false),
                    ]
                  ]),
                  SizedBox(height: middleGap),
                  Divider(height: 1, color: AppThemes.getTabTextColor().withValues(alpha: 0.3)),
                  SizedBox(height: middleGap),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RText(
                        text: title ?? "",
                        style: AppThemes.frontStyle18(),
                        color: AppThemes.getIconColor(),
                      ),
                      Visibility(
                        visible: onSkip != null,
                        child: InkWell(
                          onTap: onSkip,
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: HoverBuilder(
                              builder: (isHover) {
                                return Container(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: isHover? AppThemes.blueHoverColor : Colors.transparent,),
                                    ),
                                  ),
                                  child: RText(
                                    text: 'Skip',
                                    style: AppThemes.frontStyle14(),
                                    color: isHover?  AppThemes.blueHoverColor : AppThemes.infoShade2,
                                  ),
                                );
                              }
                            ),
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
                child: RSVGIcon(
                  imageName: 'cross',
                  imagePath: 'svg',
                  height: 12,
                  width: 12,
                  color: AppThemes.getIconColor(),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class ProjectInfoData {
  final bool? isWelcomePopup;
  final String? projectName;
  final String? projectId;
  final String? userId;
  final String? workspaceId;
  final List<String>? choosePlatformType;
  final List<String>? prfLang;
  final String? projectGoal;
  final String? prjLogoUrl;
  final String? prjFavUrl;
  final String? projectSettingId;

  const ProjectInfoData({
    this.isWelcomePopup,
    this.projectName,
    this.projectId,
    this.userId,
    this.workspaceId,
    this.choosePlatformType,
    this.prfLang,
    this.projectGoal,
    this.prjLogoUrl,
    this.prjFavUrl,
    this.projectSettingId,
  });

  ProjectInfoData copyWith({
    bool? isWelcomePopup,
    String? projectName,
    String? projectId,
    String? userId,
    String? workspaceId,
    List<String>? choosePlatformType,
    List<String>? prfLang,
    String? projectGoal,
    String? prjLogoUrl,
    String? prjFavUrl,
    String? projectSettingId,
  }) {
    return ProjectInfoData(
      isWelcomePopup: isWelcomePopup ?? this.isWelcomePopup,
      projectName: projectName ?? this.projectName,
      projectId: projectId ?? this.projectId,
      userId: userId ?? this.userId,
      workspaceId: workspaceId ?? this.workspaceId,
      choosePlatformType: choosePlatformType ?? this.choosePlatformType,
      prfLang: prfLang ?? this.prfLang,
      projectGoal: projectGoal ?? this.projectGoal,
      prjLogoUrl: prjLogoUrl ?? this.prjLogoUrl,
      prjFavUrl: prjFavUrl ?? this.prjFavUrl,
      projectSettingId: projectSettingId ?? this.projectSettingId,
    );
  }
}

class ProjectInfoDataStore {
  static final ProjectInfoDataStore _instance = ProjectInfoDataStore._internal();

  factory ProjectInfoDataStore() => _instance;

  ProjectInfoDataStore._internal();

  ProjectInfoData? _data;

  void setProjectInfoData(ProjectInfoData newData) {
    _data = _data?.copyWith(
          isWelcomePopup: newData.isWelcomePopup,
          projectName: newData.projectName,
          projectId: newData.projectId,
          userId: newData.userId,
          workspaceId: newData.workspaceId,
          choosePlatformType: newData.choosePlatformType,
          prfLang: newData.prfLang,
          projectGoal: newData.projectGoal,
          prjLogoUrl: newData.prjLogoUrl,
          prjFavUrl: newData.prjFavUrl,
          projectSettingId: newData.projectSettingId,
        ) ??
        newData;
  }

  ProjectInfoData? getProjectInfoData() => _data;

  void clearData() {
    _data = null;
  }

  void closePopUp({bool? needClearData}) {
    if (needClearData == true) {
      _data = null;
    }
    Navigator.of(globalContext, rootNavigator: true).popUntil((route) => route.isFirst);
  }

  Future<void> navigateProjectHeadInfoStep({required int projectHeadInfoStep, bool? isWelcomePopup}) async {
    await Future.delayed(Duration.zero, () {
      showDialog(barrierDismissible: false, context: globalContext, builder: (context) => ProjectHeadInfoStep(isWelcomePopup: isWelcomePopup ?? false, projectHeadInfoStep: projectHeadInfoStep));
    });
  }
}
