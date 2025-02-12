import 'package:flutter/cupertino.dart';

import 'r_widget_util.dart';

class RContainer extends StatefulWidget {
  const RContainer({
    super.key,
    this.child,
    this.padding,
    this.paddingLeft,
    this.paddingRight,
    this.paddingBottom,
    this.paddingTop,
    this.margin,
    this.marginLeft,
    this.marginBottom,
    this.marginRight,
    this.marginTop,
    this.height,
    this.width,
    this.bgColor,
    this.color,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.alignment,
    this.decoration,
  });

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
  final double? height;
  final double? width;
  final Widget? child;
  final Color? bgColor;
  final Color? color;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final Alignment? alignment;
  final Decoration? decoration;

  @override
  State<RContainer> createState() => _RContainerState();
}

class _RContainerState extends State<RContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: widget.alignment,
      height: widget.height,
      width: widget.width,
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
      decoration: widget.decoration ??
          getDecoration(
            borderRadius: widget.borderRadius,
            bgColor: widget.bgColor,
            borderColor: widget.borderColor,
            borderWidth: widget.borderWidth,
          ),
      child: widget.child,
    );
  }
}
