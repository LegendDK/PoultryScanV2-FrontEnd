import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'recommendation_item.dart';

import '../../../models/prediction.dart';

class RecommendationCard extends StatelessWidget {

  final PredictionModel result;

  const RecommendationCard({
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              const Icon(
                Icons.shield_outlined,
                color: Color(0xff00C853),
                size: 22,
              ),

              const SizedBox(width: 8),

              Text(
                "Rekomendasi Tindakan",
                style: GoogleFonts.poppins(
                  fontSize: 21,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff2E3440),
                ),
              ),

            ],
          ),

          const SizedBox(height: 18),

          Column(
            children: List.generate(
              result.recommendation.length,
                  (index) {
                return RecommendationItem(
                  number: index + 1,
                  text: result.recommendation[index],
                );
              },
            ),
          )

        ],
      ),
    );
  }
}