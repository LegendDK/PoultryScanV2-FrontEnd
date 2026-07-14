import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterFooter extends StatelessWidget {
  final VoidCallback onLogin;

  const RegisterFooter({
    super.key,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 24,
        bottom: 30,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account? ",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade700,
              fontSize: 15,
            ),
          ),

          GestureDetector(
            onTap: onLogin,
            child: Text(
              "Sign In",
              style: GoogleFonts.poppins(
                color: const Color(0xff2E7D5A),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}