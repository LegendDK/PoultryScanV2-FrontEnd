import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../providers/auth_provider.dart';
import 'package:provider/provider.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Column(
      children: [

        CircleAvatar(
          radius: 45,
          backgroundColor: Colors.green.shade100,
          child: const Icon(
            Icons.person,
            size: 50,
            color: Colors.green,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          auth.user?.name ?? "-",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          auth.user?.email ?? "-",
          style: GoogleFonts.poppins(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}