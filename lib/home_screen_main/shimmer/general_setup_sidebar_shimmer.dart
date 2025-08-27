import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class GeneralSetupSidebarSidebar extends StatelessWidget {
  const GeneralSetupSidebarSidebar({super.key});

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
                  Shimmer(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 25, right: 25),
                      child: RContainer(
                        width: 10,
                        height: 6.67,
                        decoration: BoxDecoration(
                          color: AppThemes.color7,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Shimmer(
                    child: RContainer(
                      height: 17,
                      width: 107,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),

                ],
              ),
              const SizedBox(height: 22),
              ...List.generate(5, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4, left: 16),
                  child: Shimmer(
                    child: RContainer(
                      width: 228,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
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
                  borderRadius: BorderRadius.circular(6),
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
