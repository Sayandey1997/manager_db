import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';


class GeneralInfoShimmer extends StatelessWidget {
  const GeneralInfoShimmer({super.key});

  @override
  Widget build(BuildContext context) {
     return
      Container(
        color: AppThemes.color2,
        child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 78,
                    width: 78,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Shimmer(
                        child: RContainer(
                          height: 10,
                          width: 158,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                  SizedBox(height: 18),
                      Shimmer(
                        child: RContainer(
                          height: 10,
                          width: 101,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                  SizedBox(height: 18),
                      Shimmer(
                        child: RContainer(
                          height: 10,
                          width: 187,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.only( top: 30, bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Shimmer(
                    child: RContainer(
                      width: 70,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Shimmer(
                    child: RContainer(
                      width: 400,
                      height: 31,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),

                  SizedBox(height: 30),
                  Shimmer(
                    child: RContainer(
                      width: 70,
                      height: 31,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),

                  SizedBox(height: 800),
                  Shimmer(
                    child: RContainer(
                      width: 150,
                      height: 31,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
  }
}
