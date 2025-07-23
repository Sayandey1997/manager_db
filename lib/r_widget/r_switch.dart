import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/r_widget/r_widget_util.dart';


class RSwitch extends StatefulWidget {
  final double? height;
  final double? width;
  final void Function(bool)? onChanged;
  final bool? value;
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
  final AlignmentGeometry? alignment;
  final Color? hoverColor;
  final Color? trackOutlineColor;
  final Color? activeColor;
  final String? activeThumbImageUrl;
  final Color? activeTrackColor;
  final Color? focusColor;
  final Color? inactiveThumbColor;
  final Color? inactiveTrackColor;
  final String? inactiveThumbImageUrl;
  final double? trackOutlineWidth;



  const RSwitch({
    super.key,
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
    this.onChanged,
    this.value,
    this.height,
    this.width,
    this.hoverColor,
    this.trackOutlineColor,
    this.activeColor,
    this.activeThumbImageUrl,
    this.activeTrackColor,
    this.focusColor,
    this.inactiveThumbColor,
    this.inactiveTrackColor,
    this.inactiveThumbImageUrl,
    this.trackOutlineWidth
  });

  @override
  State<RSwitch> createState() => _RSwitchState();
}
class _RSwitchState extends State<RSwitch> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height:widget.height??15,
      width: widget.width??35,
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
      child:FittedBox(
        fit: BoxFit.cover,
        child: Switch(
           activeColor:widget.activeColor??Theme.of(context).colorScheme.onPrimaryFixed,
            activeThumbImage:widget.activeThumbImageUrl!=null?null:NetworkImage(widget.activeThumbImageUrl??""),
            activeTrackColor:widget.activeTrackColor??ColorConstants.information0,
           focusColor:widget.focusColor ,
           inactiveThumbColor:widget.inactiveThumbColor??Theme.of(context).colorScheme.onPrimaryFixed,
           inactiveThumbImage:widget.inactiveThumbImageUrl!=null?null:NetworkImage(widget.inactiveThumbImageUrl??""),
            inactiveTrackColor:widget.inactiveTrackColor??Theme.of(context).colorScheme.onSecondary ,
           hoverColor:widget.hoverColor ,
            trackOutlineWidth:WidgetStateProperty.all(widget.trackOutlineWidth??0),
            trackOutlineColor:WidgetStateProperty.all(widget.trackOutlineColor??Colors.transparent),
            value:widget.value??false,
            onChanged: (bool newValue) {
               if(widget.onChanged!=null){
                 widget.onChanged!(newValue);
               }
            }
            ),
      )
    );
  }
}