import 'package:flutter/material.dart';
import 'package:sql_manager/modules/home/tooltip/just_the_tooltip.dart';
import 'package:sql_manager/modules/home/tooltip/models/just_the_controller.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class CommonToolTip extends StatelessWidget {
  final String text;

  final JustTheController controller;
  final Widget? child;
  final double maxWidth;
  final TextStyle? textStyle;

  const CommonToolTip(
      {super.key,
      required this.controller,
      required this.text,
      this.child,
      this.textStyle,
      this.maxWidth = 250});

  @override
  Widget build(BuildContext context) {
    return JustTheTooltip(
      key: key,
      onShow: () {
        // print('onShow');
      },
      onDismiss: () {
        // print('onDismiss');
      },
      backgroundColor:Theme.of(context).scaffoldBackgroundColor,
      controller: controller,
      tailLength: 10.0,
      tailBaseWidth: 20.0,
      isModal: false,
      preferredDirection: AxisDirection.down,
      margin: EdgeInsets.all(16.0),
      borderRadius: BorderRadius.circular(3.0),
      offset: 0,
      content: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3.0),
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow,//Colors.black.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 10,
              offset: Offset(0, 4), // changes position of shadow
            )
          ]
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

              // style: getFontStyle(TextStyleTypography.fontFamily, FontStyle.normal, FontWeight.w400, 12.0, Theme.of(context).colorScheme.onPrimary),
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              //overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
      child: child ?? Container(),
    );
  }
}
