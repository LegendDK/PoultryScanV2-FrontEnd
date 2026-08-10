import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class HistorySearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const HistorySearchBar({super.key, required this.controller, this.onChanged});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, isSmallScreen ? 12 : 18, 20, 12),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
          borderRadius: BorderRadius.circular(20),
        ),
        child: TextField(
          controller: controller,
          maxLength: 100,
          onChanged: (value) {
            onChanged?.call(value);
          },
          style: GoogleFonts.poppins(
            color: isDark ? Colors.white : Colors.black87,
            fontSize: isSmallScreen ? 13 : 14,
          ),
          decoration: InputDecoration(
            border: InputBorder.none,
            counterText: "",
            hintText: lp.translate("Cari hasil scan...", "Search scans..."),
            hintStyle: GoogleFonts.poppins(
              color: isDark ? Colors.white38 : Colors.grey,
              fontSize: isSmallScreen ? 13 : 14,
            ),
            prefixIcon: Icon(
              Icons.search_rounded, 
              color: isDark ? Colors.white38 : Colors.grey,
              size: isSmallScreen ? 20 : 24,
            ),
            suffixIcon: controller.text.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      controller.clear();
                      onChanged?.call("");
                    },
                    icon: Icon(
                      Icons.close, 
                      color: isDark ? Colors.white38 : Colors.grey,
                      size: isSmallScreen ? 18 : 20,
                    ),
                  ),
            contentPadding: EdgeInsets.symmetric(vertical: isSmallScreen ? 14 : 18),
          ),
        ),
      ),
    );
  }
}
