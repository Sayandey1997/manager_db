import 'dart:ui';

import 'package:flutter/material.dart';

class DottedBorderPainter extends CustomPainter {
  final Color? color;
  final double? borderWidth;
  final double dashWidth;
  final double radius;

  const DottedBorderPainter({
    this.color,
    this.borderWidth,
    this.radius = 8.0, // default border radius
    this.dashWidth = 5.0, // default border radius
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color ?? Colors.blue
      ..strokeWidth = borderWidth ?? 2
      ..style = PaintingStyle.stroke;

     double dashSpace = dashWidth;

    // Create a rounded rectangle path
    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );
    final Path borderPath = Path()..addRRect(rrect);

    // Extract path metrics
    final PathMetrics metrics = borderPath.computeMetrics();

    for (final PathMetric metric in metrics) {
      double distance = 0.0;
      while (distance < metric.length) {
        final Path extractPath = metric.extractPath(
          distance,
          distance + dashWidth,
        );
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant DottedBorderPainter oldDelegate) {
    return color != oldDelegate.color ||
        borderWidth != oldDelegate.borderWidth ||
        radius != oldDelegate.radius;
  }
}
