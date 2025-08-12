import 'dart:async';
import 'package:flutter/material.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/q_editor/helper/dottedBorder.dart';
import 'package:website_builder/core/r_widgets/r_common_dialog.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';

/// create Project Dialog Domain step 3

class CreatePageDialog extends StatefulWidget {
  final bool isWelcomePopup;
  const CreatePageDialog({super.key, this.isWelcomePopup = false});

  @override
  State<CreatePageDialog> createState() => _CreatePageDialogState();
}

class _CreatePageDialogState extends State<CreatePageDialog> {
bool? isWelcomePopup;
@override
  void initState() {
  ProjectInfoData? data=ProjectInfoDataStore().getProjectInfoData();
  isWelcomePopup=data?.isWelcomePopup??widget.isWelcomePopup;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    double middleGap = 30;
    return buildStepProjectHeader(
        onClose:isWelcomePopup==true?null:() {
          ProjectInfoDataStore().closePopUp(needClearData: true);
        },
        middleGap: middleGap,
        context: context,
        title: 'Choose Template',
        subtitle: 'Choose template or start from scratch',
        onSkip: () {
          ProjectInfoDataStore().closePopUp(needClearData: true);
        },
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ChooseTemplateItem(
                title: 'Design Custom Application',
                btnText: 'Create your first page',
                onTap: () {
                  ProjectInfoDataStore().closePopUp(needClearData: true);
                },
              ),
              ChooseTemplateItem(
                title: 'Choose Template from our library',
                btnText: 'Choose template',
                onTap: () {
                  ProjectInfoDataStore().closePopUp(needClearData: true);
                },
              ),
            ],
          ),
          SizedBox(height: middleGap),
          // HoverBuilder(
          //   builder: (isHover) {
          //     return CommonButton(
          //       width: double.infinity,
          //       color: Colors.transparent,
          //       textColor: isHover? AppThemes.color9: AppThemes.color8,
          //       borderColor: isHover? AppThemes.color9: AppThemes.color8,
          //       buttonType: ButtonType.outline,
          //       text: 'Back',
          //       onTap: () async {
          //         ProjectInfoDataStore().closePopUp(needClearData: false);
          //         ProjectInfoDataStore().navigateProjectHeadInfoStep(projectHeadInfoStep: 2,isWelcomePopup:isWelcomePopup);
          //       },
          //     );
          //   }
          // )
        ],
        whichStep: 3);
  }
}

class ChooseTemplateItem extends StatefulWidget {
  final String? title;
  final String? btnText;
  final VoidCallback? onTap;
  const ChooseTemplateItem({super.key, this.title, this.btnText, this.onTap});

  @override
  State<ChooseTemplateItem> createState() => _ChooseTemplateItemState();
}

class _ChooseTemplateItemState extends State<ChooseTemplateItem> {
  final ValueNotifier<bool> _isHover = ValueNotifier(false);
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 232,
      width: 340,
      padding: const EdgeInsets.symmetric(horizontal: 20.46, vertical: 18.42),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          width: 1.02,
          color: AppThemes.color5,
        ),
        color: AppThemes.color3,
      ),
      child: ValueListenableBuilder(
          valueListenable: _isHover,
          builder: (context, value, child) {
            return CustomPaint(
              painter: DottedBorderPainter(color: value ? AppThemes.appColor : AppThemes.color4),
              child: MouseRegion(
                onEnter: (event) => _isHover.value = true,
                onExit: (event) => _isHover.value = false,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: AppThemes.color5,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RText(text: widget.title ?? "", style: AppThemes.frontStyle16(color: AppThemes.color9)),
                      SizedBox(
                        height: 20
                      ),
                      HoverBuilder(
                        builder: (isHover) {
                          return InkWell(
                            onTap:widget.onTap,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: isHover? AppThemes.blueHoverColor: AppThemes.appColor,
                              ),
                              child: Center(
                                child: RText(text: widget.btnText??"",
                                  style:AppThemes.frontStyle12(color:AppThemes.color9),

                                ),
                              ),
                            ),
                          );
                        }
                      )
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
}
