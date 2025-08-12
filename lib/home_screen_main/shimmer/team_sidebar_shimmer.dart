import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class TeamSidebar extends StatelessWidget {
  const TeamSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.canvasBg,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 30.0),
        child: RContainer(
          width: 256,
          color: AppThemes.fixColor4,
          child: Column(
            children: [
              Row(
                children: [
                 /* Shimmer(
                    child: RContainer(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),*/
                  const SizedBox(width: 16),
                  Shimmer(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: RContainer(
                        height: 17,
                        width: 127,
                        decoration: BoxDecoration(
                          color: AppThemes.color7,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),

                ],
              ),
              const SizedBox(height: 22),
              ...List.generate(3, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8, left: 16),
                  child: Shimmer(
                    child: RContainer(
                      width: 228,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                );
              }),
              const Spacer(),
              Shimmer(child:
              RContainer(
                height: 107,
                width: 228,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
