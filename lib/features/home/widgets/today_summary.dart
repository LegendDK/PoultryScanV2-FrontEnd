import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../providers/language_provider.dart';

class TodaySummary extends StatelessWidget {
  final int total;
  final int healthy;
  final int disease;

  const TodaySummary({
    super.key,
    required this.total,
    required this.healthy,
    required this.disease,
  });

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    
    String date;
    try {
      date = DateFormat("d MMM", lp.locale.languageCode).format(DateTime.now());
    } catch (_) {
      date = DateFormat("d MMM").format(DateTime.now());
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: isDark ? [] : [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  lp.translate("Ringkasan Hari Ini", "Today's Summary"),
                  style: GoogleFonts.poppins(
                    fontSize: isSmallScreen ? 16 : 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xffE8F5EE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  date,
                  style: GoogleFonts.poppins(
                    color: const Color(0xff2E7D5A),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmallScreen ? 16 : 20),
          LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                children: [
                  Expanded(
                    child: _Item(
                      icon: Icons.center_focus_weak,
                      value: total.toString(),
                      title: lp.translate("Total Scan", "Total Scans"),
                      color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xffEAF5EF),
                      iconColor: const Color(0xff2E7D5A),
                      isSmall: isSmallScreen,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _Item(
                      icon: Icons.check_circle_outline,
                      value: healthy.toString(),
                      title: lp.translate("Sehat", "Healthy"),
                      color: isDark ? Colors.green.withOpacity(0.1) : const Color(0xffE8FFF1),
                      iconColor: Colors.green,
                      isSmall: isSmallScreen,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _Item(
                      icon: Icons.warning_amber_rounded,
                      value: disease.toString(),
                      title: lp.translate("Penyakit", "Diseased"),
                      color: isDark ? Colors.red.withOpacity(0.1) : const Color(0xffffeeee),
                      iconColor: Colors.red,
                      isSmall: isSmallScreen,
                    ),
                  ),
                ],
              );
            }
          ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final IconData icon;
  final String value;
  final String title;
  final Color color;
  final Color iconColor;
  final bool isSmall;

  const _Item({
    required this.icon,
    required this.value,
    required this.title,
    required this.color,
    required this.iconColor,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: EdgeInsets.symmetric(vertical: isSmall ? 12 : 16, horizontal: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark ? Colors.black26 : Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: isSmall ? 18 : 22),
          ),
          SizedBox(height: isSmall ? 6 : 10),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: isSmall ? 18 : 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: isSmall ? 10 : 12,
              color: isDark ? Colors.white70 : Colors.grey
            ),
          ),
        ],
      ),
    );
  }
}
