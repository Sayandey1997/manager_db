import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class CreateTableCommonViewShimmer extends StatefulWidget implements PreferredSizeWidget {
  const CreateTableCommonViewShimmer({super.key});

  @override
  State<CreateTableCommonViewShimmer> createState() => _CreateTableCommonViewShimmerState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _CreateTableCommonViewShimmerState extends State<CreateTableCommonViewShimmer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Shimmer(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) => buildTableColumns(index),
          ),
        ),
      ),
    );
  }

  Widget buildTableColumns(int i) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          shimmerContainer(width: 120, height: 25),
          const SizedBox(width: 16),
          shimmerContainer(width: 50, height: 25),
        ],
      ),
    );
  }

  Widget shimmerContainer({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white30,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
