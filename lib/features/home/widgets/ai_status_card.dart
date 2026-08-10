import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../providers/language_provider.dart';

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
    final lp = context.watch<LanguageProvider>();
    final backgroundColor = online ? const Color(0xff43936C) : const Color(0xffE25C5C);
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 20 : 24, vertical: isSmallScreen ? 20 : 26),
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
                      size: 6,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      lp.translate("Status AI", "AI Status"),
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: isSmallScreen ? 11 : 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    online ? lp.translate("Model Online", "Model Online") : lp.translate("Model Offline", "Model Offline"),
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: isSmallScreen ? 22 : 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "$model · ${lp.translate('Akurasi', 'Accuracy')} ${accuracy.toStringAsFixed(0)}%",
                    style: GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: isSmallScreen ? 12 : 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Icon container with more flexible constraints
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isSmallScreen ? 50 : 70,
              maxHeight: isSmallScreen ? 50 : 70,
            ),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(isSmallScreen ? 16 : 24),
                ),
                child: Icon(
                  Icons.memory,
                  color: Colors.white,
                  size: isSmallScreen ? 28 : 38,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
