import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class GeneralInfoWorkspaceShimmer extends StatelessWidget {
  const GeneralInfoWorkspaceShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return
      SingleChildScrollView(
        child: Container(
          color: AppThemes.color2,
          child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Shimmer(
                  child: RContainer(
                    height: 9,
                    width: 116,
                    decoration: BoxDecoration(
                      color: AppThemes.color7,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10),
              Shimmer(
                child: RContainer(
                  height: 41,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),

              SizedBox(height:45),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Shimmer(
                    child: RContainer(
                      height: 85,
                      width: 85,
                      decoration: BoxDecoration(
                        color: AppThemes.color7,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 12, top: 15),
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
                        SizedBox(height: 12),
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
                        SizedBox(height: 12),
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


                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(top: 25),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Shimmer(
                          child: RContainer(
                            height: 57,
                            width: 57,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 10,left: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Shimmer(
                                child: RContainer(
                                  height: 20,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    color: AppThemes.color7,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),

                          SizedBox(height: 4),
                          Shimmer(
                            child: RContainer(
                              height:9,
                              width: 227,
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
                          padding: const EdgeInsets.only(left: 30, top: 7),
                          child: Shimmer(
                            child: RContainer(
                              height:20,
                              width: 40,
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


              Padding(
                padding: const EdgeInsets.only( top: 25, bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Shimmer(
                      child: RContainer(
                        width: 117,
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
        ),
      );
  }
}
