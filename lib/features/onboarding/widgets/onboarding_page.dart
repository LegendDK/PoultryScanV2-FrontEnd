import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../onboarding_data.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 5,

          child: Container(
            width: double.infinity,

            decoration: const BoxDecoration(
              color: Color(0xffF2FBF5),

              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Container(
                  width: 190,
                  height: 190,

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(36),

                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,

                        color: Colors.black.withOpacity(.08),

                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: Icon(
                    data.icon,

                    size: 80,

                    color: const Color(0xff2E7D5A),
                  ),
                ),

                const SizedBox(height: 35),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    _circle(Icons.eco_outlined),

                    const SizedBox(width: 16),

                    _circle(Icons.shield_outlined),

                    const SizedBox(width: 16),

                    _circle(Icons.favorite_border),
                  ],
                ),
              ],
            ),
          ),
        ),

        Expanded(
          flex: 4,

          child: Padding(
            padding: const EdgeInsets.all(28),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  data.title,

                  style: GoogleFonts.poppins(
                    fontSize: 34,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  data.description,

                  style: GoogleFonts.poppins(
                    color: Colors.grey[700],

                    fontSize: 17,

                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _circle(IconData icon) {
    return Container(
      width: 56,

      height: 56,

      decoration: const BoxDecoration(
        color: Color(0xffE6F7EC),

        shape: BoxShape.circle,
      ),

      child: Icon(icon, color: Color(0xff2E7D5A)),
    );
  }
}
