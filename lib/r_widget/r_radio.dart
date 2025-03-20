import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_text.dart';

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

  const RRadio({required this.title, required this.selectedOption, this.checkColor=ColorConstants.white, this.selectedBorderColor=ColorConstants.blue,
    this.unSelectedBorderColor=ColorConstants.blue,this.height=18, this.width=18, this.radioBorderWidth=2,required this.textStyle, this.titleGap=10.0,
    this.textColor=ColorConstants.black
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
                  shape: BoxShape.circle,
                  border: isSelected?Border.all(color: selectedBorderColor, width:radioBorderWidth):Border.all(color: unSelectedBorderColor, width: radioBorderWidth),
                  color: isSelected ? Colors.blue : Colors.transparent,
                ),
                child: isSelected
                    ? Center(
                  child: Container(
                    width: width-2,
                    height: height-2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: checkColor,
                    ),
                  ),
                )
                    : null,
              ),
              SizedBox(width: titleGap),
              RText(
                  text: title,
                  style: textStyle,
                  color: textColor
              ),

            ],
          ),
        );
      },
    );
  }
}