import 'package:flutter/cupertino.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';


class ShimmerLineWidget extends StatelessWidget {
  final double height;
  final double width;
  const ShimmerLineWidget({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: RContainer(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: AppThemes.color7,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}