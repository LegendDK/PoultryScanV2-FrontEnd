import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/history_provider.dart';
import '../../../providers/language_provider.dart';

class ProfileSummaryStats extends StatelessWidget {
  const ProfileSummaryStats({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    
    return Consumer<HistoryProvider>(
      builder: (context, provider, _) {
        final totalScans = provider.totalScan;
        final totalFeces = provider.totalDetectedFeces;
        final healthyCount = provider.totalHealthyFeces;
        final healthyRate = totalFeces == 0 ? 0 : (healthyCount / totalFeces * 100).toInt();
        
        // Menghitung Hari Aktif berdasarkan akun mulai dibuat
        int daysActive = 0;
        if (auth.user?.createdAt != null) {
          final creationDate = auth.user!.createdAt!;
          // difference in days + 1 (so day 0 counts as day 1)
          daysActive = DateTime.now().difference(creationDate).inDays + 1;
          if (daysActive < 1) daysActive = 1; // Fallback if somehow negative
        } else if (provider.history.isNotEmpty) {
          // Fallback to first scan if createdAt is not available
          final firstScanDate = provider.history.last.createdAt;
          daysActive = DateTime.now().difference(firstScanDate).inDays + 1;
        } else {
          daysActive = 1; // Day 1 for new account
        }

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xff14221D) : Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: isDark ? [] : [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(child: _buildStatItem(context, Icons.center_focus_weak_rounded, "$totalScans", lp.translate("Total Scan", "Total Scan"))),
              _buildVerticalDivider(isDark),
              Expanded(child: _buildStatItem(context, Icons.favorite_border_rounded, "$healthyRate%", lp.translate("Rasio Sehat", "Healthy Rate"))),
              _buildVerticalDivider(isDark),
              Expanded(child: _buildStatItem(context, Icons.calendar_today_outlined, "$daysActive", lp.translate("Hari Aktif", "Active Days"))),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVerticalDivider(bool isDark) {
    return Container(
      height: 40,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: isDark ? Colors.white10 : Colors.grey.shade100,
    );
  }

  Widget _buildStatItem(BuildContext context, IconData icon, String value, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
          decoration: BoxDecoration(
            color: const Color(0xff43936C).withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: const Color(0xff43936C), size: isSmallScreen ? 18 : 22),
        ),
        const SizedBox(height: 12),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 16 : 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xff1F2937),
            ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 9 : 11,
              color: isDark ? Colors.white38 : Colors.grey[500],
            ),
          ),
        ),
      ],
    );
  }
}
