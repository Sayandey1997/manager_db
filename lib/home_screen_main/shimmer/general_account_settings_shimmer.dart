import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:shimmer_animation/shimmer_animation.dart';


class ShimmerGeneralAccountSettings extends StatelessWidget {
  const ShimmerGeneralAccountSettings({super.key});

  Widget line({double height = 28, double width = double.infinity}) {
    return Shimmer(
      child: RContainer(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: AppThemes.color7,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.color2,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            line(height: 28, width: 304),
            const SizedBox(height: 4),
            line(height: 20, width: 304),

            Align(
              alignment: Alignment.topRight,
              child: Shimmer(
                child: RContainer(
                  width: 70,
                  height: 15,
                  decoration: BoxDecoration(
                    color: AppThemes.color7,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 36.5),

            Padding(
              padding: const EdgeInsets.only(left: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  line(height: 10, width: 74,),


                  const SizedBox(height: 10),
                  line(height: 9, width: 237),

                  const SizedBox(height: 18),
                  line(height: 10, width: 164),
                ],
              ),
            ),

            const SizedBox(height: 36.5),
            line(height: 10, width: 544),

            const SizedBox(height: 21),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  line(height: 9, width: 32),
                ],
              ),
            ),


            Padding(
              padding: const EdgeInsets.only(left: 20, top: 49),
              child: line(height: 15, width: 28),
            ),

            const Spacer(),
            line(height: 10, width: 215),
          ],
        ),
      ),
    );
  }
}
