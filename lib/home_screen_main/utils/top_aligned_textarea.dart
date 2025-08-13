import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';


class TopAlignedTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? text;
  final String? hintText;
  final String? labelText;
  final String? errorMessage;
  final double? width;
  final double? height;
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

  const TopAlignedTextField({
    super.key,
    this.isValidationRequired = true,
    required this.controller,
    this.text,
    this.hintText,
    this.labelText,
    this.errorMessage,
    this.width,
    this.height,
    this.onEditingComplete,
    this.onValued,
    this.minLines,
    this.minLength,
    this.maxLines,
    this.maxLength,
    this.visibilityOnOffSwitch,
    this.validator,
    this.contentPadding,
    this.textAlignVertical,
  });

  @override
  State<TopAlignedTextField> createState() => _TopAlignedTextFieldState();
}

class _TopAlignedTextFieldState extends State<TopAlignedTextField> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTemplateText(
          text: widget.text ?? 'Project Description',
          textType: TextType.headingSubTitle,
        ),
        const SizedBox(height: 5),
        MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: Container(
            height: 66,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppThemes.color3,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: _isHovered ? AppThemes.blueHoverColor : Colors.transparent,
                width: 1.2,
              ),
            ),
            child: TextFormField(
              cursorColor: AppThemes.color9,
              controller: widget.controller,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              style: const TextStyle(
                fontSize: 12,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText ?? 'Please Enter Your Project Description.',
                hintStyle: TextStyle(
                  color: AppThemes.color8,
                ),
                border: InputBorder.none,
                isCollapsed: true,
              ),
              validator: (value) => validateField(value, widget.controller?.text),
            ),
          ),
        ),
      ],
    );
  }
}

String? validateField(String? value, String? projectName) {
  if (value == null || value.isEmpty) {
    return "This Field is Empty";
  }
  return null;
}