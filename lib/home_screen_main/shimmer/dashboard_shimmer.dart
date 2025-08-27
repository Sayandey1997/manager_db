import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';


class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30),
      child: buildShimmerCards(context),
    );
  }

  Widget buildShimmerCards(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    const double cardSpacing = 12;
    final int cardsPerRow = calculateCrossAxisCount(context);
    final double totalSpacing = cardSpacing * (cardsPerRow - 1);

    final double availableWidth =
        screenWidth - 260 - totalSpacing - (30 * 2);

    final double cardWidth = availableWidth / cardsPerRow;
    final double cardHeight = cardWidth * 1.35;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 25,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cardsPerRow,
        crossAxisSpacing: cardSpacing,
        mainAxisSpacing: 15,
        childAspectRatio: cardWidth / cardHeight,
      ),
      itemBuilder: (context, index) {
        return Shimmer(
          child: SizedBox(
            width: cardWidth,
            height: cardHeight,
            child: RContainer(
              borderRadius: 8,
              decoration: BoxDecoration(
                color: AppThemes.color3,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppThemes.color4,
                  width: 1,
                ),
              ),
              padding: 12,
              child: Column(
                children: [
                  Expanded(
                    child: RContainer(
                      bgColor: AppThemes.color9,
                      borderRadius: 4,
                      child: const SizedBox.expand(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  int calculateCrossAxisCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    if (width < 575) {
      return 1; // Mobile
    } else if (width < 1300) {
      return 3; // Tablet
    } else if (width < 1920) {
      return 4; // Desktop
    } else {
      return 5; // Large screens
    }
  }
}