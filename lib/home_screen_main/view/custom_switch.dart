import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/features/select_template/hover_builder.dart';

import '../../../theme/data.dart';

class CustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final double? switchHeight;
  final double? switchWidth;
  final double? thumbHeight;
  final double? thumbWidth;
  const CustomSwitch({super.key, required this.value, required this.onChanged, this.switchHeight, this.switchWidth, this.thumbHeight, this.thumbWidth});

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Alignment> _alignmentAnimation;
bool needHover=true;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _alignmentAnimation = AlignmentTween(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    if (widget.value) _controller.value = 1.0;
  }

  @override
  void didUpdateWidget(CustomSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value) {
      needHover=true;
      _controller.forward();
    } else {
     needHover=true;;
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    needHover=false;
    widget.onChanged(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _toggle,
      child: HoverBuilder(
        builder: (isHover) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width:widget.switchWidth?? 40,
                height:widget.switchHeight?? 20),
              Positioned(
                top: 0,left: 0,right: 0,bottom: 0,
                child: Container(
        width:widget.switchWidth?? 40,
        height:widget.switchHeight?? 20,
                  decoration: BoxDecoration(
                    color: widget.value ? AppThemes.appBlueColor : AppThemes.color5, // Change background color based on state
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (_, __) => Align(
                      alignment: _alignmentAnimation.value,
                      child:  HoverBuilder(
                          builder: (isHover){
                            return Container(
                              width:widget.thumbHeight?? 20,
                              height:widget.thumbHeight?? 20,
                            decoration: BoxDecoration(
                              color: widget.value ? ColorConstants.white: AppThemes.color8,//AppThemes.appBlueColor: const Color(0xFF757575), // Change knob color when off
                              shape: BoxShape.circle,
                            ),
                          );
                        }
                      ),
                    ),
                  ),
                ),
              ),
              Visibility(
                visible:needHover&& isHover,
                child: Positioned(
                  left:widget.value?null: -13,
                  right:widget.value? -13:null,
                  top: -13,
                  bottom: -13,
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: AppThemes.color8.withOpacity(0.2),//AppThemes.appBlueColor: const Color(0xFF757575), // Change knob color when off
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              )
            ],
          );
        }
      ),
    );
  }
}