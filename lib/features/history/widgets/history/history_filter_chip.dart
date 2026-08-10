import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class HistoryFilterChip extends StatelessWidget {
  final List<String> filters;
  final String selected;
  final ValueChanged<String> onSelected;

  const HistoryFilterChip({
    super.key,
    required this.filters,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();

    return SizedBox(
      height: 42,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final filter = filters[index];
          final active = filter == selected;

          IconData? icon;
          final lowFilter = filter.toLowerCase();
          if (lowFilter == "healthy" || lowFilter == "sehat") {
            icon = Icons.check_rounded;
          } else if (lowFilter != "semua" && lowFilter != "all") {
            icon = Icons.warning_amber_rounded;
          }

          return GestureDetector(
            onTap: () => onSelected(filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              decoration: BoxDecoration(
                color: active
                    ? const Color(0xff2E7D5A)
                    : (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03)),
                borderRadius: BorderRadius.circular(30),
                border: !active && !isDark 
                    ? Border.all(color: Colors.grey.shade200) 
                    : null,
              ),
              alignment: Alignment.center,
              child: Row(
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon, 
                      size: 16, 
                      color: active ? Colors.white : (isDark ? Colors.white38 : Colors.grey)
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    lp.translate(filter, filter), // Handle if it's already translated or needs key lookup
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: active
                          ? Colors.white
                          : (isDark ? Colors.white70 : Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: filters.length,
      ),
    );
  }
}
