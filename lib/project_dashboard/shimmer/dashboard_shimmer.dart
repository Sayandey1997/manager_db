import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    bool isSmallScreen = MediaQuery.of(context).size.width < 1200;

    // Number of shimmer cards and height based on screen size
    int shimmerCount = isSmallScreen ? 20 : 30;
    double cardHeight = isSmallScreen ? 220 : 180;
    int crossAxisCount = isSmallScreen ? 3 : 5;

    return Container(
      color: AppThemes.color2,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: shimmerCount,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 15,
          childAspectRatio: 0.77,
        ),
        itemBuilder: (context, index) {
          return _buildShimmerBox(cardHeight);
        },
      ),
    );
  }

  /// Common shimmer widget
  Widget _buildShimmerBox(double height) {
    return Shimmer(
      child: RContainer(
        height: height,
        decoration: BoxDecoration(
          color: AppThemes.color7,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}
