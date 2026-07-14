import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../models/prediction.dart';

class ExplanationCard extends StatelessWidget {

  final PredictionModel result;

  const ExplanationCard({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              const Icon(
                Icons.science_outlined,
                color: Color(0xff00C853),
                size: 22,
              ),

              const SizedBox(width: 8),

              Text(
                "Penjelasan",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff2E3440),
                ),
              ),

            ],
          ),

          const SizedBox(height: 14),

          Text(
            result.description,
            style: GoogleFonts.poppins(
              fontSize: 16,
              height: 1.7,
              color: const Color(0xff6B7280),
            ),
          ),

        ],
      ),
    );
  }
}