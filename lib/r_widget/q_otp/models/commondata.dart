import 'package:flutter/material.dart';

class CursorPainter extends CustomPainter {
  final Color cursorColor;
  final double cursorWidth;

  CursorPainter({this.cursorColor = Colors.black, this.cursorWidth = 2});

  @override
  void paint(Canvas canvas, Size size) {
    const p1 = Offset(0, 0);
    final p2 = Offset(0, size.height);
    final paint = Paint()
      ..color = cursorColor
      ..strokeWidth = cursorWidth;
    canvas.drawLine(p1, p2, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class Gradiented extends StatelessWidget {
  final Gradient gradient;
  final Widget child;

  const Gradiented({super.key, required this.child, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(shaderCallback: gradient.createShader, child: child);
  }
}

enum Platform { iOS, other } //other indicates for web and android

enum AnimationType { scale, slide, fade, none }

enum HapticFeedbackTypes {
  heavy,
  light,
  medium,
  selection,
  vibrate,
}
