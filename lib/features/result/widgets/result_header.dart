import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../models/prediction.dart';

import 'diagnosis_card.dart';

class ResultHeader extends StatelessWidget {

  final PredictionModel result;

  const ResultHeader({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: result.colorValue,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(34),
          bottomRight: Radius.circular(34),
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          24,
          24,
          24,
          28,
        ),
        child: Column(
          children: [

            Row(
              children: [

                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.18),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Text(
                  "Hasil Analisis",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 28),

            DiagnosisCard(result: result),

          ],
        ),
      ),
    );
  }
}