import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../providers/history_provider.dart';
import '../../../providers/navigation_provider.dart';
import '../../../providers/language_provider.dart';
import 'recent_scan_item.dart';

class RecentScansCard extends StatelessWidget {
  const RecentScansCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final isSmallScreen = MediaQuery.of(context).size.width < 360;
    
    return Consumer<HistoryProvider>(
      builder: (_, provider, __) {
        final history = provider.history.take(3).toList();

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: EdgeInsets.all(isSmallScreen ? 18 : 22),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            boxShadow: isDark ? [] : [
              BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 18),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      lp.translate("Scan Terkini", "Recent Scans"),
                      style: GoogleFonts.poppins(
                        fontSize: isSmallScreen ? 16 : 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      context.read<NavigationProvider>().changeTab(1);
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

              const SizedBox(height: 12),

              if (history.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Text(
                    lp.translate("Belum ada riwayat pemindaian", "No recent scans found"),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(color: isDark ? Colors.white70 : Colors.grey),
                  ),
                )
              else
                ...history.map((e) => RecentScanItem(history: e)),
            ],
          ),
        );
      },
    );
  }
}
