import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';


class MembersShimmer extends StatelessWidget {
  const MembersShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppThemes.color2,
      child:
      SingleChildScrollView(
        child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...List.generate(20, (index) {
              return Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Shimmer(
                    child: RContainer(
                      height: 45,
                      width: double.infinity,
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
    );
  }
}
