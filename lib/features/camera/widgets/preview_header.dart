import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PreviewHeader extends StatelessWidget {
  const PreviewHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark ? Colors.white : const Color(0xff1F2937);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back, color: color),
          ),
          Text(
            "Preview",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          IconButton(
            onPressed: () {
              // Reset/Retake logic can go here or just pop
              Navigator.pop(context);
            },
            icon: Icon(Icons.refresh_rounded, color: color),
          ),
        ],
      ),
    );
  }
}
