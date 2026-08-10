import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class SocialLogin extends StatelessWidget {
  final VoidCallback? onGoogle;

  const SocialLogin({
    super.key,
    this.onGoogle,
  });

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return Column(
      children: [
        const SizedBox(height: 28),

        Row(
          children: [
            Expanded(
              child: Divider(
                color: Colors.grey.shade300,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                lp.translate("atau lanjut dengan", "or continue with"),
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: isSmallScreen ? 11 : 13,
                ),
              ),
            ),

            Expanded(
              child: Divider(
                color: Colors.grey.shade300,
              ),
            ),
          ],
        ),

        const SizedBox(height: 22),

        SizedBox(
          width: double.infinity,
          height: 58,
          child: OutlinedButton.icon(
            onPressed: onGoogle,
            icon: const FaIcon(
              FontAwesomeIcons.google,
              color: Colors.red,
              size: 22,
            ),
            label: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                lp.translate("Lanjutkan dengan Google", "Continue with Google"),
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: BorderSide(
                color: Colors.grey.shade300,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
