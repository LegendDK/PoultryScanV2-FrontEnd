import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PeriodSelector extends StatelessWidget {
  final String selected;
  final Function(String) onChanged;

  const PeriodSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const items = ["Minggu", "Bulan", "Tahun"];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff14221D) : const Color(0xffF2F3F7),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: items.map((item) {
          final active = selected.toLowerCase() == item.toLowerCase();

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(item),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: active ? const Color(0xff43936C) : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: const Color(0xff43936C).withOpacity(isDark ? 0.2 : 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  item,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : (isDark ? Colors.white38 : Colors.grey),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
