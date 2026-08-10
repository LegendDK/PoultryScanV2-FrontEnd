import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class HistoryEmpty extends StatelessWidget {
  final String? category;
  final bool isAll;

  const HistoryEmpty({
    super.key,
    this.category,
    this.isAll = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();

    bool isHealthy = false;
    if (category != null) {
      final lowCat = category!.toLowerCase();
      if (lowCat.contains("healthy") || lowCat.contains("sehat")) {
        isHealthy = true;
      }
    }

    String title;
    String description;
    IconData icon;
    Color iconColor;

    if (isAll) {
      title = lp.translate("Belum Ada Riwayat", "No History Yet");
      description = lp.translate(
        "Riwayat pemindaian Anda akan muncul di sini.",
        "Your scan history will appear here.",
      );
      icon = Icons.history;
      iconColor = isDark ? Colors.white24 : Colors.grey[300]!;
    } else if (isHealthy) {
      title = lp.translate("Belum ada riwayat kondisi sehat", "No healthy condition history");
      description = lp.translate(
        "Belum ditemukan hasil pemeriksaan dengan kondisi sehat.",
        "No examination result has indicated a healthy condition yet.",
      );
      icon = Icons.check_circle_outline_rounded;
      iconColor = const Color(0xff43936C).withOpacity(0.5);
    } else {
      final catName = lp.translateStatus(category ?? "");
      title = lp.translate(
        "Belum ada riwayat $catName",
        "No $catName history",
      );
      description = lp.translate(
        "Belum pernah terdeteksi pada hasil pemeriksaan Anda.",
        "It has not been detected in your examination history.",
      );
      icon = Icons.coronavirus_outlined;
      iconColor = const Color(0xffE25C5C).withOpacity(0.5);
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 60,
              color: iconColor,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white70 : Colors.grey[800],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: isDark ? Colors.white38 : Colors.grey[600],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
