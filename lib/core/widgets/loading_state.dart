import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  Widget _box({
    required BuildContext context,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color baseColor = isDark ? const Color(0xff22332D) : Colors.grey.shade300;
    final Color highlightColor = isDark ? const Color(0xff2D423A) : Colors.grey.shade100;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _box(context: context, height: 180),
            const SizedBox(height: 20),
            _box(context: context, width: 220),
            const SizedBox(height: 10),
            _box(context: context, width: 160),
            const SizedBox(height: 30),
            _box(context: context, height: 90),
            const SizedBox(height: 20),
            _box(context: context, height: 90),
            const SizedBox(height: 20),
            _box(context: context, height: 90),
          ],
        ),
      ),
    );
  }
}
