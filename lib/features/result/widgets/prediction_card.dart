import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../models/prediction.dart';
import '../../../providers/language_provider.dart';

class PredictionCard extends StatelessWidget {
  final PredictionItemModel prediction;

  const PredictionCard({super.key, required this.prediction});

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final disease = prediction.disease;
    final color = disease.colorValue;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 20),
      color: isDark ? const Color(0xff14221D) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Container(
            padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: color,
                  radius: isSmallScreen ? 16 : 18,
                  child: Text(
                    prediction.fecesNumber.toString(),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${lp.translate('Kotoran', 'Feces')} #${prediction.fecesNumber}",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: isSmallScreen ? 14 : 16,
                        ),
                      ),
                      Text(
                        lp.translateStatus(disease.label),
                        style: GoogleFonts.poppins(
                          color: color,
                          fontWeight: FontWeight.w600,
                          fontSize: isSmallScreen ? 12 : 14,
                        ),
                      ),
                    ],
                  ),
                ),
                _SeverityChip(
                  severity: lp.translateStatus(disease.severity), 
                  color: color,
                  isSmall: isSmallScreen,
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Confidence Scores
                Row(
                  children: [
                    _ConfidenceItem(
                      label: lp.translate("Deteksi (YOLO)", "Detection (YOLO)"),
                      value: prediction.detection.confidence,
                      icon: Icons.center_focus_strong,
                    ),
                    const SizedBox(width: 12),
                    _ConfidenceItem(
                      label: lp.translate("Klasifikasi (CNN)", "Classification (CNN)"),
                      value: prediction.prediction.confidence,
                      icon: Icons.psychology,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Description
                Text(
                  lp.translate("Deskripsi", "Description"),
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  lp.translateDynamic(disease.description),
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: isDark ? Colors.white60 : Colors.grey[700],
                    height: 1.5,
                  ),
                ),
                
                if (disease.recommendation.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(
                    lp.translate("Rekomendasi Tindakan", "Recommended Actions"),
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  _RecommendationList(
                    recommendations: disease.recommendation,
                    lp: lp,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SeverityChip extends StatelessWidget {
  final String severity;
  final Color color;
  final bool isSmall;

  const _SeverityChip({
    required this.severity, 
    required this.color,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 8 : 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        severity.toUpperCase(),
        style: TextStyle(
          color: Colors.white,
          fontSize: isSmall ? 9 : 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _ConfidenceItem extends StatelessWidget {
  final String label;
  final double value;
  final IconData icon;

  const _ConfidenceItem({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return Expanded(
      child: Container(
        padding: EdgeInsets.all(isSmallScreen ? 8 : 12),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, size: isSmallScreen ? 14 : 16, color: Colors.blueGrey),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey),
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                "${value.toStringAsFixed(1)}%",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: isSmallScreen ? 13 : 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationList extends StatelessWidget {
  final List<String> recommendations;
  final LanguageProvider lp;

  const _RecommendationList({required this.recommendations, required this.lp});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: recommendations.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle, color: Color(0xff2E7D5A), size: 16),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                lp.translateDynamic(item),
                style: GoogleFonts.poppins(fontSize: 13, height: 1.4),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }
}
