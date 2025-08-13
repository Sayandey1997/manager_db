import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';


enum ButtonType { fillButton, outlineButton }

class CommonTemplateButton extends StatefulWidget {
  final String text;
  final double? buttonHeight;
  final double? buttonWidth;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final double? borderRadius;
  final TextStyle? textStyle;
  final ButtonType? buttonType;
  final double? borderWidth;
  final Color? focusedBorderColor;
  final IconData? iconName;
  final Color? hoverBgColor;

  const CommonTemplateButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor,
    this.iconName,
    this.textColor,
    this.borderColor,
    this.borderRadius,
    this.buttonType,
    this.buttonHeight,
    this.buttonWidth,
    this.textStyle,
    this.borderWidth,
    this.focusedBorderColor,
    this.hoverBgColor
  });

  @override
  State<CommonTemplateButton> createState() => _CommonTemplateButtonState();
}

class _CommonTemplateButtonState extends State<CommonTemplateButton> {

  @override
  Widget build(BuildContext context) {
    final bool isFill = widget.buttonType == ButtonType.fillButton;

    final Color baseBackgroundColor = widget.backgroundColor ??
        (isFill ? AppThemes.appBlueColor : Colors.transparent);

    final Color textColor = isFill ? widget.textColor ?? AppThemes.fixColor1 : AppThemes.color8;
    final Color borderColor = widget.borderColor ?? AppThemes.color8;

    // Hover styles
    final Color hoverBackgroundColor = isFill
        ? widget.hoverBgColor ?? AppThemes.blueHoverColor
        :Colors.transparent;

    final Color hoverTextColor = isFill ? textColor : AppThemes.color9;
    final Color hoverBorderColor = isFill ? Colors.transparent : AppThemes.color9;

    return HoverBuilder(builder: (isHovered) {
      return RContainerButton(
        height: widget.buttonHeight ?? 31,
        iconLeft: widget.iconName,
        width: widget.buttonWidth ?? 105,
        bgColor: isHovered ? hoverBackgroundColor : baseBackgroundColor,
        borderRadius: widget.borderRadius ?? 4.0,
        borderWidth: isFill ? 0 : widget.borderWidth ?? 1,
        focusedBorderColor: isFill
            ? Colors.transparent
            : (isHovered ? hoverBorderColor : borderColor),
        onPressed: widget.onPressed,
        text: widget.text,
        textStyle: widget.textStyle ??
            AppThemes.frontStyle12().copyWith(
              fontWeight: FontWeight.w400,
              color: isHovered ? hoverTextColor : textColor,
            ),
      );
    });
  }

}

