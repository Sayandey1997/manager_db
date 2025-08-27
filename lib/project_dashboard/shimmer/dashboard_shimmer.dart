import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    const double cardSpacing = 30;
    const int cardsPerRow = 5;
    final double totalSpacing = cardSpacing * (cardsPerRow - 1);
    final double availableWidth = screenWidth - 260 - totalSpacing;
    final double cardWidth = availableWidth / cardsPerRow;
    final double cardHeight = cardWidth * 1.35;

    return Container(
      color: AppThemes.color2,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 20,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: getCrossAxisCount(context), crossAxisSpacing: 12, mainAxisSpacing: 15, childAspectRatio: 0.77),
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
