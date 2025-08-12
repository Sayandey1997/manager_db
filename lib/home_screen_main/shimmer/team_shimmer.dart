import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';


class TeamShimmer extends StatelessWidget {
  const TeamShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();

    return Scrollbar(
      controller: scrollController,
      thumbVisibility: true,
      thickness: 8,
      radius: const Radius.circular(4),
      child: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...List.generate(20, (index) {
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
    );
  }
}
