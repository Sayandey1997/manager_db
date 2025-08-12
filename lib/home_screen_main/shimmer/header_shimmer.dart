import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class ShimmerHeader extends StatelessWidget {
  const ShimmerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.canvasBg,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: RContainer(
                height: 75,
                child: Row(
                  children: [
                  Shimmer(
                      //color: AppThemes.color9,
                      //colorOpacity: 0.6,
                      child:RContainer(
                width: 38.46,
                  height: 39.59,
                  decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  )
                  ),


                  const SizedBox(width: 196),
                  Shimmer(
                    child: RContainer(
                                width: 54.88,
                                height: 33,
                                decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                  ),

                   //const Spacer(),
                   const SizedBox(width: 790),

              // Right side buttons
             Shimmer(child:
              RContainer(
                width: 36,
                height: 31,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),),


              const SizedBox(width: 22),
              Shimmer(child:
                    RContainer(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  shape: BoxShape.circle,
                ),
              ),),

              const SizedBox(width: 24),
              Shimmer(
                child: RContainer(
                  width: 47,
                  height: 31,
                  decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(4),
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
