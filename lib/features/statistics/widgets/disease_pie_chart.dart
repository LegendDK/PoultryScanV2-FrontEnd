import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../models/history_model.dart';
import '../../../providers/language_provider.dart';

class DiseasePieChart extends StatefulWidget {
  final List<HistoryModel> history;

  const DiseasePieChart({
    super.key,
    required this.history,
  });

  @override
  State<DiseasePieChart> createState() => _DiseasePieChartState();
}

class _DiseasePieChartState extends State<DiseasePieChart> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    int healthyCount = 0;
    int salmonellaCount = 0;
    int coccidiosisCount = 0;
    int ncdCount = 0;

    for (var scan in widget.history) {
      healthyCount += scan.summary.counts['Healthy'] ?? 0;
      salmonellaCount += scan.summary.counts['Salmonella'] ?? 0;
      coccidiosisCount += scan.summary.counts['Coccidiosis'] ?? 0;
      ncdCount += scan.summary.counts['Newcastle Disease'] ?? 0;
    }

    final total = healthyCount + salmonellaCount + coccidiosisCount + ncdCount;
    final lp = context.watch<LanguageProvider>();

    String centerLabel = lp.translate("Total Objek", "Total Objects");
    num centerTargetValue = total;

    if (touchedIndex != -1) {
      switch (touchedIndex) {
        case 0:
          centerLabel = lp.translateStatus("Healthy");
          centerTargetValue = healthyCount;
          break;
        case 1:
          centerLabel = lp.translateStatus("Coccidiosis");
          centerTargetValue = coccidiosisCount;
          break;
        case 2:
          centerLabel = lp.translateStatus("Salmonella");
          centerTargetValue = salmonellaCount;
          break;
        case 3:
          centerLabel = lp.translateStatus("Newcastle Disease");
          centerTargetValue = ncdCount;
          break;
      }
    }

    return SizedBox(
      height: isSmallScreen ? 200 : 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutQuart,
            PieChartData(
              startDegreeOffset: -90,
              sectionsSpace: 4,
              borderData: FlBorderData(show: false),
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {
                  setState(() {
                    if (!event.isInterestedForInteractions ||
                        pieTouchResponse == null ||
                        pieTouchResponse.touchedSection == null) {
                      touchedIndex = -1;
                      return;
                    }
                    touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
                  });
                },
              ),
              sections: [
                _section(
                  healthyCount.toDouble(),
                  const Color(0xff2E7D5A),
                  touchedIndex == 0,
                  isSmallScreen,
                ),
                _section(
                  coccidiosisCount.toDouble(),
                  const Color(0xffF59E0B),
                  touchedIndex == 1,
                  isSmallScreen,
                ),
                _section(
                  salmonellaCount.toDouble(),
                  const Color(0xffEF4444),
                  touchedIndex == 2,
                  isSmallScreen,
                ),
                _section(
                  ncdCount.toDouble(),
                  const Color(0xff7C3AED),
                  touchedIndex == 3,
                  isSmallScreen,
                ),
              ],
            ),
          ),

          // ===== CENTER CONTENT =====
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                key: ValueKey(touchedIndex),
                tween: Tween<double>(begin: 0, end: centerTargetValue.toDouble()),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutQuart,
                builder: (context, val, child) {
                  return Text(
                    val.toInt().toString(),
                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 24 : 34,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : const Color(0xff111827),
                    ),
                  );
                },
              ),
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  centerLabel,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: isSmallScreen ? 11 : 13,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white54 : Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  PieChartSectionData _section(
    double value,
    Color color,
    bool isTouched,
    bool isSmall,
  ) {
    final double radius = isTouched ? (isSmall ? 24.0 : 34.0) : (isSmall ? 18.0 : 24.0);
    return PieChartSectionData(
      value: value,
      color: color,
      radius: radius,
      showTitle: false,
      borderSide: BorderSide(
        color: Colors.white,
        width: isTouched ? 3 : 2,
      ),
    );
  }
}
