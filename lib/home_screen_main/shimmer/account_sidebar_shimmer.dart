import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ShimmerAccountSidebar extends StatelessWidget {
  const ShimmerAccountSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.canvasBg,
      body: Padding(
        padding: const EdgeInsets.only(top: 27.0, left: 16.0, right: 12),
        child: RContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 32,
                    width: 228,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                ...List.generate(4, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Shimmer(
                      child: RContainer(
                        height: 32,
                        width: 228,
                        decoration: BoxDecoration(
                          color: AppThemes.color7,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
    );
  }
}
