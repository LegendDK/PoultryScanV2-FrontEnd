import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final screenHeight = MediaQuery.of(context).size.height;
    final isShortScreen = screenHeight < 700;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: isShortScreen ? 140 : 220,
      ),
      padding: EdgeInsets.only(
        left: 28,
        right: 28,
        top: 50,
        bottom: isShortScreen ? 20 : 0,
      ),
      decoration: const BoxDecoration(
        color: Color(0xff2E7D5A),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(42),
          bottomRight: Radius.circular(42),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              lp.translate("Buat Akun", "Create Account"),
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: isShortScreen ? 28 : 34,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            lp.translate("Bergabunglah untuk pantau ternak Anda", "Join us to monitor your livestock"),
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: isShortScreen ? 14 : 17,
            ),
          ),
        ],
      ),
    );
  }
}
