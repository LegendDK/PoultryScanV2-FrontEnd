import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../models/prediction.dart';

class ConfidenceCard extends StatelessWidget {

  final PredictionModel result;

  const ConfidenceCard({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.fromLTRB(24, 18, 24, 0),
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
        children: [

          Row(
            children: [

              Expanded(
                child: Text(
                  "Tingkat Kepercayaan AI",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff2E3440),
                  ),
                ),
              ),

              Text(
                result.confidenceText,
                style: GoogleFonts.poppins(
                  color: result.colorValue,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),

            ],
          ),

          const SizedBox(height: 18),

          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: LinearProgressIndicator(
              value: result.confidence / 100,
              minHeight: 10,
              backgroundColor: const Color(0xffECEFF3),
              color: result.colorValue,
            ),
          ),

          const SizedBox(height: 14),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Akurasi tinggi — hasil dapat diandalkan",
              style: GoogleFonts.poppins(
                color: const Color(0xff9CA3AF),
                fontSize: 13,
              ),
            ),
          ),

        ],
      ),
    );
  }
}