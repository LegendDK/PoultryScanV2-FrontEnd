import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../providers/navigation_provider.dart';
import '../../../providers/language_provider.dart';

class WeeklyOverview extends StatelessWidget {
  final List<int> data;

  const WeeklyOverview({
    super.key,
    required this.data,
  });

  List<String> getLast7DayLabels(LanguageProvider lp) {
    final names = lp.isEnglish 
        ? ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        : ["Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min"];

    final now = DateTime.now();

    return List.generate(7, (index) {
      final day = now.subtract(Duration(days: 6 - index));
      return names[day.weekday - 1];
    });
  }

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final labels = getLast7DayLabels(lp);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxValue = data.isEmpty ? 0 : data.reduce((a, b) => a > b ? a : b);
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: EdgeInsets.all(isSmallScreen ? 18 : 22),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    lp.translate("Review Mingguan", "Weekly Overview"),
                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 16 : 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              TextButton(
                onPressed: () {
                  context.read<NavigationProvider>().changeTab(2);
                },
                child: Text(
                  lp.translate("Lihat Semua", "See All"),
                  style: GoogleFonts.poppins(
                    fontSize: isSmallScreen ? 12 : 14,
                    color: const Color(0xff2E7D5A),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: isSmallScreen ? 110 : 130,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (index) {
                final value = data[index];

                // Adjusted multipliers to ensure total height (Text + Spacers + Bar) 
                // stays within the parent SizedBox height (110 or 130).
                final barMaxHeight = isSmallScreen ? 65.0 : 85.0;
                final barHeight = maxValue == 0
                    ? 8.0
                    : (value / maxValue) * barMaxHeight + 8.0;

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          value.toString(),
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: isDark ? Colors.white70 : Colors.grey,
                          ),
                        ),
                      ),
                  
                      const SizedBox(height: 4),
                  
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOut,
                        width: isSmallScreen ? 12 : 18,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: const Color(0xff2E7D5A),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                  
                      const SizedBox(height: 2),
                  
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          labels[index],
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: isDark ? Colors.white70 : Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 18),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "${data.fold(0, (a, b) => a + b)} ${lp.translate('scan dalam 7 hari terakhir', 'scans in the last 7 days')}",
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 11 : 13,
                color: isDark ? Colors.white70 : Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
