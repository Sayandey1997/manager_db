

import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';

import 'title_utils.dart';

class ResizableTextArea extends StatefulWidget {
  final String? text;
  final String? hintText;
  final double minHeight;
  final double initialHeight;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isValidationRequired;
  final void Function(String)? onChanged;

  const ResizableTextArea({
    super.key,
    this.text,
    this.hintText,
    this.minHeight = 100.0,
    this.initialHeight = 150.0,
    this.controller,
    this.validator,
    this.isValidationRequired = true,
    this.onChanged,
  });

  @override
  State<ResizableTextArea> createState() => _ResizableTextAreaState();
}

class _ResizableTextAreaState extends State<ResizableTextArea> {
  late double _height;
  late TextEditingController _controller;
  bool _isHovered = false;
  bool _isResizing = false;

  @override
  void initState() {
    super.initState();
    _height = widget.initialHeight;
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  String? _validateField(String? value) {
    if (widget.isValidationRequired && (value == null || value.isEmpty)) {
      return "This Field is Empty";
    }
    return widget.validator?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.text != null) ...[
          CommonTemplateText(
            text: widget.text!,
            textType: TextType.headingSubTitle,
          ),
          const SizedBox(height: 5),
        ],
        MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: Stack(
            children: [
              Container(
                height: _height,
                width: double.infinity,
                constraints: BoxConstraints(minHeight: widget.minHeight),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppThemes.color3,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: _isHovered || _isResizing 
                        ? AppThemes.blueHoverColor 
                        : Colors.transparent,
                    width: 1.2,
                  ),
                ),
                child: TextFormField(
                  cursorColor: AppThemes.color9,
                  controller: _controller,
                  keyboardType: TextInputType.multiline,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  style: const TextStyle(
                    fontSize: 12,
                  ),
                  maxLength: 1500,
                  decoration: InputDecoration(
                    hintText: widget.hintText ?? 'Enter text...',
                    hintStyle: TextStyle(
                      color: AppThemes.color8,
                    ),
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                  validator: _validateField,
                  onChanged: widget.onChanged,
                ),
              ),
              // Bottom-right resizer
              Positioned(
                bottom: 0,
                right: 0,
                child: MouseRegion(
                  cursor: SystemMouseCursors.resizeUpLeftDownRight,
                  onEnter: (_) => setState(() => _isResizing = true),
                  onExit: (_) => setState(() => _isResizing = false),
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      setState(() {
                        _height += details.delta.dy;
                        if (_height < widget.minHeight) _height = widget.minHeight;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Transform.rotate(
                        angle: -0.75,
                        child: Icon(
                          Icons.filter_list,
                          size: 14,
                          color: _isHovered || _isResizing 
                              ? AppThemes.color9 
                              : AppThemes.color8,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
