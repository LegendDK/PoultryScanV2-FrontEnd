import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoryEmpty extends StatelessWidget {

  const HistoryEmpty({super.key});

  @override
  Widget build(BuildContext context) {

    return Center(

      child: Column(

        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          const Icon(
            Icons.history,
            size: 90,
            color: Colors.grey,
          ),

          const SizedBox(height: 18),

          Text(
            "No Scan History",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "Your scan history will appear here.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.grey,
            ),
          ),

        ],
      ),
    );
  }
}