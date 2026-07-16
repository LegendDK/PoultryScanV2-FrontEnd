import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../models/history_model.dart';
import 'history_card.dart';

class HistorySection extends StatelessWidget {
  final String title;

  final List<HistoryModel> histories;

  const HistorySection({
    super.key,
    required this.title,
    required this.histories,
  });

  @override
  Widget build(BuildContext context) {

    if (histories.isEmpty) {
      return const SizedBox();
    }

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Padding(
          padding: const EdgeInsets.fromLTRB(
              20, 24, 20, 12),
          child: Text(
            title.toUpperCase(),
            style: GoogleFonts.poppins(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),

        ...histories.map(
              (e) => HistoryCard(history: e),
        ),
      ],
    );
  }
}