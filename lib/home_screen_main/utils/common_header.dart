import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/button_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';


class CommonHeaderForAll extends StatelessWidget {
  const CommonHeaderForAll({ super.key,
    this.title,
    this.subTitle,
    this.onNewProjectTap,
    this.buttonTitle,
    this.showButton = false});
  final String? title;
  final String? subTitle;
  final String? buttonTitle;
  final VoidCallback? onNewProjectTap;
  final bool showButton;

  @override
  Widget build(BuildContext context) {
    return RRow(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTemplateText(
                text: title, textType: TextType.headingTitle,
              ),
              SizedBox(height: 10),
              CommonTemplateText(
                text: subTitle,
                textType: TextType.headingSubTitle,
              )
            ],
          ),
        ),
        if (showButton && buttonTitle != null && onNewProjectTap != null)
          CommonTemplateButton(
            onPressed: onNewProjectTap!,
            text: buttonTitle!,
            buttonType: ButtonType.fillButton,
            backgroundColor: AppThemes.appColor,
          ),     ],
    );
  }
}
