import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class DomainSecond extends StatelessWidget {
  const DomainSecond({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.canvasBg,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 30.0),
        child: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 30, bottom: 30),
                    child: Row(
                      children: [
                        Row(
                          children: [
                            Shimmer(
                              child: RContainer(
                                height: 13,
                                width: 117,
                                decoration: BoxDecoration(
                                  color: AppThemes.color7,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Shimmer(
                                    child: RContainer(
                                      height: 16,
                                      width: 16,
                                      decoration: BoxDecoration(
                                        color: AppThemes.color7,
                                        shape: BoxShape.rectangle,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    top: -4,
                                    right: -4,
                                    child: Shimmer(
                                      child: RContainer(
                                        height: 10,
                                        width: 10,
                                        decoration: BoxDecoration(
                                          color: AppThemes.color7,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                      ),
                                    ),
                                  ),
                                ]
                            ),
                          ],
                        ),
                        const Spacer(),
                        Shimmer(
                          child: RContainer(
                            height: 15,
                            width: 33,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                        const SizedBox(width: 42),
                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Shimmer(
                            child: RContainer(
                              height: 15,
                              width: 68,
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

                  Divider(),

                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Shimmer(
                          child: RContainer(
                            height: 13,
                            width: 708,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),

                        const SizedBox(height:10),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: Shimmer(
                            child: RContainer(
                              height: 10,
                              width: 708,
                              decoration: BoxDecoration(
                                color: AppThemes.color7,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),
                        Shimmer(
                          child: RContainer(
                            height: 7,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 21,left: 20, bottom: 25, right: 20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Shimmer(
                                child: RContainer(
                                  height: 9,
                                  width: 122,
                                  decoration: BoxDecoration(
                                    color: AppThemes.color7,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                              Spacer(),
                              Shimmer(
                                child: RContainer(
                                  height: 14,
                                  width: 14,
                                  decoration: BoxDecoration(
                                    color: AppThemes.color7,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 36.5),
                              Shimmer(
                                child: RContainer(
                                  height: 15,
                                  width: 70,
                                  decoration: BoxDecoration(
                                    color: AppThemes.color7,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Divider(),

                        const SizedBox(height: 30),
                        Shimmer(
                          child: RContainer(
                            height: 28,
                            width: double.infinity,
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
                            width: 157,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 30, bottom: 30),
                          child: Row(
                            children: [
                              Shimmer(
                                child: RContainer(
                                  height: 10,
                                  width: 552,
                                  decoration: BoxDecoration(
                                    color: AppThemes.color7,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),

                              SizedBox(width: 16),
                              Shimmer(
                                child: RContainer(
                                  height: 10,
                                  width: 102,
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
                          padding: const EdgeInsets.only(left: 20, right: 10, bottom: 30),
                          child: Row(
                              children: [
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

                                const SizedBox(width: 421),
                                Shimmer(
                                  child: RContainer(
                                    height: 14,
                                    width: 14,
                                    decoration: BoxDecoration(
                                      color: AppThemes.color7,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 38),
                                Shimmer(
                                  child: RContainer(
                                    height: 9,
                                    width: 154,
                                    decoration: BoxDecoration(
                                      color: AppThemes.color7,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                ),

                                Spacer(),
                                Shimmer(
                                  child: RContainer(
                                    height: 14,
                                    width: 14,
                                    decoration: BoxDecoration(
                                      color: AppThemes.color7,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                ),
                              ]
                          ),
                        ),

                        Divider(),

                        const SizedBox(height: 30),
                        Shimmer(
                          child: RContainer(
                            height: 28,
                            width: double.infinity,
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
                            height: 10,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),

                        const SizedBox(height: 27),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Shimmer(
                            child: RContainer(
                              height: 9,
                              width: 181,
                              decoration: BoxDecoration(
                                color: AppThemes.color7,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 83),
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: Shimmer(
                            child: RContainer(
                              height: 15,
                              width: 59,
                              decoration: BoxDecoration(
                                color: AppThemes.color7,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        Divider(),

                        Padding(
                          padding: const EdgeInsets.only(top: 30),
                          child: Row(
                            children: [
                              Shimmer(
                                child: RContainer(
                                  height: 28,
                                  width: 513,
                                  decoration: BoxDecoration(
                                    color: AppThemes.color7,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                              Spacer(),
                              const SizedBox(height: 45),
                              Shimmer(
                                child: RContainer(
                                  height: 15,
                                  width: 100,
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
                            height: 7,
                            width: 513,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),
                        Shimmer(
                          child: RContainer(
                            height: 28,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppThemes.color7,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),

                        const SizedBox(height: 38),
                        Padding(
                          padding: const EdgeInsets.only(left:20),
                          child: Shimmer(
                            child: RContainer(
                              height: 15,
                              width: 82,
                              decoration: BoxDecoration(
                                color: AppThemes.color7,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              )
            ),
        ),
      ),
    );
  }
}
