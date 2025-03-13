import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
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
    this.unSelectionBorderColor = ColorConstants.secondaryColor,
    this.selectionTickColor ,
    this.disabledColor ,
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
    this.isBoxShadow = false
  });

  @override
  State<RCheckBox> createState() => _RCheckBoxState();
}

class _RCheckBoxState extends State<RCheckBox> {
  bool _hovered = false;
  bool _value = false;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: widget.alignment,
      margin: getMargin(
          margins: widget.margin,
          marginBottom: widget.marginBottom,
          marginLeft: widget.marginLeft,
          marginRight: widget.marginRight,
          marginTop: widget.marginTop),
      padding: getPadding(
          paddings: widget.padding,
          paddingBottom: widget.paddingBottom,
          paddingLeft: widget.paddingLeft,
          paddingRight: widget.paddingRight,
          paddingTop: widget.paddingTop),
      child: MouseRegion(
        onEnter: (_) =>
            setState(() => _hovered = widget.isEnable == false ? false : true),
        onExit: (_) => setState(() => _hovered = false),
        child: InkWell(
          splashColor:
              widget.isSplash && _hovered ? ColorConstants.primaryColor4 : Colors.transparent,
          borderRadius: BorderRadius.circular(10.0),
          onTap: widget.isEnable == false
              ? null
              : () {
                  if (widget.onChanged != null) {
                    widget.onChanged!(!widget.value);
                  }
                  setState(() {
                    widget.value = !widget.value;
                  });
                },
          child: Padding(
            padding: const EdgeInsets.all(0.0),
            child: Container(
              width: widget.width,
              height: widget.height,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                border: widget.border && !widget.value
                    ? Border.all(
                        color: widget.isEnable
                            ? (widget.unSelectionBorderColor)
                            : (widget.disabledColor??ColorConstants.secondaryColor),
                        width: widget.value ? 0 : 1)
                    : null,
                borderRadius:
                    BorderRadius.circular(QCheckBoxConstant.borderRadius),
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
                                          :( widget.disabledColor??ColorConstants.secondaryColor),
                                      width: widget.value ? 0 : 1)
                                  : null,
                              borderRadius: BorderRadius.circular(
                                  QCheckBoxConstant.borderRadius),
                            ),
                          ),
                        )
                      : null
                  : widget.value
                      ? Icon(
                          Icons.check,
                          size: widget.height - 4,
                          color: widget.selectionTickColor??ColorConstants.secondaryColor,
                        )
                      : null,
            ),
          ),
        ),
      ),
    );
  }
}
