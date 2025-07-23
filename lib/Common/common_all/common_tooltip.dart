import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/tooltip/just_the_tooltip.dart';
import 'package:kuick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';



class CommonToolTip extends StatelessWidget {
  final String text;
  final JustTheController controller;
  final Widget? child;
  final double maxWidth;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final AxisDirection preferredDirection;
  final BorderRadiusGeometry borderRadius;

  /// Dynamic shadow options
  final double elevation;
  final List<BoxShadow>? boxShadow;

  const CommonToolTip({
    super.key,
    required this.controller,
    required this.text,
    this.backgroundColor,
    this.child,
    this.textStyle,
    this.maxWidth = 250,
    this.preferredDirection = AxisDirection.down,
    this.borderRadius = const BorderRadius.all(Radius.circular(4.0)),
    this.elevation = 4.0,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return JustTheTooltip(
      key: key,
      controller: controller,
      backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      tailLength: 10.0,
      tailBaseWidth: 20.0,
      elevation: elevation,
      isModal: false,
      preferredDirection: preferredDirection,
      margin: const EdgeInsets.all(16.0),
      borderRadius: borderRadius,
      offset: 0,
      onShow: () {},
      onDismiss: () {},
      content: Container(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          color: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
          boxShadow: boxShadow ?? [],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: RText(
              text: text,
              style: textStyle ??
                  Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w400),
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      child: child ?? const SizedBox.shrink(),
    );
  }
}



