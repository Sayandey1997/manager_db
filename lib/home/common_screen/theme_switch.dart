import 'package:flutter/material.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';



class ThemeSwitch extends StatefulWidget {
  final bool isOn;
  final ValueChanged<bool> onToggle;
  const ThemeSwitch({super.key, required this.isOn, required this.onToggle});

  @override
  State<ThemeSwitch> createState() => _ThemeSwitchState();
}

class _ThemeSwitchState extends State<ThemeSwitch> {
  bool isOn = false;

  @override
  void initState() {
    super.initState();
    isOn = widget.isOn;
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      builder: (isHovered) {
        return InkWell(
          splashColor: ColorConstants.transparent,
          focusColor: ColorConstants.transparent,
          hoverColor: ColorConstants.transparent,
          highlightColor: ColorConstants.transparent,
          onTap: () {
            setState(() {
              isOn = !isOn;
            });
            widget.onToggle(isOn);
          },
          child: Container(
            width: 31,
            height: 31,
            padding: EdgeInsets.all(6),
            decoration:  BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: isHovered? AppThemes.color7:AppThemes.color6, // Switch handle color
            ),
            child: Center(
              child: RSVGIcon(imageName:!isOn ? 'moon_light' : 'moon_dark',
              color: AppThemes.color9,
              imagePath: "svg", height: 19, width: 19,),
            ),
          ),
        );
      }
    );
  }
}