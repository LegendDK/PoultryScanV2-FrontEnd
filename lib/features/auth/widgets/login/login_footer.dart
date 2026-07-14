import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthFooter extends StatelessWidget {

  final VoidCallback onRegister;

  const AuthFooter({
    super.key,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 24),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Text(
            "Don't have an account? ",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade700,
              fontSize: 15,
            ),
          ),

          GestureDetector(
            onTap: onRegister,

            child: Text(
              "Sign Up",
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