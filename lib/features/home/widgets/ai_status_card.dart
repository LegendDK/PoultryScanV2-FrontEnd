import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AIStatusCard extends StatelessWidget {
  final bool online;
  final String model;
  final double accuracy;
  final String lastUpdate;

  const AIStatusCard({
    super.key,
    required this.online,
    required this.model,
    required this.accuracy,
    required this.lastUpdate,
  });

  @override
  Widget build(BuildContext context) {
    // Exact green from common modern UI palettes or matching the screenshot
    final backgroundColor = online ? const Color(0xff43936C) : const Color(0xffE25C5C);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(35),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 8,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "AI Status",
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  online ? "Model Online" : "Model Offline",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "$model · ${accuracy.toStringAsFixed(0)}% Accuracy",
                  style: GoogleFonts.poppins(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.memory,
              color: Colors.white,
              size: 38,
            ),
          ),
        ],
      ),
    );
  }
}
