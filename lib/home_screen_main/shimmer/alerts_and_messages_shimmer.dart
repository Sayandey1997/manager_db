import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';


class AlertsAndMessagesShimmer extends StatelessWidget {
  const AlertsAndMessagesShimmer({super.key});

  Widget shimmerBox({
    required double width,
    required double height,
    double borderRadius = 6,
  }) {
    return Shimmer(
      child: RContainer(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppThemes.color7,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return
      Container(
        color: AppThemes.color2,
        child: Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 33, right: 10, bottom: 0),
                child: Wrap(
                  spacing: 40,
                  runSpacing: 10,
                  children: List.generate(
                    5,
                        (_) => shimmerBox(width: 80, height: 20),
                  ),
                ),
              ),
              const Divider(),

              ...List.generate(4, (_) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 10,
                        top: 30,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          shimmerBox(width: 28, height: 28),
                          const SizedBox(width: 14),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              shimmerBox(
                                width: screenWidth * 0.5,
                                height: 11,
                              ),
                              const SizedBox(height: 8),
                              shimmerBox(
                                width: screenWidth * 0.45,
                                height: 9,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                  ],
                );
              }),
            ],
          ),
        ),
      );
  }
}