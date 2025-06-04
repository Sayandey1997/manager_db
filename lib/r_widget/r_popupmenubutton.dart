import 'package:flutter/material.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/theme/data.dart';


class RPopupMenuButton extends StatelessWidget {
  final Widget? child;
  final List<Widget> children;
  final String? tooltip;
  final List<void Function()> onTap;
  final double? elevation;
  final double? menuItemHeight;
  final Color? shadowColor;
  final Color? backgroundColor;
  final Color? surfaceTintColor;
  final EdgeInsetsGeometry padding;
  final double? splashRadius;
  final Offset offset;
  final ShapeBorder? shape;
  final BoxConstraints? constraints;
  final PopupMenuPosition position;
  final Clip clipBehavior;
  final AnimationStyle? popUpAnimationStyle;
  final void Function(dynamic)? onSelected;

  const RPopupMenuButton({
    this.child,
    required this.children,
    required this.onTap,
    this.tooltip,
    this.elevation,
    this.shadowColor,
    this.surfaceTintColor,
    this.padding = EdgeInsets.zero,
    this.splashRadius,
    this.offset = Offset.zero,
    this.shape,
    this.constraints,
    this.position = PopupMenuPosition.under,
    this.clipBehavior = Clip.none,
    this.popUpAnimationStyle,
    this.onSelected,
    this.backgroundColor ,
    this.menuItemHeight = QInputTextConstant.popupMenuItemHeight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
      ),
      child: PopupMenuButton(
        elevation: elevation,
        shadowColor: shadowColor,
        surfaceTintColor: surfaceTintColor,
        splashRadius: splashRadius,
        offset: offset,
        shape: shape,
        constraints: constraints,
        position: position,
        clipBehavior: clipBehavior,
        color: backgroundColor,
        popUpAnimationStyle: popUpAnimationStyle,
        padding: padding,
        tooltip: tooltip,
        onSelected: onSelected,
        itemBuilder: (BuildContext context) => [
          for (int i = 0; i < children.length; i++)
            PopupMenuItem(
              padding: EdgeInsets.zero,
              onTap: onTap[i],
              height: menuItemHeight ?? QInputTextConstant.popupMenuItemHeight,
              child: HoverableMenuItem(
                child: children[i],
              ),
            )
        ],
        child: child,
      ),
    );
  }
}

class HoverableMenuItem extends StatefulWidget {
  final Widget child;

  const HoverableMenuItem({required this.child});

  @override
  _HoverableMenuItemState createState() => _HoverableMenuItemState();
}

class _HoverableMenuItemState extends State<HoverableMenuItem> {


  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      builder: (isHovered) {
        return GestureDetector(
          child: Container(
            color: isHovered ? AppThemes.color7 : ColorConstants.transparent,
            child: widget.child,
          ),
        );
      }
    );
  }
}
