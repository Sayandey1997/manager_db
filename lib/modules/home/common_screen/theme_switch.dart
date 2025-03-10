
import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';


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
    return GestureDetector(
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
          color: Theme.of(context).cardColor, // Switch handle color
        ),
        child: Center(
          child: RSVGIcon(imageName:!isOn ? 'moon_light' : 'moon_dark',
          color: Theme.of(context).colorScheme.onPrimary,
          imagePath: "svg", height: 19, width: 19,),
        ),
      ),
    );
  }
}