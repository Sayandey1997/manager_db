import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';


class RPopupMenuButton extends StatelessWidget {
  final Widget? child;
  final List<Widget> children;
  final String? tooltip;
  final List<void Function()>? onTap;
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
  final void Function()? onMenuOpened;
  final void Function()? onMenuCancelled;
  final MouseCursor? mouseCursor;

  const RPopupMenuButton({
    this.child,
    required this.children,
    this.onTap,
    this.tooltip,
    this.elevation,
    this.shadowColor,
    this.surfaceTintColor,
    this.padding = EdgeInsets.zero,
    this.splashRadius,
    this.offset = Offset.zero,
    this.shape,
    this.constraints,
    this.onMenuOpened,
    this.onMenuCancelled,
    this.position = PopupMenuPosition.under,
    this.clipBehavior = Clip.none,
    this.popUpAnimationStyle,
    this.onSelected,
    this.backgroundColor ,
    this.menuItemHeight = QInputTextConstant.popupMenuItemHeight,
    super.key,
    this.mouseCursor,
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
        onOpened: onMenuOpened ?? () {},
        onCanceled: onMenuCancelled ?? () {},
        popUpAnimationStyle: popUpAnimationStyle,
        padding: padding,
        tooltip: tooltip,
        onSelected: onSelected,
        itemBuilder: (BuildContext context) => [
          for (int i = 0; i < children.length; i++)
            PopupMenuItem(
              mouseCursor: mouseCursor,
              padding: EdgeInsets.zero,
              onTap: (onTap != null && i < onTap!.length) ? onTap![i] : null,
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

class HoverableMenuItem extends StatelessWidget {
  final Widget child;

  const HoverableMenuItem({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      builder: (isHovered) {
        return Container(
          color: isHovered ? AppThemes.color4 : ColorConstants.transparent,
          child: child,
        );
      },
    );
  }
}
