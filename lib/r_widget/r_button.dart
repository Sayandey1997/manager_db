import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/commons_button.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/r_widget/r_widget_util.dart';



class RButton extends StatefulWidget {
  RButton({
    super.key,
    required this.text,
    this.isLoading = RButtonConstants.isLoading,
    this.height = RButtonConstants.height,
    this.width,
    this.iconLeft,
    this.iconRight,
    this.borderRadius = RButtonConstants.borderRadius,
    this.borderWidth = RButtonConstants.borderWidth,
    this.bgColor = ColorConstants.transparent,
    this.color = RButtonConstants.foregroundColor,
    this.pressedBackgroundColor,
    this.hoveredBackgroundColor,
    this.disabledBackgroundColor = RButtonConstants.disabledBackgroundColor,
    this.disabledForegroundColor = RButtonConstants.disabledForegroundColor,
    this.focusedBorderColor,
    this.shadowColor,
    this.elevation = RButtonConstants.elevation,
    this.hoveredElevation = RButtonConstants.hoveredElevation,
    required this.onPressed,
    this.onHover,
    this.onFocusChange,
    this.onLongPress,
    this.padding,
    this.outerpaddingLeft,
    this.outerpaddingTop,
    this.outerpaddingRight,
    this.outerpaddingBottom,
    this.innerpaddingLeft,
    this.innerpaddingTop,
    this.innerpaddingRight,
    this.innerpaddingBottom,
    this.textStyle,
    this.margin,
    this.marginLeft,
    this.marginTop,
    this.marginRight,
    this.marginBottom,
    this.isExpanded = false,
    this.alignment = Alignment.centerLeft,
    this.isHover = false,
    this.isDraggable = false,
    this.isSelected = false,
    this.isIconSvg = false,
    this.svgIconLeft,
    this.svgIconRight,
  });

  final String text;

  final bool isLoading;
  final bool isExpanded;

  final double height;
  final double? width;
  final double borderRadius;
  final double borderWidth;

  final IconData? iconLeft;
  final IconData? iconRight;
  final TextStyle? textStyle;
  final Color? bgColor;
  final Color? color;
  final Color? pressedBackgroundColor;
  final Color? hoveredBackgroundColor;
  final Color? disabledBackgroundColor;
  final Color? disabledForegroundColor;
  final Color? focusedBorderColor;
  final Color? shadowColor;

  final double? elevation;
  final double? hoveredElevation;
  final double? padding;
  final double? outerpaddingLeft;
  final double? outerpaddingTop;
  final double? outerpaddingRight;
  final double? outerpaddingBottom;
  final double? innerpaddingLeft;
  final double? innerpaddingTop;
  final double? innerpaddingRight;
  final double? innerpaddingBottom;
  final double? margin;
  final double? marginLeft;
  final double? marginTop;
  final double? marginRight;
  final double? marginBottom;
  final Alignment? alignment;
  bool isHover;
  bool isDraggable;
  bool isSelected;
  bool isIconSvg;
  final Widget? svgIconLeft;
  final Widget? svgIconRight;

  final void Function(bool value)? onHover;
  final void Function(bool value)? onFocusChange;
  final void Function()? onLongPress;
  final void Function()? onPressed;


  @override
  State<RButton> createState() => _RButtonState();
}

class _RButtonState extends State<RButton> {
  @override
  Widget build(BuildContext context) {
    //setProperty(widget);
    return buildQbutton();
  }

  Widget buildQbutton() {
    return Row(
      mainAxisAlignment: getAlignment(widget.alignment),
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
          margin: getMargin(
              margins: widget.margin,
              marginBottom: widget.marginBottom,
              marginLeft: widget.marginLeft,
              marginRight: widget.marginRight,
              marginTop: widget.marginTop),
          padding: getPadding(
              paddings: widget.padding,
              paddingBottom: widget.outerpaddingBottom,
              paddingLeft: widget.outerpaddingLeft,
              paddingRight: widget.outerpaddingRight,
              paddingTop: widget.outerpaddingTop),
          child: IgnorePointer(
            ignoring: widget.isHover,
            child: ElevatedButton(
              onPressed: widget.onPressed,
              onHover: widget.onHover,
              onFocusChange: widget.onFocusChange,
              onLongPress: widget.onLongPress,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(
                   widget.width ?? (widget.isExpanded ? double.infinity : 10),
                    widget.height),
                disabledBackgroundColor: widget.disabledBackgroundColor,
                disabledForegroundColor: widget.disabledForegroundColor,
                foregroundColor: widget.bgColor,
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(widget.borderRadius),
                ),
              ).copyWith(backgroundColor:
              MaterialStateProperty.resolveWith<Color?>(
                      (Set<MaterialState> states) {
                    if (states.contains(MaterialState.pressed)) {
                      return widget.pressedBackgroundColor ??
                          widget.bgColor;
                    }
                    if (states.contains(MaterialState.disabled)) {
                      return widget.disabledBackgroundColor;
                    }
                    if (states.contains(MaterialState.hovered)) {
                      return widget.hoveredBackgroundColor ??
                          widget.bgColor;
                    }
                    return widget.bgColor; // Defer to the widget's default.
                  }), side: MaterialStateProperty.resolveWith<BorderSide?>(
                      (Set<MaterialState> states) {
                    if (states.contains(MaterialState.pressed)) {
                      return BorderSide(
                          color:
                          widget.focusedBorderColor ?? widget.bgColor!,
                          width: widget.borderWidth);
                    }
                    return null;
                  }), elevation: MaterialStateProperty.resolveWith<double?>(
                    (Set<MaterialState> states) {
                  if (states.contains(MaterialState.hovered)) {
                    return widget.hoveredElevation;
                  }
                  return widget.elevation;
                },
              ), shadowColor: MaterialStateProperty.resolveWith<Color?>(
                      (Set<MaterialState> states) {
                    if (states.contains(MaterialState.hovered)) {
                      return widget.shadowColor ?? widget.bgColor;
                    }
                    return null; // Defer to the widget's default.
                  })),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.isLoading) ...{
                    CupertinoActivityIndicator(
                      color: widget.color,
                    ),
                    const SizedBox(
                      width: 10,
                    )
                  },

                  if(widget.isIconSvg == true && widget.svgIconLeft != null)...{
                    widget.svgIconLeft!,

                    const SizedBox(
                      width: 8,
                    ),
                  },
                  if (widget.iconLeft != null) ...{
                    Icon(
                      widget.iconLeft,
                      color: widget.color,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                  },

                  Padding(
                    padding: getPadding(
                        paddings: widget.padding,
                        paddingBottom: widget.innerpaddingBottom,
                        paddingLeft: widget.innerpaddingLeft,
                        paddingRight: widget.innerpaddingRight,
                        paddingTop: widget.innerpaddingTop),
                    child: buttonText(
                      text:widget.text,
                      style: widget.textStyle ?? TextStyleTypography.typoMediumStyle14
                          .copyWith(
                        color: widget.color ??
                            TextStyleTypography.MTypoColor,
                      ),
                    ),
                  ),
                  if (widget.iconRight != null) ...{
                    const SizedBox(
                      width: 10,
                    ),
                    if(widget.isIconSvg == true && widget.svgIconRight != null)...{
                      widget.svgIconRight!
                    }else...{
                      Icon(
                        widget.iconRight,
                        color: widget.color,
                      ),
                    },
                  },
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  MainAxisAlignment getAlignment(Alignment? alignment) {
    if (alignment == null) {
      return MainAxisAlignment.start;
    } else if (alignment == Alignment.center) {
      return MainAxisAlignment.center;
    } else if (alignment == Alignment.centerLeft) {
      return MainAxisAlignment.start;
    } else if (alignment == Alignment.centerRight) {
      return MainAxisAlignment.end;
    } else {
      return MainAxisAlignment.start;
    }
  }

}

class RButtonConstants{
  static const bool isLoading = false;
  static const double height = 48;
  static const  Color backgroundColor = ColorConstants.primaryColor;
  static const Color foregroundColor = ColorConstants.white;
  static const Color pressedBackgroundColor = ColorConstants.primaryColor;
  static const Color hoveredBackgroundColor = ColorConstants.primaryColor1;
  static const Color disabledBackgroundColor = ColorConstants.white3;
  static const Color disabledForegroundColor = ColorConstants.white;
  static const Color focusedBorderColor = ColorConstants.primaryColor2;
  static const Color shadowColor =ColorConstants.primaryColor;// Color(0x8C7D49F8);
  static const double elevation = 0;
  static const double hoveredElevation = 0;
  static const double borderRadius = 8;
  static const double borderRadius4 = 4;
  static const double borderWidth = 2;
}
