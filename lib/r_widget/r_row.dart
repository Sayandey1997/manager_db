import 'package:flutter/cupertino.dart';
import 'package:kuick_diagram/r_widget/r_widget_util.dart';



class RRow extends StatelessWidget {
  final List<Widget> children;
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
  final Color? bgColor;
  final Color? color;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final Alignment? alignment;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;
  const RRow({
    super.key,
    this.children = const <Widget>[],
    this.alignment,
    this.mainAxisAlignment,
    this.crossAxisAlignment,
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
    this.height,
    this.width,
    this.bgColor,
    this.color,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      alignment: alignment,
      height: height,
      width: width,
      margin: getMargin(margins: margin, marginBottom: marginBottom, marginLeft: marginLeft, marginRight: marginRight, marginTop: marginTop),
      padding: getPadding(paddings: padding, paddingBottom: paddingBottom, paddingLeft: paddingLeft, paddingRight: paddingRight, paddingTop: paddingTop),
      decoration: getDecoration(borderRadius: borderRadius, bgColor: bgColor, borderColor: borderColor, borderWidth: borderWidth),
      child: Row(
        mainAxisAlignment:mainAxisAlignment?? MainAxisAlignment.start,
        crossAxisAlignment:crossAxisAlignment?? CrossAxisAlignment.center,
        children:children,
      ),
    );
  }
}
