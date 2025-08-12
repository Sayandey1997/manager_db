import 'package:flutter/material.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/theme/data.dart';

class SvgIconContainer extends StatefulWidget {
  final String? imageName;
  final String? imagePath;
  final double? height;
  final double? width;
  final Color? color;
  final Color? bgColor;

  const SvgIconContainer({
    super.key,
    required this.imageName,
    required this.imagePath,
    required this.height,
    required this.width,
    this.color,
    this.bgColor,
  });

  @override
  State<SvgIconContainer> createState() => _SvgIconContainerState();
}

class _SvgIconContainerState extends State<SvgIconContainer> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
        onEnter: (_) => setState(() => isHovering = true),
    onExit: (_) => setState(() => isHovering = false),
    child: CircleAvatar(
      radius: 15,
      backgroundColor: isHovering
          ? AppThemes.color7
          :AppThemes.color4,
      child: RSVGIcon(
        imageName: widget.imageName,
        imagePath: widget.imagePath,
        color: AppThemes.color9,
        height: widget.height,
        width:widget.width,
        boxFit: BoxFit.contain,
      ),
    ),
    );
  }
}
