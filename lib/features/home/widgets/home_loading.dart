import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeLoading extends StatelessWidget {
  const HomeLoading({super.key});

  Widget _box({
    required BuildContext context,
    double? height, // Made optional
    double width = double.infinity,
    double radius = 10,
    EdgeInsets? margin,
    EdgeInsets? padding,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: height,
      width: width,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenHeight = MediaQuery.of(context).size.height;
    final spacing = (screenHeight * 0.03).clamp(16.0, 26.0);
    
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.white10 : Colors.grey.shade300,
      highlightColor: isDark ? Colors.white24 : Colors.grey.shade100,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Placeholder
            Container(
              height: screenHeight * 0.25,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
            ),
            
            SizedBox(height: spacing),
            
            // Today Summary Placeholder
            _box(
              context: context,
              height: 160, 
              margin: const EdgeInsets.symmetric(horizontal: 24),
              radius: 28,
            ),
            
            SizedBox(height: spacing),
            
            // Stats Placeholder
            _box(
              context: context,
              height: 180, 
              margin: const EdgeInsets.symmetric(horizontal: 24),
              radius: 30,
            ),

            SizedBox(height: spacing),
            
            // Weekly Overview Placeholder
            _box(
              context: context,
              height: 220, 
              margin: const EdgeInsets.symmetric(horizontal: 24),
              radius: 28,
            ),
            
            SizedBox(height: spacing),
            
            // AI Status Placeholder
            _box(
              context: context,
              height: 110, 
              margin: const EdgeInsets.symmetric(horizontal: 24),
              radius: 35,
            ),
            
            SizedBox(height: spacing),
            
            // Farm Conditions Placeholder
            _box(
              context: context,
              height: 150,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              radius: 28,
            ),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
