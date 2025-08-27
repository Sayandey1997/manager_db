import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import 'r_widget_util.dart';

class RRadios extends StatefulWidget {
  final bool isExpanded;
  final double height;
  final double width;
  final ValueChanged<bool>? onChanged;
  final bool value;
  final bool border;
  final Color selectionColor;
  final Color unSelectionColor;
  final Color? unSelectionBorderColor;
  final Color? disabledColor;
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
  final String? title;
  final TextStyle? titleStyle;

  const RRadios({
    super.key,
    this.isExpanded=false,
    this.height = QRadioStyle.height,
    this.width = QRadioStyle.width,
    this.onChanged,
    this.value = false,
    this.border = QRadioStyle.border,
    this.selectionColor = ColorConstants.information0,
    this.unSelectionColor = ColorConstants.transparent,
    this.unSelectionBorderColor,
    this.disabledColor ,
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
    this.isEnable = QRadioStyle.isEnable,
    this.title,
    this.titleStyle ,
  });

  @override
  State<RRadios> createState() => _RRadiosState();
}

class _RRadiosState extends State<RRadios> {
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
          marginTop: widget.marginTop),
      padding: getPadding(
          paddings: widget.padding,
          paddingBottom: widget.paddingBottom,
          paddingLeft: widget.paddingLeft,
          paddingRight: widget.paddingRight,
          paddingTop: widget.paddingTop),
      child: MouseRegion(
        /* onEnter: (_) =>setState(() => _hovered = widget.isEnable == false ? false : true),
        onExit: (_) => setState(() => _hovered = false),*/
        child: InkWell(
          splashColor: _hovered ? ColorConstants.information4 : Colors.transparent,
          borderRadius: BorderRadius.circular(10.0),
          onTap: widget.isEnable == false
              ? null
              : () {
            if (widget.onChanged != null) {
              widget.onChanged!(!widget.value);
            }
          },
          child: Row(
            mainAxisSize:widget.isExpanded?MainAxisSize.max:MainAxisSize.min,
            children: [
              Container(
                width: widget.width,
                height: widget.height,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: widget.border
                      ? Border.all(
                      color: widget.isEnable
                          ? Theme.of(context).focusColor
                          : AppThemes.getCardColor(),
                      width:2)
                      : null,
                  color: _hovered && !widget.value
                      ? Colors.white
                      : widget.isEnable == false && widget.value
                      ? widget.disabledColor
                      : widget.value
                      ? widget.selectionColor
                      : widget.unSelectionColor,
                  boxShadow: _hovered
                      ? [
                    BoxShadow(
                      color: ColorConstants.information4,
                      offset: QRadioStyle.boxShadowOffset,
                      blurRadius: QRadioStyle.boxShadowBlurRadius,
                    ),
                  ] : [],
                ),
              ),
              if (!checkEmpty(widget.title))...[
                const SizedBox(width: 10),
                RText(
                  height: 20,
                  text: widget.title??"",
                  style:widget.titleStyle?? AppThemes.frontStyle14(),
                )
              ]

            ],
          ),
        ),
      ),
    );
  }
}
