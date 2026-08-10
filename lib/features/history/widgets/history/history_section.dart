import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../models/history_model.dart';
import '../../../../providers/history_provider.dart';
import '../../../../providers/language_provider.dart';
import '../../../../shared/app_bottom_sheet.dart';
import 'history_card.dart';

class HistorySection extends StatelessWidget {
  final String title;
  final List<HistoryModel> histories;

  const HistorySection({
    super.key,
    required this.title,
    required this.histories,
  });

  @override
  Widget build(BuildContext context) {
    if (histories.isEmpty) {
      return const SizedBox();
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();

    // Dynamic translation for date-based headers
    String translatedTitle = title;
    final lowTitle = title.toLowerCase();
    if (lowTitle == "today") {
      translatedTitle = lp.translate("Hari Ini", "Today");
    } else if (lowTitle == "yesterday") {
      translatedTitle = lp.translate("Kemarin", "Yesterday");
    } else if (lowTitle == "older") {
      translatedTitle = lp.translate("Lebih Lama", "Older");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Text(
            translatedTitle.toUpperCase(),
            style: GoogleFonts.poppins(
              color: isDark ? Colors.white38 : Colors.grey,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
              fontSize: 12,
            ),
          ),
        ),

        ...histories.asMap().entries.map((entry) {
          final index = entry.key;
          final history = entry.value;
          return Slidable(
            key: ValueKey(history.id),
            endActionPane: ActionPane(
              motion: const DrawerMotion(),
              extentRatio: .25,
              children: [
                CustomSlidableAction(
                  onPressed: (slidableContext) async {
                    final scaffoldMessenger = ScaffoldMessenger.of(context);
                    final historyProvider = context.read<HistoryProvider>();

                    await showAppBottomSheet(
                      context,
                      title: lp.translate("Hapus Riwayat", "Delete History"),
                      description: lp.translate(
                        "Hapus riwayat scan ini? Tindakan ini tidak dapat dibatalkan.",
                        "Delete this scan history? This action cannot be undone."
                      ),
                      icon: Icons.delete_outline_rounded,
                      iconColor: Colors.red,
                      confirmText: lp.translate("Hapus", "Delete"),
                      cancelText: lp.translate("Batal", "Cancel"),
                      confirmColor: Colors.red,
                      onConfirm: () async {
                        try {
                          await historyProvider.deleteHistory(history.id);
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text(lp.translate("Riwayat berhasil dihapus", "History deleted successfully")), 
                              backgroundColor: const Color(0xff2E7D5A)
                            ),
                          );
                        } catch (e) {
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text("${lp.translate('Terjadi kesalahan', 'An error occurred')}: ${e.toString()}"), 
                              backgroundColor: Colors.red
                            ),
                          );
                        }
                      },
                    );
                  },
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(8, 0, 20, 0),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.delete),
                          const SizedBox(height: 4),
                          Text(
                            lp.translate("Hapus", "Delete"),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            child: HistoryCard(history: history),
          ).animate(delay: (index * 80).ms)
            .fade(duration: 400.ms)
            .slideX(begin: 0.2, curve: Curves.easeOutQuad)
            .scale(begin: const Offset(0.9, 0.9), curve: Curves.easeOutBack);
        }),
      ],
    );
  }
}
