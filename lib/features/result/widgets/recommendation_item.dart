import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecommendationItem extends StatelessWidget {
  final int number;
  final String text;

  const RecommendationItem({
    super.key,
    required this.number,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: Color(0xffDFF7E7),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "$number",
                style: GoogleFonts.poppins(
                  color: Color(0xff00C853),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: const Color(0xff6B7280),
                height: 1.4,
              ),
            ),
          ),

        ],
      ),
    );
  }
}