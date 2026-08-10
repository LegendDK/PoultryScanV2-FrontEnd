import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../onboarding_data.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return Column(
      children: [
        Expanded(
          flex: isSmallScreen ? 4 : 5,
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
                  width: isSmallScreen ? 140 : 190,
                  height: isSmallScreen ? 140 : 190,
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
                    size: isSmallScreen ? 60 : 80,
                    color: const Color(0xff2E7D5A),
                  ),
                ),
                SizedBox(height: isSmallScreen ? 20 : 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _circle(Icons.eco_outlined, isSmallScreen),
                    const SizedBox(width: 16),
                    _circle(Icons.shield_outlined, isSmallScreen),
                    const SizedBox(width: 16),
                    _circle(Icons.favorite_border, isSmallScreen),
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
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 24 : 34,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    data.description,
                    style: GoogleFonts.poppins(
                      color: Colors.grey[700],
                      fontSize: isSmallScreen ? 15 : 17,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _circle(IconData icon, bool isSmall) {
    return Container(
      width: isSmall ? 46 : 56,
      height: isSmall ? 46 : 56,
      decoration: const BoxDecoration(
        color: Color(0xffE6F7EC),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: const Color(0xff2E7D5A), size: isSmall ? 20 : 24),
    );
  }
}
