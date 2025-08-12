import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class DomainShimmer extends StatelessWidget {
  const DomainShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppThemes.color2,
      child:
      Padding(
        padding: const EdgeInsets.only(top: 7),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer(
                  child: RContainer(
                    height: 9,
                    width: 135,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),

                const SizedBox(height:10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Shimmer(
                        child: RContainer(
                          height: 31,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Shimmer(
                      child: RContainer(
                        height: 30,
                        width: 102,
                        decoration: BoxDecoration(
                          color: AppThemes.color7,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Divider(),

                Padding(
                  padding: const EdgeInsets.only(top: 27, bottom: 25, right: 20),
                  child:
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Shimmer(
                        child: RContainer(
                          height: 24,
                          width: 150,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      SizedBox(height:10),
                      Shimmer(
                        child: RContainer(
                          height: 9,
                          width: 170,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 43),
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
                    ],
                  ),
                ),

                SizedBox(height: 30),
                Divider(),

                Padding(
                  padding: const EdgeInsets.only(top: 30, bottom: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Shimmer(
                        child: RContainer(
                          height: 25,
                          width: 110,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      SizedBox(height:10),
                      Shimmer(
                        child: RContainer(
                          height: 9,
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

                Shimmer(
                  child: RContainer(
                    height: 9,
                    width: 95,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              SizedBox(height: 10),
                Shimmer(
                  child: RContainer(
                    height: 66,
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
                    width: 91,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),

                SizedBox(height: 30),
                Divider(),

                Padding(
                  padding: const EdgeInsets.only(top:20),
                  child: Row(
                    children: [
                      Shimmer(
                        child: RContainer(
                          height: 25,
                          width: 120,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      Spacer(),
                      Shimmer(
                        child: RContainer(
                          height: 31,
                          width: 132,
                          decoration: BoxDecoration(
                            color: AppThemes.color7,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top:10, bottom: 30),
                  child: Column(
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
                    ],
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
          ],
        ),
      ),
    );
  }
}
