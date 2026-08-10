import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadingProgress extends StatelessWidget {

  final double progress;

  const LoadingProgress({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [

        Row(

          children: [

            Text(
              "Memproses gambar",
              style: GoogleFonts.poppins(
                color: Colors.white70,
              ),
            ),

            const Spacer(),

            Text(
              "${(progress * 100).round()}%",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],

        ),

        SizedBox(height: 10),

        ClipRRect(

          borderRadius: BorderRadius.circular(20),

          child: ClipRRect(

            borderRadius: BorderRadius.circular(50),

            child: LinearProgressIndicator(

              value: progress,

              minHeight: 7,

              backgroundColor: Colors.white24,

              valueColor: const AlwaysStoppedAnimation(
                Colors.white,
              ),

            ),

          )

        ),

      ],

    );

  }
}