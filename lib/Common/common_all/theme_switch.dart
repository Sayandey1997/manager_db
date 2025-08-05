import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';



class ThemeSwitch extends StatefulWidget {
  final bool isOn;
  final ValueChanged<bool> onToggle;

  const ThemeSwitch({
    super.key,
    required this.isOn,
    required this.onToggle,
  });

  @override
  State<ThemeSwitch> createState() => _ThemeSwitchState();
}

class _ThemeSwitchState extends State<ThemeSwitch> {
  late final ValueNotifier<bool> isOnNotifier;

  @override
  void initState() {
    super.initState();
    isOnNotifier = ValueNotifier(widget.isOn);
  }

  @override
  void dispose() {
    isOnNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      builder: (isHovered) {
        return ValueListenableBuilder<bool>(
          valueListenable: isOnNotifier,
          builder: (context, isOn, _) {
            return InkWell(
              splashColor: ColorConstants.transparent,
              focusColor: ColorConstants.transparent,
              hoverColor: ColorConstants.transparent,
              highlightColor: ColorConstants.transparent,
              onTap: () {
                isOnNotifier.value = !isOnNotifier.value;
                widget.onToggle(isOnNotifier.value);
              },
              child: Container(
                width: 31,
                height: 31,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: isHovered ? AppThemes.color7 : ColorConstants.transparent,
                ),
                child: Center(
                  child: RSVGIcon(
                    imageName: !isOn ? 'moon_light' : 'moon_dark',
                    color: AppThemes.color8,
                    imagePath: "svg",
                    height: 19,
                    width: 19,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
