import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class SeoShimmer extends StatelessWidget {
  const SeoShimmer({super.key});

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
              padding: const EdgeInsets.symmetric(vertical: 36),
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
              padding: const EdgeInsets.only(bottom: 35),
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

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 10,
                    width: 110,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),


            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: Shimmer(
                child: RContainer(
                  height: 31,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
              ],
         ),

            Divider(),

            const SizedBox(height: 27),
            Shimmer(
              child: RContainer(
                height: 25,
                width: 230,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 10),
            Shimmer(
              child: RContainer(
                height: 7,
                width: 516,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top:30, bottom: 30),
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

            Divider(),

            const SizedBox(height: 30),
            Shimmer(
              child: RContainer(
                height: 25,
                width: 230,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 10),
            Shimmer(
              child: RContainer(
                height: 7,
                width: 516,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top:30, bottom: 30),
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

            Divider(),

            const SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 25,
                    width: 230,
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
                width: 480,
                decoration: BoxDecoration(
                  color: AppThemes.color7,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              ),
              ],
            ),
            SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 10,
                    width: 100,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Shimmer(
                  child: RContainer(
                    height: 31,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Divider(),
            const SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 25,
                    width: 230,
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
                    width: 480,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 10,
                    width: 100,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Shimmer(
                  child: RContainer(
                    height: 31,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
                Shimmer(
                  child: RContainer(
                    height: 31,
                    width: 114,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
