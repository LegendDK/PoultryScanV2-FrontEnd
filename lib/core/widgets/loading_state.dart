import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  Widget _box({
    double height = 18,
    double width = double.infinity,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            _box(height: 180),

            const SizedBox(height: 20),

            _box(width: 220),

            const SizedBox(height: 10),

            _box(width: 160),

            const SizedBox(height: 30),

            _box(height: 90),

            const SizedBox(height: 20),

            _box(height: 90),

            const SizedBox(height: 20),

            _box(height: 90),
          ],
        ),
      ),
    );
  }
}