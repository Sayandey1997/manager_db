import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';


class HoverableNotification extends StatefulWidget {
  final Color bgColor;
  final Color hoverBgColor;

  const HoverableNotification({
    Key? key,
    required this.bgColor,
    required this.hoverBgColor,
  }) : super(key: key);

  @override
  State<HoverableNotification> createState() => _HoverableNotificationState();
}

class _HoverableNotificationState extends State<HoverableNotification> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: RContainer(
        width: 36,
        height: 31,
        bgColor: isHovering ? AppThemes.color7 : AppThemes.color5,
        borderRadius: 4.0,
        padding: 6,
        child: RSVGIcon(
          imageName: "icon_notification",
          imagePath: "icon",
          height: 16.0,
          width: 16.0,
          color:AppThemes.color9,
        ),
      ),
    );
  }
}
