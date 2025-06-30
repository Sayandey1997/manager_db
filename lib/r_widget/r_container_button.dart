import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class RContainerButton extends StatefulWidget {
  RContainerButton({
    super.key,
    required this.text,
    this.isLoading = RContainerButtonConstants.isLoading,
    this.loadingWidget,
    this.height = RContainerButtonConstants.height,
    this.width,
    this.iconLeft,
    this.iconRight,
    this.borderRadius = RContainerButtonConstants.borderRadius,
    this.borderWidth = RContainerButtonConstants.borderWidth,
    this.bgColor = RContainerButtonConstants.backgroundColor,
    this.color = RContainerButtonConstants.foregroundColor,
    this.pressedBackgroundColor,
    this.hoveredBackgroundColor,
    this.disabledBackgroundColor = RContainerButtonConstants.disabledBackgroundColor,
    this.disabledForegroundColor = RContainerButtonConstants.disabledForegroundColor,
    this.focusedBorderColor,
    this.shadowColor,
    this.elevation = RContainerButtonConstants.elevation,
    this.hoveredElevation = RContainerButtonConstants.hoveredElevation,
    required this.onPressed,
    this.onHover,
    this.onFocusChange,
    this.onLongPress,
    this.padding,
    this.outerPadding,
    this.innerPadding,
    this.margin,
    this.isExpanded = false,
    this.alignment = Alignment.center,
    this.isHover = false,
    this.isDraggable = false,
    this.isSelected = false,
    this.isIconSvg = false,
    this.svgIconLeft,
    this.svgIconRight,
    this.textStyle,
    this.decoration
  });

  final String text;
  final bool isLoading;
  final Widget? loadingWidget;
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
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? outerPadding;
  final EdgeInsetsGeometry? innerPadding;
  final EdgeInsetsGeometry? margin;
  final BoxDecoration? decoration;

  final Alignment alignment;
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
  State<RContainerButton> createState() => _RContainerButtonState();
}

class _RContainerButtonState extends State<RContainerButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      onTap: widget.onPressed,
      onLongPress: widget.onLongPress,
      child: Container(
        height: widget.height,
        width: widget.isExpanded ? double.infinity : widget.width,
        margin: widget.margin,
        padding: widget.outerPadding,
        decoration: widget.decoration ?? BoxDecoration(
          color: widget.bgColor,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border.all(
            color: widget.focusedBorderColor ?? Colors.transparent,
            width: widget.borderWidth,
          ),
          boxShadow: widget.elevation != null
              ? [
            BoxShadow(
              color: widget.shadowColor ?? Colors.transparent,
              blurRadius: widget.elevation!,
            ),
          ]
              : [],
        ),
        child: Padding(
          padding: widget.innerPadding ?? EdgeInsets.zero,
          child: Row(
            mainAxisAlignment: getAlignment(widget.alignment),
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.isIconSvg && widget.svgIconLeft != null) widget.svgIconLeft!,
              if (!widget.isIconSvg && widget.iconLeft != null)
                Icon(widget.iconLeft, color: widget.color),
              const SizedBox(width: 5.0),
              widget.isLoading
                  ? widget.loadingWidget ?? const CircularProgressIndicator()
                  : RText(
                text: widget.text,
                style: widget.textStyle ?? TextStyle(color: widget.color),
              ),
              const SizedBox(width: 5.0),
              if (widget.isIconSvg && widget.svgIconRight != null) widget.svgIconRight!,
              if (!widget.isIconSvg && widget.iconRight != null)
                Icon(widget.iconRight, color: widget.color),
            ],
          ),
        ),
      ),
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

class RContainerButtonConstants {
  static const bool isLoading = false;
  static const double height = 48;
  static const Color backgroundColor = ColorConstants.primaryColor;
  static const Color foregroundColor = ColorConstants.white;
  static const Color disabledBackgroundColor = ColorConstants.white3;
  static const Color disabledForegroundColor = ColorConstants.white;
  static const Color focusedBorderColor = ColorConstants.primaryColor2;
  static const Color shadowColor = ColorConstants.primaryColor;
  static const double elevation = 0;
  static const double hoveredElevation = 0;
  static const double borderRadius = 8;
  static const double borderWidth = 2;
}
