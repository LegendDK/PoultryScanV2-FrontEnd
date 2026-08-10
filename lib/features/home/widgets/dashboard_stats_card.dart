import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../providers/history_provider.dart';
import '../../../providers/language_provider.dart';

class DashboardStatsCard extends StatelessWidget {
  const DashboardStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final hp = context.watch<HistoryProvider>();
    final lp = context.watch<LanguageProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    final dominantText = hp.dominantDiseaseOverall;
    final isHealthyDominant = dominantText.contains("Sehat") || dominantText.toLowerCase() == "healthy";

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: EdgeInsets.all(isSmallScreen ? 18 : 24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff14221D) : Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    lp.translate("Statistik Akumulasi", "Accumulated Statistics"),
                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 16 : 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.analytics_outlined, color: const Color(0xff2E7D5A), size: isSmallScreen ? 20 : 24),
            ],
          ),
          const SizedBox(height: 20),
          
          // Main Stats
          Row(
            children: [
              _buildBigStat(
                context,
                lp.translate("Total Scan", "Total Scans"),
                hp.totalScan.toString(),
                Icons.history,
                const Color(0xff2E7D5A),
              ),
              const SizedBox(width: 12),
              _buildBigStat(
                context,
                lp.translate("Total Objek", "Total Objects"),
                hp.totalDetectedFeces.toString(),
                Icons.grid_view_rounded,
                const Color(0xff3B82F6),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          
          // Dominant Condition/Disease
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                isHealthyDominant 
                  ? lp.translate("Kondisi Dominan:", "Dominant Condition:") 
                  : lp.translate("Penyakit Dominan:", "Dominant Disease:"), 
                style: const TextStyle(color: Colors.grey, fontSize: 12)
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (isHealthyDominant ? Colors.green : const Color(0xffF59E0B)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    lp.translateStatus(dominantText),
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                      color: isHealthyDominant ? Colors.green : const Color(0xffF59E0B),
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // Disease Breakdown (Progress Bars)
          _buildDiseaseProgress(lp.translate("Sehat", "Healthy"), hp.totalHealthyFeces, hp.totalDetectedFeces, Colors.green),
          const SizedBox(height: 12),
          _buildDiseaseProgress(lp.translate("Sakit", "Sick"), hp.totalSickFeces, hp.totalDetectedFeces, Colors.red),
        ],
      ),
    );
  }

  Widget _buildBigStat(BuildContext context, String label, String value, IconData icon, Color color) {
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return Expanded(
      child: Container(
        padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: isSmallScreen ? 18 : 20),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(label, 
                style: const TextStyle(color: Colors.grey, fontSize: 10)),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: isSmallScreen ? 18 : 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiseaseProgress(String label, int count, int total, Color color) {
    final double percent = total == 0 ? 0 : count / total;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500))
              )
            ),
            const SizedBox(width: 8),
            Text("$count", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 6,
            backgroundColor: color.withOpacity(0.1),
            color: color,
          ),
        ),
      ],
    );
  }
}
