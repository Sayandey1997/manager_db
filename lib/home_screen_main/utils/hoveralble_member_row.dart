import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'title_utils.dart';

class HoverableMemberRow extends StatefulWidget {
  final String date;
  final String event;

  const HoverableMemberRow({
    super.key,
    required this.date,
    required this.event,
  });

  @override
  State<HoverableMemberRow> createState() => HoverableMemberRowState();
}

class HoverableMemberRowState extends State<HoverableMemberRow> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final baseColor = AppThemes.color7;
    final hoverColor = AppThemes.color4;

    return Column(
      children: [
        MouseRegion(
          onEnter: (_) => setState(() => _isHovering = true),
          onExit: (_) => setState(() => _isHovering = false),
          child: Container(
            margin: const EdgeInsets.only(bottom: 5),
            height: 53,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: _isHovering ? hoverColor : baseColor,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(flex: 1, child: CommonTemplateText(text: '${widget.date} hours ago', textType: TextType.subtitle, style: TextStyle(color: AppThemes.color9, fontWeight: FontWeight.w600),),),
                  Expanded(flex: 1, child: CommonTemplateText(text: widget.event, textType: TextType.subtitle, style: TextStyle(color: AppThemes.color8, fontWeight: FontWeight.w600),),),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
