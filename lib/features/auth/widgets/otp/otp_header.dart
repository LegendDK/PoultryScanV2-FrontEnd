import 'package:flutter/material.dart';

import '../../../../services/pending_auth_service.dart';

class OtpHeader extends StatelessWidget {
  final String email;

  const OtpHeader({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(24, 70, 24, 120),

      decoration: const BoxDecoration(
        color: Color(0xff2E7D5A),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          InkWell(
            borderRadius: BorderRadius.circular(30),

            onTap: () async {
              await PendingAuthService.clear();

              if (!context.mounted) return;

              Navigator.pop(context);
            },

            child: Container(
              width: 42,

              height: 42,

              decoration: BoxDecoration(
                color: Colors.white24,

                borderRadius: BorderRadius.circular(30),
              ),

              child: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            "Verify OTP",

            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Enter the 6-digit verification code",

            style: TextStyle(color: Colors.white70, fontSize: 17),
          ),

          const SizedBox(height: 8),

          Text(
            email,

            style: const TextStyle(
              color: Colors.white,

              fontWeight: FontWeight.bold,

              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }
}
