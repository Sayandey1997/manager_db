import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';



enum TextType{title,subtitle,headingTitle,headingSubTitle, extraText}

class CommonTemplateText extends StatelessWidget {
  final String? text;
  final TextStyle? style;
  final TextType? textType;
  final Color? color;
  const CommonTemplateText({super.key,  this.text , this.style, this.textType, this.color});

  @override
  Widget build(BuildContext context) {
    if(textType==TextType.headingTitle){
      return RText(
        text: text ?? "",
        style: style ?? AppThemes.frontStyle18().copyWith(fontWeight: FontWeight.w600, color:color?? AppThemes.getColor9(context),letterSpacing:1.25),
      );
    }else if(textType==TextType.headingSubTitle){
      return RText(
        text: text ?? "",
        style: style ?? AppThemes.frontStyle14().copyWith(fontWeight: FontWeight.w400, color:color?? AppThemes.getColor8(context)),
      );
    }else if(textType==TextType.extraText){
      return RText(
        text: text ?? "",
        style: style ?? AppThemes.frontStyle16().copyWith(fontWeight: FontWeight.w500, color:color?? AppThemes.getColor9(context),),
      );
    }else if(textType==TextType.title){
      return RText(
        text: text ?? "",
        style: style ?? AppThemes.frontStyle14().copyWith(fontWeight: FontWeight.w500, color:color?? AppThemes.getColor9(context),),
      );
    }else {
      return RText(
        text: text ?? "",
        style: style ?? AppThemes.frontStyle12().copyWith(fontWeight: FontWeight.w400, color:color?? AppThemes.color8,),
      );
    }
  }
}
