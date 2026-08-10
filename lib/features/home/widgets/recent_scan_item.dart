import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../models/history_model.dart';
import '../../../providers/language_provider.dart';
import '../../history/history_detail_screen.dart';

class RecentScanItem extends StatelessWidget {
  final HistoryModel history;

  const RecentScanItem({
    super.key,
    required this.history,
  });

  bool get isHealthy => history.assessment.status.toLowerCase() == "healthy";

  Color get color =>
      isHealthy ? const Color(0xff22C55E) : const Color(0xffEF4444);

  IconData get icon =>
      isHealthy ? Icons.check_circle : Icons.warning_amber_rounded;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => HistoryDetailScreen(history: history),
          ),
        );
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: EdgeInsets.all(isSmallScreen ? 12 : 14),
        decoration: BoxDecoration(
          color: isDark ? Colors.black.withOpacity(0.2) : const Color(0xffF8F9FA),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: isDark ? Colors.white10 : Colors.transparent),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: isSmallScreen ? 18 : 24,
              backgroundColor: color.withOpacity(.12),
              child: Icon(
                icon,
                color: color,
                size: isSmallScreen ? 18 : 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      lp.translateStatus(history.summary.dominant),
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        fontSize: isSmallScreen ? 14 : 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "${history.scan.totalDetected} ${lp.translate('Objek', 'Objects')} · ${history.getFormattedDate(lp)}",
                      style: GoogleFonts.poppins(
                        color: Colors.grey,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  lp.translateStatus(history.assessment.status),
                  style: GoogleFonts.poppins(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 9,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
