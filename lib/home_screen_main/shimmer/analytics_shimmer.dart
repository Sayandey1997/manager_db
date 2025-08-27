import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class AnalyticsShimmer extends StatelessWidget {
  const AnalyticsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    bool isSmallScreen = false;
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1200) {
          isSmallScreen = false;
        } else {
          isSmallScreen = true;
        }
        return Container(
          color: AppThemes.color2,
          child:
          SingleChildScrollView(
            child:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                (isSmallScreen)?
                Column(
                  children: [
                    Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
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
                Padding(
                  padding: const EdgeInsets.only(top: 17),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),])

                    :

                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 165,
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


                Padding(
                  padding: const EdgeInsets.only(top: 17, bottom: 17),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 455,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 455,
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
                Padding(
                  padding: const EdgeInsets.only(bottom: 17),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 455,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 17),
                      Expanded(
                        flex: 1,
                        child: Shimmer(
                          child: RContainer(
                            height: 455,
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


              ],
            ),
          ),
        );
      }
    );
  }
}
