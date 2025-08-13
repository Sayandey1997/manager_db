import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';


class MemberRowItem extends StatefulWidget {
  final List<Widget> children;

  const MemberRowItem({super.key, required this.children});

  @override
  State<MemberRowItem> createState() => _MemberRowItemState();
}

class _MemberRowItemState extends State<MemberRowItem> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: RContainer(
        marginBottom: 5,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: _isHovering
              ? AppThemes.color5
              : AppThemes.color5,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13.5, vertical: 10),
          child: Row(
            children: widget.children,
          ),
        ),
      ),
    );
  }
}
