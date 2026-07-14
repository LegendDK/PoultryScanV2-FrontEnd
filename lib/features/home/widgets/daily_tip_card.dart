import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DailyTipCard extends StatelessWidget {
  const DailyTipCard({super.key});

  static const List<String> tips = [

    "Ensure proper ventilation to reduce heat stress inside the poultry house.",

    "Always provide clean drinking water for your chickens.",

    "Clean feces every day to reduce bacteria and parasites.",

    "Observe chicken behavior daily to detect disease early.",

    "Disinfect cages regularly to prevent virus transmission.",

    "Separate sick chickens immediately to prevent outbreaks.",

    "Maintain ideal humidity between 50%–70% inside the coop.",

    "Provide balanced nutrition to improve immunity.",

    "Vaccinate chickens according to the recommended schedule.",

    "Keep feed storage dry and protected from rodents.",
  ];

  @override
  Widget build(BuildContext context) {

    final today = DateTime.now();

    final random =
    Random(today.year + today.month + today.day);

    final tip = tips[random.nextInt(tips.length)];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(28),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Row(

            children: [

              Container(
                width: 46,
                height: 46,

                decoration: BoxDecoration(
                  color: const Color(0xffE9F8EF),
                  borderRadius: BorderRadius.circular(23),
                ),

                child: const Icon(
                  Icons.lightbulb_outline,
                  color: Color(0xff2E7D5A),
                ),
              ),

              const SizedBox(width: 14),

              Text(
                "DAILY TIP",

                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff2E7D5A),
                  letterSpacing: 1,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          Text(
            tip,

            style: GoogleFonts.poppins(
              fontSize: 16,
              height: 1.6,
              color: const Color(0xff4B5563),
            ),
          ),
        ],
      ),
    );
  }
}