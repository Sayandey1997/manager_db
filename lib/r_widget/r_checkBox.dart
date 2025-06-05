import 'package:flutter/material.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/r_widget/r_text.dart' show RText;
import 'r_widget_util.dart';

class RCheckBox extends StatefulWidget {
  final double height;
  final double width;
  final bool isIndeterminate;
  final ValueChanged<bool>? onChanged;
  bool value;
  final bool border;
  final Color selectionColor;
  final Color unSelectionColor;
  final Color unSelectionBorderColor;
  final Color selectionBorderColor;
  final Color? selectionTickColor;
  final Color? disabledColor;
  final Color? hoverColor;
  final double? padding;
  final double? paddingLeft;
  final double? paddingTop;
  final double? paddingRight;
  final double? paddingBottom;
  final double? margin;
  final double? marginLeft;
  final double? marginTop;
  final double? marginRight;
  final double? marginBottom;
  final Alignment? alignment;
  final bool isEnable;
  final bool isSplash;
  final bool isBoxShadow;

  // ✅ New parameters
  final String? label;
  final TextStyle? labelStyle;
  final double? labelSpacing;

  RCheckBox({
    super.key,
    this.height = QCheckBoxConstant.height,
    this.width = QCheckBoxConstant.width,
    this.isIndeterminate = QCheckBoxConstant.isIndeterminate,
    this.onChanged,
    this.value = QCheckBoxConstant.value,
    this.border = QCheckBoxConstant.border,
    this.selectionColor = ColorConstants.primaryColor,
    this.unSelectionColor = ColorConstants.transparent,
    this.selectionBorderColor = ColorConstants.transparent,
    this.unSelectionBorderColor = ColorConstants.secondaryColor,
    this.selectionTickColor,
    this.disabledColor,
    this.hoverColor,
    this.padding,
    this.paddingLeft,
    this.paddingTop,
    this.paddingRight,
    this.paddingBottom,
    this.margin,
    this.marginLeft,
    this.marginTop,
    this.marginRight,
    this.marginBottom,
    this.alignment,
    this.isEnable = QCheckBoxConstant.isEnable,
    this.isSplash = false,
    this.isBoxShadow = false,
    this.label,
    this.labelStyle,
    this.labelSpacing = 8.0,
  });

  @override
  State<RCheckBox> createState() => _RCheckBoxState();
}

class _RCheckBoxState extends State<RCheckBox> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: widget.alignment,
      margin: getMargin(
        margins: widget.margin,
        marginBottom: widget.marginBottom,
        marginLeft: widget.marginLeft,
        marginRight: widget.marginRight,
        marginTop: widget.marginTop,
      ),
      padding: getPadding(
        paddings: widget.padding,
        paddingBottom: widget.paddingBottom,
        paddingLeft: widget.paddingLeft,
        paddingRight: widget.paddingRight,
        paddingTop: widget.paddingTop,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          MouseRegion(
            onEnter: (_) => setState(() => _hovered = widget.isEnable),
            onExit: (_) => setState(() => _hovered = false),
            child: InkWell(
              splashColor: ColorConstants.transparent,
              focusColor: ColorConstants.transparent,
              hoverColor: ColorConstants.transparent,
              highlightColor: ColorConstants.transparent,
              onTap: widget.isEnable
                  ? () {
                if (widget.onChanged != null) {
                  widget.onChanged!(!widget.value);
                }
                setState(() {
                  widget.value = !widget.value;
                });
              }
                  : null,
              child: Row(
                children: [
                  Container(
                    width: widget.width,
                    height: widget.height,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      border: widget.border && !widget.value
                          ? Border.all(
                          color: widget.isEnable
                              ? widget.unSelectionBorderColor
                              : (widget.disabledColor ?? ColorConstants.secondaryColor),
                          width: widget.value ? 0 : 1)
                          : Border.all(
                          color: widget.selectionBorderColor,
                          width: widget.selectionBorderColor==ColorConstants.transparent ? 0 : 1),
                      borderRadius: BorderRadius.circular(QCheckBoxConstant.borderRadius),
                      color: _hovered && !widget.value
                          ? widget.hoverColor
                          : widget.isEnable == false && widget.value
                          ? widget.disabledColor
                          : widget.value
                          ? widget.selectionColor
                          : widget.unSelectionColor,
                      boxShadow: _hovered && widget.isBoxShadow
                          ? [
                        const BoxShadow(
                          color: ColorConstants.primaryColor2,
                          offset: QCheckBoxConstant.boxShadowOffset,
                          blurRadius: QCheckBoxConstant.boxShadowBlurRadius,
                        ),
                      ]
                          : [],
                    ),
                    child: widget.isIndeterminate
                        ? widget.value
                        ? Align(
                      alignment: Alignment.center,
                      child: Container(
                        width: widget.width,
                        height: widget.height,
                        decoration: BoxDecoration(
                          border: widget.border && !widget.value
                              ? Border.all(
                              color: widget.isEnable
                                  ? widget.unSelectionBorderColor
                                  : (widget.disabledColor ?? ColorConstants.secondaryColor),
                              width: widget.value ? 0 : 1)
                              : null,
                          borderRadius: BorderRadius.circular(QCheckBoxConstant.borderRadius),
                        ),
                      ),
                    )
                        : null
                        : widget.value
                        ? Icon(
                      Icons.check,
                      size: widget.height - 4,
                      color: widget.selectionTickColor ?? ColorConstants.secondaryColor,
                    )
                        : null,
                  ),
                  if (widget.label != null) ...[
                    SizedBox(width: widget.labelSpacing ?? 8.0),
                    RText(
                        text: widget.label!,
                        style: widget.labelStyle
                    ),
                  ],
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
