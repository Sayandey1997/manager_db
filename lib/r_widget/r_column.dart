import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/r_widget/r_widget_util.dart';


class RColumn extends StatefulWidget {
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

 const RColumn(
      {super.key,
      this.children = const <Widget>[],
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
      this.alignment,
    });

  @override
  State<RColumn> createState() => _RColumnState();
}

class _RColumnState extends State<RColumn> {
  @override
  Widget build(BuildContext context) {

    return  buildColumn();
  }

  Widget buildColumn() {
     return buildQColumn();
  }

  Container buildQColumn() {
    return Container(
      alignment: widget.alignment,
      height: widget.height,
      width: widget.width,
      margin: getMargin(margins: widget.margin, marginBottom: widget.marginBottom, marginLeft: widget.marginLeft, marginRight: widget.marginRight, marginTop: widget.marginTop),
      padding: getPadding(paddings: widget.padding, paddingBottom: widget.paddingBottom, paddingLeft: widget.paddingLeft, paddingRight: widget.paddingRight, paddingTop: widget.paddingTop),
      decoration: getDecoration(borderRadius: widget.borderRadius, bgColor: widget.bgColor, borderColor: widget.borderColor, borderWidth: widget.borderWidth),
      child: Column(
        crossAxisAlignment: getAlignment(widget.alignment),
        children: widget.children.isEmpty
            ? [
                Padding(
                  padding: const EdgeInsets.all(28.0),
                  child: Center(
                    child: Text(
                      'Add Widgets Vertically',
                      style: TextStyle(color: const Color(0xFFA3A7BA).withOpacity(0.8)),
                    ),
                  ),
                ),
              ]
            : widget.children,
      ),
    );
  }

  CrossAxisAlignment getAlignment(Alignment? alignment) {
    if (alignment == null) {
      return CrossAxisAlignment.start;
    } else if (alignment == Alignment.center) {
      return CrossAxisAlignment.center;
    } else if (alignment == Alignment.centerLeft) {
      return CrossAxisAlignment.start;
    } else if (alignment == Alignment.centerRight) {
      return CrossAxisAlignment.end;
    } else {
      return CrossAxisAlignment.start;
    }
  }
}
