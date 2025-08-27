import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_input_text_new.dart';


class CommonTemplateTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? helperTextString;
  final String? labelText;
  final String? errorMessage;
  final InputType? inputType;
  final double?width;
  final double?height;
  final dynamic Function()? onEditingComplete;
  final void Function(int?)? onValued;
  final bool isValidationRequired;
  final int? minLines;
  final int? minLength;
  final int? maxLines;
  final int? maxLength;
  final bool? visibilityOnOffSwitch;
  final String? Function(String?)? validator;
  final EdgeInsetsGeometry? contentPadding;
  final TextAlignVertical? textAlignVertical;
  final Widget? suffixIcon;
  final Color? color;
  final Function(String)? onChanged;
  final FocusNode? focusNode;
   const CommonTemplateTextField({this.color,super.key,required this.controller, this.hintText, this.helperTextString, this.labelText, this.inputType, this.width, this.height, this.onEditingComplete, this.onValued,  this.isValidationRequired=true, this.errorMessage, this.minLines, this.minLength, this.maxLines, this.maxLength, this.visibilityOnOffSwitch, this.validator, this.contentPadding, this.textAlignVertical, this.suffixIcon, this.onChanged, this.focusNode});

  @override
  State<CommonTemplateTextField> createState() => _CommonTemplateTextFieldState();
}

class _CommonTemplateTextFieldState extends State<CommonTemplateTextField> {
  bool _isHovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
    onExit: (_) => setState(() => _isHovered = false),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(!checkEmpty(widget.labelText))...[
          CommonTemplateText(
            text: widget.labelText??"",
            textType: TextType.headingSubTitle,color: widget.color,
          ),
          SizedBox(
            height: 5,
          ),
        ],
        RInputTextNew(
          focusNode: widget.focusNode,
          onChange: widget.onChanged,
          suffixIcon: widget.suffixIcon,
          textAlignVertical: widget.textAlignVertical ?? TextAlignVertical.center,
          textFieldDecorationFilled: true,
          fillColor: AppThemes.color3,
          labelText: '',
          isEndContainerShow: true,
          horizontalGap: 20,
          height:widget.height??31,
          helperTextString:widget.helperTextString??null,
          controller: widget.controller,
          borderWidth:_isHovered ? 1.2 : 0,
          cornerRadius: 4,
          isSetting:true,
          borderColor:_isHovered ? AppThemes.blueHoverColor : Colors.transparent,
          borderType: BorderType.Default,
          width:widget.width?? double.infinity,
          textColor: AppThemes.color9,
          color: AppThemes.errorColor,
          errorMessage: widget.errorMessage,
          contentPadding:widget.contentPadding?? const EdgeInsets.only(left: 14.0, top: 5.0, right: 14, bottom: 14),
          enabled: true,
          cursorColor: AppThemes.color9,
          hintTextColor:AppThemes.color8,
          hintTextString:widget.hintText,
          fontSize: 12,
          verticalGap: 14,
          focusColor:AppThemes.color9,
          fontWeight: FontWeight.w400,
          inputType: widget.inputType??InputType.Text,
          isDropDownShow: false,
          inputTextSuffixShow: false,
          isValidationRequired: widget.isValidationRequired,
          onEditingComplete: widget.onEditingComplete,
          onValued: widget.onValued,
         minLines:widget.minLines,
         minLength:widget.minLength,
         maxLines: widget.maxLines,
          maxLength:widget.maxLength??50,
          visibilityOnOffSwitch:widget.visibilityOnOffSwitch,
          validator:widget.validator,
          suffixIconColor: _isHovered ? AppThemes.color9 : AppThemes.color8,
        ),
      ],
    ),
    );
  }
}
