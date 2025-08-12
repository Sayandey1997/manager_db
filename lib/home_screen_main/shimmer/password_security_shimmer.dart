import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class PasswordSecurityShimmer extends StatelessWidget {
  const PasswordSecurityShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppThemes.color2,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              ...List.generate(7, (index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Shimmer(
                      child: RContainer(
                        height: 28,
                        width: 1051,
                        decoration: BoxDecoration(
                          color: AppThemes.color7,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  );
                }

                // Default rectangles
                return Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Shimmer(
                    child: RContainer(
                      height: 45,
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
