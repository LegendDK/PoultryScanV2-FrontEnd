import 'package:flutter/material.dart';

import 'widgets/Otp/otp_card.dart';

class OtpScreen extends StatelessWidget {
  final String email;

  final bool isRegister;

  const OtpScreen({super.key, required this.email, required this.isRegister});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,

              height: 210,

              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),

              decoration: const BoxDecoration(
                color: Color(0xff2E7D5A),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),

                  bottomRight: Radius.circular(35),
                ),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  BackButton(color: Colors.white),

                  SizedBox(height: 20),

                  Text(
                    "Verify Email",

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 34,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Enter the 6-digit code sent to your email",

                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -40),

                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),

                  child: OtpCard(email: email, isRegister: isRegister),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
