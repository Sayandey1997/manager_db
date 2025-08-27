import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';


class MenuItem extends StatefulWidget {

  final String iconName;
  final String text;
  final VoidCallback onTap;

  const MenuItem({
    super.key,
    required this.iconName,
    required this.text,
    required this.onTap,
  });

  @override
  State<MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<MenuItem> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: InkWell(
        onTap: widget.onTap,
        child: RContainer(
          bgColor: isHovering
              ? AppThemes.color5 // hover color
              : AppThemes.color2, // default color
          padding: 10,
          // borderRadius: 6,
          child: Row(
            children: [
              const SizedBox(width: 21),
              RSVGIcon(
                imageName: widget.iconName,
                imagePath: 'svg',
                height: 19,
                width: 19,
                color: AppThemes.color8,
              ),
              const SizedBox(width: 10),
              CommonTemplateText(
                text: widget.text,
                textType: TextType.subtitle,
                style: AppThemes.frontStyle12().copyWith(
                  color: AppThemes.color9 /*Theme.of(context).colorScheme.onPrimary*/,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
