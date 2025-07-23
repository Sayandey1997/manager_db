import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

import '../constants/constants.dart' show ColorConstants;

class RRadio extends StatelessWidget {
  final String title;
  final TextStyle textStyle;
  final Color checkColor;
  final Color selectedBorderColor;
  final Color unSelectedBorderColor;
  final double height;
  final double width;
  final double radioBorderWidth;
  final ValueNotifier<String> selectedOption;
  final double titleGap;
  final Color textColor;
  final BoxShape boxShape;
  final BorderRadius? borderRadius;

  const RRadio({
    required this.title,
    required this.selectedOption,
    this.checkColor = ColorConstants.white,
    this.selectedBorderColor = ColorConstants.blue,
    this.unSelectedBorderColor = ColorConstants.blue,
    this.height = 18,
    this.width = 18,
    this.radioBorderWidth = 2,
    required this.textStyle,
    this.titleGap = 10.0,
    this.textColor = ColorConstants.black,
    this.boxShape = BoxShape.circle,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: selectedOption,
      builder: (context, value, child) {
        bool isSelected = value == title;
        return GestureDetector(
          onTap: () => selectedOption.value = title,
          child: Row(
            children: [
              Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  shape: boxShape,
                  border: Border.all(
                    color: isSelected ? selectedBorderColor : unSelectedBorderColor,
                    width: radioBorderWidth,
                  ),
                  color: isSelected ? selectedBorderColor : Colors.transparent,
                  borderRadius: boxShape == BoxShape.rectangle ? borderRadius : null,
                ),
                child: isSelected
                    ? Center(
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      shape: boxShape,
                      color: checkColor,
                      borderRadius: boxShape == BoxShape.rectangle ? borderRadius : null,
                    ),
                  ),
                )
                    : null,
              ),
              SizedBox(width: titleGap),
              RText(
                text: title,
                style: textStyle,
                color: textColor,
              ),
            ],
          ),
        );
      },
    );
  }
}

