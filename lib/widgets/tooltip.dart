
part of 'widgets.dart';
/// common widget for tooltrip
class ToolTipWidget extends StatelessWidget {
  final CursorDirection? direction;
  final String? message;
  final Widget? child;
 
  const ToolTipWidget({super.key, this.message, this.child, this.direction});

  @override
  Widget build(BuildContext context) {
    if(message==null) return child??Container();
    return HoverBuilder(
      builder: (onHover) {
        if(!onHover) return child??Container();
        return Tooltip(
             onTriggered: () => FocusManager.instance.primaryFocus?.unfocus(),
                triggerMode: TooltipTriggerMode.tap,
                message: message ?? "",
                textStyle: AppThemes.frontStyle12().copyWith(color: Theme.of(context).colorScheme.onPrimary),
               decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color:  AppThemes.color1,
              ),
               preferBelow: true,
               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: child,
              );
      }
    );
  }
}

/// coursor direction enum
enum CursorDirection { topleft , topright,topCenter, bottomleft, bottomright , bottomCenter}
class TooltipShapeBorder extends ShapeBorder {
  final CursorDirection direction;
  final Color? background;
  const TooltipShapeBorder({this.background, this.direction = CursorDirection.topCenter});

  final double arrowSize = 10; // Arrow height
  final double borderRadius = 6;

  @override
  EdgeInsetsGeometry get dimensions {
    switch (direction) {
      case CursorDirection.topCenter:
      case CursorDirection.topleft:
      case CursorDirection.topright:
        return EdgeInsets.only(top: arrowSize);
      case CursorDirection.bottomCenter:
      case CursorDirection.bottomleft:
      case CursorDirection.bottomright:
        return EdgeInsets.only(bottom: arrowSize);
    }
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path path = Path();
    double arrowHalf = arrowSize / 2;

    switch (direction) {
      case CursorDirection.topCenter:
        path.moveTo(rect.center.dx - arrowHalf, rect.top + arrowSize);
        path.lineTo(rect.center.dx, rect.top);
        path.lineTo(rect.center.dx + arrowHalf, rect.top + arrowSize);
        break;
      case CursorDirection.topleft:
        path.moveTo(rect.left + borderRadius, rect.top + arrowSize);
        path.lineTo(rect.left + borderRadius + arrowHalf, rect.top);
        path.lineTo(rect.left + borderRadius + arrowSize, rect.top + arrowSize);
        break;
      case CursorDirection.topright:
        path.moveTo(rect.right - borderRadius - arrowSize, rect.top + arrowSize);
        path.lineTo(rect.right - borderRadius - arrowHalf, rect.top);
        path.lineTo(rect.right - borderRadius, rect.top + arrowSize);
        break;
      case CursorDirection.bottomCenter:
        path.moveTo(rect.center.dx - arrowHalf, rect.bottom - arrowSize);
        path.lineTo(rect.center.dx, rect.bottom);
        path.lineTo(rect.center.dx + arrowHalf, rect.bottom - arrowSize);
        break;
      case CursorDirection.bottomleft:
        path.moveTo(rect.left + borderRadius, rect.bottom - arrowSize);
        path.lineTo(rect.left + borderRadius + arrowHalf, rect.bottom);
        path.lineTo(rect.left + borderRadius + arrowSize, rect.bottom - arrowSize);
        break;
      case CursorDirection.bottomright:
        path.moveTo(rect.right - borderRadius - arrowSize, rect.bottom - arrowSize);
        path.lineTo(rect.right - borderRadius - arrowHalf, rect.bottom);
        path.lineTo(rect.right - borderRadius, rect.bottom - arrowSize);
        break;
    }

    path.close();

    // Rounded rectangle body
    path.addRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(
        rect.left,
        rect.top + (direction.name.contains("top") ? arrowSize : 0),
        rect.width,
        rect.height - arrowSize,
      ),
      Radius.circular(borderRadius),
    ));

    return path;
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return getOuterPath(rect, textDirection: textDirection);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    Paint paint = Paint()..color = background ?? Colors.black87;
    canvas.drawPath(getOuterPath(rect, textDirection: textDirection), paint);
  }

  @override
  ShapeBorder scale(double t) => this;
}