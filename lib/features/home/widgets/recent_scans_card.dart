import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../providers/history_provider.dart';
import '../../../providers/navigation_provider.dart';
import 'recent_scan_item.dart';

class RecentScansCard extends StatelessWidget {
  const RecentScansCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HistoryProvider>(
      builder: (_, provider, __) {
        final history = provider.history.take(3).toList();

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 18),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Recent Scans",
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  TextButton(
                    onPressed: () {
                      context.read<NavigationProvider>().changeTab(1);
                    },
                    child: Text(
                      "See All",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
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
                    "No scan history yet",
                    style: GoogleFonts.poppins(color: Colors.grey),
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
