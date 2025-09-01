import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import 'package:kuick_diagram/util/utility.dart';



class RCommonDialog extends StatelessWidget {
  final bool showDismissButton;
  final String icon;
  final String title;
  final String description;
  final String cancelButtonText;
  final String confirmButtonText;
  final VoidCallback? cancelOnTap;
  final VoidCallback? confirmOnTap;
  final String imagePath;
  const RCommonDialog({super.key, this.icon = 'warning_error',required this.title, this.description = "", this.cancelButtonText = "Cancel", this.confirmButtonText = "Confirm", this.cancelOnTap, this.confirmOnTap, this.imagePath = "svg",  this.showDismissButton=true});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: Alignment.center,
      child: RContainer(
        height: 240,
        width: 400,
        padding: 24,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: AppThemes.getCardColor(),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 48,
              width: 48,
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF444444)
              ),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorConstants.black0
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                child: RSVGIcon(
                  imageName: icon,
                  imagePath: imagePath,
                  color: const Color(0xFF949494),
                ),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            // Text('Are you Sure?'),
            RText(
              text: title,
              style: TextStyleTypography.typoNormalStyle18,
            color: AppThemes.getIconColor(),
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(
              height: 8,
            ),
            RText(
              text: description,
              style: AppThemes.frontStyle14(),
            color: AppThemes.getTabTextColor(),
            ),
            const SizedBox(
              height: 24,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if(showDismissButton)...[
                  CommonButton(
                    text: cancelButtonText,
                    onTap: cancelOnTap,
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                    textColor: Theme.of(context).colorScheme.onPrimary,//AppThemes.getCardColor(),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                ],
                CommonButton(text: confirmButtonText,color: ColorConstants.information0,textColor: ColorConstants.white, onTap: confirmOnTap,)
              ]
            )
          ]
        ),
      ),
    );
  }
}
enum ButtonType{fill,outline}
class CommonButton extends StatelessWidget {
  final double height;
  final double width;
  final String text;
  final Color color;
  final Color textColor;
  final Color? borderColor;
  final VoidCallback? onTap;
  final String? imageName;
  final String? imagePath;
  final IconType iconType ;
  final ButtonType buttonType;
  final BoxDecoration? decoration;
  final TextStyle? textStyle;

  const CommonButton({super.key,this.height = 44,  this.width = 170, required this.text,
    this.color = ColorConstants.white, this.textColor=ColorConstants.black11,this.onTap,
    this.imageName, this.imagePath,  this.iconType= IconType. asset,this.buttonType=ButtonType.fill,
    this.borderColor, this.decoration, this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Builder(
        builder: (context) {
          return InkWell(
            onTap: onTap,
            child: Container(
              alignment: Alignment.center,
              decoration: decoration??
                  (buttonType==ButtonType.fill?
                  containerDecoration(
                    bgColor: color,
                  ):
                  containerDecoration(
                      bgColor: color,
                      borderColor:borderColor??Colors.transparent,
                      hasOutline:borderColor!=null
                  )),
              height: height,
              width: width,
              child: Visibility(
                visible: imageName!=null,
                replacement: btnTitle(),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RContainer(
                      marginRight: 8,
                      child: RSVGIcon(
                        iconType: iconType,
                        imageName: imageName,
                        imagePath:imagePath,
                        color: textColor,
                      ),
                    ),
                    btnTitle(),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }
  RText btnTitle() {
    return RText(
      text: text,
      style: textStyle??AppThemes.frontStyle14(),
      color: textColor,
      fontWeight: FontWeight.w500,
    );
  }
}

