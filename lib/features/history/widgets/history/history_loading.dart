import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HistoryLoading extends StatelessWidget {
  const HistoryLoading({super.key});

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
    
    // Lighter colors for dark mode to make it visible against #0A1410
    final Color baseColor = isDark ? const Color(0xff22332D) : Colors.grey.shade300;
    final Color highlightColor = isDark ? const Color(0xff2D423A) : Colors.grey.shade100;
    
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _box(context: context, height: 56), // Search bar placeholder
            const SizedBox(height: 20),
            Row(
              children: [
                _box(context: context, width: 80, height: 36),
                const SizedBox(width: 10),
                _box(context: context, width: 80, height: 36),
                const SizedBox(width: 10),
                _box(context: context, width: 80, height: 36),
              ],
            ), // Filter chips placeholder
            const SizedBox(height: 30),
            _box(context: context, width: 120, height: 24), // Section title placeholder
            const SizedBox(height: 16),
            _box(context: context, height: 100), // List item 1
            const SizedBox(height: 16),
            _box(context: context, height: 100), // List item 2
            const SizedBox(height: 16),
            _box(context: context, height: 100), // List item 3
          ],
        ),
      ),
    );
  }
}
