import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/enums/scan_action.dart';
import '../../../models/prediction.dart';

class ResultHeader extends StatelessWidget {
  final PredictionModel result;

  const ResultHeader({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final isHealthy = result.assessment.status.toLowerCase() == "healthy";
    final headerColor = isHealthy ? const Color(0xff2E7D5A) : const Color(0xffE25C5C);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: headerColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(34),
          bottomRight: Radius.circular(34),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
        child: Row(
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
                  Navigator.pop(context, ResultAction.history);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Text(
              "Hasil Analisis",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
