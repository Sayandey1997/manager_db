import 'dart:math';
import 'dart:ui';
import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_position_model.dart';


class LShapeArrowPainter extends CustomPainter {
  final Offset start;
  final Offset end;
  final Color strokeColor;
  final Color selectionColor;
  final Color hoverPathColor;
  final Color hoverShadowColor;
  final double strokeWidth;
  final List<TableColumnHeightWidthModel> obstacles; // Sizes of the obstacles
  final List<TablePositionModel> positions; // Positions of the obstacles
  final double pathPadding;
  final double arrowSize;
  final double tableWidth;
  final double startDotWidth;
  final double endDotWidth;
  final bool isTemporaryPath;
  final bool isHovered;
  final bool isSelected;
  final String relation;
  final path = Path();

  LShapeArrowPainter({
    required this.start,
    required this.end,
    required this.obstacles,
    required this.positions,
    this.strokeColor = ColorConstants.primaryColor,
    this.selectionColor = ColorConstants.success6,
    this.hoverPathColor = ColorConstants.success,
    this.hoverShadowColor = ColorConstants.grayD7D7D7,
    this.strokeWidth = 2.5,
    this.pathPadding = 4.0,
    this.arrowSize = 15.0,
    this.tableWidth = 202.0,
    this.startDotWidth = 4.0,
    this.endDotWidth = 4.0,
    this.isTemporaryPath = false,
    this.isHovered = false,
    this.isSelected = false,
    this.relation ="1:N",
  });


  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isSelected? selectionColor : isHovered? hoverPathColor : strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final angle = pi / 5;
    final curveRadius = 12.0;

    // Adjust start and end offsets when start.dx > end.dx
    Offset adjustedStart = start;
    Offset adjustedEnd = end;

    if (!isTemporaryPath) {
      if (start.dx > end.dx) {
        double dxDifference = start.dx - end.dx;
        if (dxDifference >= tableWidth) {
          if (dxDifference - tableWidth > tableWidth / 2) {
            adjustedStart = Offset(start.dx - tableWidth, start.dy);
            adjustedEnd = Offset(end.dx + tableWidth, end.dy);
          } else {
            adjustedStart = Offset(start.dx, start.dy);
            adjustedEnd = Offset(end.dx + tableWidth, end.dy);
          }
        } else if (dxDifference > tableWidth / 2) {
          adjustedStart = Offset(start.dx - tableWidth, start.dy);
          adjustedEnd = Offset(end.dx, end.dy);
        } else {
          adjustedStart = Offset(start.dx, start.dy);
          adjustedEnd = Offset(end.dx, end.dy);
        }
      } else {
        adjustedStart = start;
        adjustedEnd = end;
      }
    }

    final obstacleRects = List<Rect>.generate(
      obstacles.length,
          (i) => Rect.fromLTWH(
        positions[i].positionOffset.dx,
        positions[i].positionOffset.dy,
        obstacles[i].tableColumnHeightWidth.width,
        obstacles[i].tableColumnHeightWidth.height,
      ),
    );

    Offset current = adjustedStart;
    path.moveTo(current.dx, current.dy);

    List<Offset> points = findShortestPath(current, adjustedEnd, obstacleRects, pathPadding);

    if (points.length < 2) {
      // Not enough points to draw a path
      return;
    }

    final threshold = 4; // Minimum distance to consider curves

    for (int i = 0; i < points.length - 1; i++) {
      final p1 = points[i];
      final p2 = points[i + 1];

      if ((p2 - p1).distance < threshold) {
        // Draw straight line if distance is too small
        path.lineTo(p2.dx, p2.dy);
      } else if (i < points.length - 3) {
        // Handle intermediate bends with arcs
        final p3 = points[i + 2];

        // Calculate directions of the two segments
        final direction1 = (p2 - p1).direction;
        final direction2 = (p3 - p2).direction;

        // Adjust curve radius dynamically based on distances
        final dynamicCurveRadius = (p2 - p1).distance < 12 ? 5.0 : curveRadius; // Smaller radius for small distances
        final dynamicEndCurveRadius = (p3 - p2).distance < 12 ? 5.0 : curveRadius; // Smaller radius for small distances

        // Adjust curve amplitude (height of ECG-like peaks)
        final amplitudeStart = dynamicCurveRadius * 0.4; // Control the size of the arc
        final amplitudeEnd = dynamicEndCurveRadius * 0.4; // Control the size of the end curve

        // Calculate start and end of arcs based on direction and amplitude
        final startCurve = p2 - Offset(
          amplitudeStart * cos(direction1),
          amplitudeStart * sin(direction1),
        );
        final endCurve = p2 - Offset(
          amplitudeEnd * cos(direction2 + pi),
          amplitudeEnd * sin(direction2 + pi),
        );

        // Determine if the arc should be clockwise or counterclockwise
        final crossProduct = (p2.dx - p1.dx) * (p3.dy - p2.dy) - (p2.dy - p1.dy) * (p3.dx - p2.dx);
        final isClockwise = crossProduct > 0;

        // Draw the arc to simulate ECG-like oscillations
        path.lineTo(startCurve.dx, startCurve.dy);
        path.arcToPoint(
          endCurve,
          radius: Radius.circular(dynamicCurveRadius),
          clockwise: isClockwise,
        );
      } else {
        // For the last segment, directly draw a straight line to the endpoint
        path.lineTo(p2.dx, p2.dy);
      }
    }

    if(isHovered) {
      final shadowPaint = Paint()
        ..color = hoverShadowColor.withOpacity(0.5) // Shadow color with transparency
        ..strokeWidth = strokeWidth + 1 // Slightly larger width for shadow effect
        ..style = PaintingStyle.stroke
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, strokeWidth + 1); // Blur effect

      canvas.drawPath(path, shadowPaint);
    }


    canvas.drawPath(path, paint);

    final startDotPaint = Paint()
      ..color = ColorConstants.success
      ..style = PaintingStyle.fill;
    final endDotPaint = Paint()
      ..color = ColorConstants.alert1
      ..style = PaintingStyle.fill;

    canvas.drawCircle(adjustedStart, startDotWidth, startDotPaint);
    canvas.drawCircle(adjustedEnd, endDotWidth, endDotPaint);
    if(relation.toUpperCase() == "1:N") {
      drawEndArrowHead(canvas, paint, adjustedEnd, adjustedStart, arrowSize, angle);
    }else if(relation.toUpperCase() == "N:1") {
      drawStartArrowHead(canvas, paint, adjustedEnd, adjustedStart, arrowSize, angle);
    }else if (relation.toUpperCase() == "N:M" || relation.toUpperCase() == "N:N") {
      drawStartArrowHead(canvas, paint, adjustedEnd, adjustedStart, arrowSize, angle);
      drawEndArrowHead(canvas, paint, adjustedEnd, adjustedStart, arrowSize, angle);
    }


  }

  void drawStartArrowHead(Canvas canvas, Paint paint, Offset end, Offset start, double arrowSize, double angle) {
    var direction = 0.0;

    if (start.dx > end.dx) {
      double dxDifference = start.dx - end.dx;
      if (dxDifference >= tableWidth) {
        if (dxDifference - tableWidth > tableWidth / 2) {
          start= Offset(start.dx, start.dy);
        } else {
          start= Offset(start.dx+7, start.dy);
        }
      } else if (dxDifference > tableWidth / 2) {
        start= Offset(start.dx, start.dy);
      } else {
        start= Offset(start.dx+7, start.dy);
      }
    } else {
      start= Offset(start.dx+7, start.dy);
    }

    final arrowP1 = Offset(start.dx, start.dy) - Offset(
        arrowSize * cos(direction + angle), arrowSize * sin(direction + angle));
    final arrowP2 = Offset(start.dx, start.dy) - Offset(
        arrowSize * cos(direction - angle), arrowSize * sin(direction - angle));
    final arrowP3 = Offset(
      (arrowP1.dx + arrowP2.dx) / 2,
      (arrowP1.dy + arrowP2.dy) / 2,
    );
    canvas.drawLine(start, arrowP1, paint);
    canvas.drawLine(start, arrowP2, paint);
    canvas.drawLine(start, arrowP3, paint);

  }
  void drawEndArrowHead(Canvas canvas, Paint paint, Offset end, Offset start, double arrowSize, double angle) {
    var direction = 0.0;
    if (end.dx > start.dx) {
      double dxDifference = end.dx - start.dx;
      if (dxDifference >= tableWidth) {
        if (dxDifference - tableWidth > tableWidth / 2) {
          end= Offset(end.dx, end.dy);
        } else {
          end= Offset(end.dx+7, end.dy);
        }
      } else if (dxDifference > tableWidth / 2) {
        end= Offset(end.dx, end.dy);
      } else {
        end= Offset(end.dx+7, end.dy);
      }
    } else {
      end= Offset(end.dx+7, end.dy);
    }
    final arrowP1 = end - Offset(
        arrowSize * cos(direction + angle), arrowSize * sin(direction + angle));
    final arrowP2 = end - Offset(
        arrowSize * cos(direction - angle), arrowSize * sin(direction - angle));
    final arrowP3 = Offset(
      (arrowP1.dx + arrowP2.dx) / 2,
      (arrowP1.dy + arrowP2.dy) / 2,
    );

    canvas.drawLine(end, arrowP1, paint);
    canvas.drawLine(end, arrowP2, paint);
    canvas.drawLine(end, arrowP3, paint);

  }



  // for tap of custom paint
  @override
  bool hitTest(Offset position) {
    double tolerance = strokeWidth;

    for (PathMetric metric in path.computeMetrics()) {
      for (double i = 0; i < metric.length; i += 1.0) {
        Tangent? tangent = metric.getTangentForOffset(i);
        if (tangent != null) {
          Offset pointOnPath = tangent.position;
          if ((pointOnPath - position).distance <= tolerance) {
            return true;
          }
        }
      }
    }
    return false;
  }

  List<Offset> findShortestPath(
      Offset start, Offset target, List<Rect> obstacleRects, double pathPadding) {
    final nodes = [start, target];
    final edges = <List<Offset>>[];
    double extraSpace = 8;

    // Step 1: Generate additional nodes around obstacles
    for (var obstacle in obstacleRects) {
      final safePadding = max(0, pathPadding).toDouble();
      final paddedObstacle = obstacle.inflate(safePadding);


      // Ensure proper clearance around obstacles
      final double clearance = max(4, pathPadding); // Dynamic padding


      // Place nodes at the four corners with proper clearance
      nodes.addAll([
        Offset(paddedObstacle.left - clearance, paddedObstacle.top - clearance),
        Offset(paddedObstacle.right + clearance, paddedObstacle.top - clearance),
        Offset(paddedObstacle.left - clearance, paddedObstacle.bottom + clearance),
        Offset(paddedObstacle.right + clearance, paddedObstacle.bottom + clearance),
      ]);


      // Add nodes for turning paths around the obstacle
      nodes.addAll([
        Offset(start.dx+extraSpace, paddedObstacle.top - clearance),
        Offset(start.dx+extraSpace, paddedObstacle.bottom + clearance),
        Offset(target.dx-extraSpace, paddedObstacle.top - clearance),
        Offset(target.dx-extraSpace, paddedObstacle.bottom + clearance),

        Offset(paddedObstacle.left - clearance, start.dy),
        Offset(paddedObstacle.right + clearance, start.dy),
        Offset(paddedObstacle.left - clearance, target.dy),
        Offset(paddedObstacle.right + clearance, target.dy),
      ]);
    }

    //Add extra space at the first and last turn
    nodes.add(Offset(start.dx + extraSpace, start.dy)); // First turn
    nodes.add(Offset(target.dx - extraSpace, target.dy)); // Last turn
    // Step 2: Generate edges between nodes without crossing obstacles
    for (int i = 0; i < nodes.length; i++) {
      for (int j = i + 1; j < nodes.length; j++) {
        if ((nodes[i].dx == nodes[j].dx || nodes[i].dy == nodes[j].dy) &&
            isVisible(nodes[i], nodes[j], obstacleRects, allowCrossing: false)) {
          edges.add([nodes[i], nodes[j]]);
        }
      }
    }

    // Step 3: Use Dijkstra's algorithm to find the shortest path
    List<Offset> path = dijkstraPath(nodes, edges, start, target);

    // Step 4: If no valid path, allow obstacle crossing
    if (path.isEmpty) {
      edges.clear();
      for (int i = 0; i < nodes.length; i++) {
        for (int j = i + 1; j < nodes.length; j++) {
          if ((nodes[i].dx == nodes[j].dx || nodes[i].dy == nodes[j].dy) &&
              isVisible(nodes[i], nodes[j], obstacleRects, allowCrossing: true)) {
            edges.add([nodes[i], nodes[j]]);
          }
        }
      }
      path = dijkstraPath(nodes, edges, start, target);
    }


    return path;
  }

  bool isVisible(Offset a, Offset b, List<Rect> obstacleRects, {bool allowCrossing = false}) {
    final pathRect = Rect.fromPoints(a, b);
    for (var obstacle in obstacleRects) {
      if (pathRect.overlaps(obstacle) && !allowCrossing) {
        return false;
      }
    }
    return true;
  }

  List<Offset> dijkstraPath(List<Offset> nodes, List<List<Offset>> edges,
      Offset start, Offset target) {
    final distances = Map<Offset, double>.fromEntries(
        nodes.map((node) => MapEntry(node, double.infinity)));
    final cameFrom = <Offset, Offset>{};
    distances[start] = 0;

    final openSet = PriorityQueue<Offset>((a, b) =>
        (distances[a]! + heuristicCost(a, target))
            .compareTo(distances[b]! + heuristicCost(b, target)));
    openSet.add(start);

    while (openSet.isNotEmpty) {
      final current = openSet.removeFirst();
      if (current == target) {
        return reconstructPath(cameFrom, current)..add(target);
      }

      for (var edge in edges.where((e) => e.contains(current))) {
        final neighbor = edge.first == current ? edge.last : edge.first;
        final tentativeGScore = distances[current]! + (current - neighbor).distance;

        if (tentativeGScore < distances[neighbor]!) {
          cameFrom[neighbor] = current;
          distances[neighbor] = tentativeGScore;
          openSet.add(neighbor);
        }
      }
    }

    return [];
  }

  double heuristicCost(Offset a, Offset b) =>
      (a.dx - b.dx).abs() + (a.dy - b.dy).abs();

  List<Offset> reconstructPath(Map<Offset, Offset> cameFrom, Offset current) {
    final path = <Offset>[current];
    while (cameFrom.containsKey(current)) {
      current = cameFrom[current]!;
      path.insert(0, current);
    }
    return path;
  }



  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}