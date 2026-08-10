import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DiseaseDistributionCard extends StatelessWidget {
  final Widget chart;
  final Widget legend;

  const DiseaseDistributionCard({
    super.key,
    required this.chart,
    required this.legend,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isDark ? [] : [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Distribusi Penyakit",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xff111827),
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              // If width is too small, stack chart and legend vertically
              if (constraints.maxWidth < 450) {
                return Column(
                  children: [
                    SizedBox(
                      height: 240, // Slightly smaller height for vertical stack
                      child: chart,
                    ),
                    const SizedBox(height: 32),
                    legend,
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: chart,
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 5,
                    child: legend,
                  )
                ],
              );
            }
          )
        ],
      ),
    );
  }
}
