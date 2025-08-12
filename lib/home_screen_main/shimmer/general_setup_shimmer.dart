import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class GeneralSetupShimmer extends StatelessWidget {
  const GeneralSetupShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppThemes.color2,
      child: SingleChildScrollView(
        child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child:
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Shimmer(
                          child: RContainer(
                            height: 10,
                            width: 160,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        Shimmer(
                          child: RContainer(
                            height: 30,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Shimmer(
                          child: RContainer(
                            height: 10,
                            width: 160,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Shimmer(
                          child: RContainer(
                            height: 30,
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
            ),
            Padding(
              padding: const EdgeInsets.only(top: 55),
              child: Shimmer(
                child: RContainer(
                  height: 10,
                  width: 153,
                  decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Shimmer(
                      child: RContainer(
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppThemes.color7,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 23),
            Shimmer(
              child: RContainer(
                height: 37,
                width: 88,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            SizedBox(height: 35),
            Shimmer(
              child: RContainer(
                height: 10,
                width: 130,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 0, top: 10, bottom: 20, right: 30),
              child: Wrap(
                spacing: 15, // horizontal spacing
                runSpacing: 10, // vertical spacing when wrapped
                children: List.generate(7, (_) {
                  return Shimmer(
                    child: RContainer(
                      height: 41,
                      width: 80,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  );
                }),
              ),
            ),


            const SizedBox(height: 30),
            Shimmer(
              child: RContainer(
                height: 10,
                width: 150,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Shimmer(
              child: RContainer(
                height: 55,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 30),
            Divider(),
            const SizedBox(height: 30),
            Shimmer(
              child: RContainer(
                height: 31,
                width: 140,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 10),
            Shimmer(
              child: RContainer(
                height: 9,
                width: 553,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 30),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Shimmer(
                        child: RContainer(
                          height: 10,
                          width: 90,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      SizedBox(height: 10,),
                      Shimmer(
                        child: RContainer(
                          height: 7,
                          width: 200,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      SizedBox(height: 10,),
                      Shimmer(
                        child: RContainer(
                          height: 7,
                          width: 170,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Shimmer(
                        child: RContainer(
                          height: 10,
                          width: 90,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Shimmer(
                        child: RContainer(
                          height: 7,
                          width: 200,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      SizedBox(height: 10,),
                      Shimmer(
                        child: RContainer(
                          height: 7,
                          width: 170,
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
              padding: const EdgeInsets.only(top: 30),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Shimmer(
                          child: RContainer(
                            height: 30,
                            width: 55,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),
                        Shimmer(
                          child: RContainer(
                            height: 30,
                            width: 25,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),
                        Expanded(
                          child: Shimmer(
                            child: RContainer(
                              height: 30,
                              decoration: BoxDecoration(
                                color: AppThemes.color7,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      children: [
                        Shimmer(
                          child: RContainer(
                            height: 30,
                            width: 55,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),
                        Shimmer(
                          child: RContainer(
                            height: 30,
                            width: 25,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),
                        Expanded(
                          child: Shimmer(
                            child: RContainer(
                              height: 30,
                              decoration: BoxDecoration(
                                color: AppThemes.color7,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(bottom: 50),
              child: Shimmer(
                child: RContainer(
                  height: 31,
                  width: 82,
                  decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
