import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final screenHeight = MediaQuery.of(context).size.height;
    final isShortScreen = screenHeight < 700;

    return Container(
      width: double.infinity,
      // Removed fixed height, using padding and constraints
      constraints: BoxConstraints(
        minHeight: isShortScreen ? 180 : 260,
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
      child: Stack(
        children: [
          Positioned(
            right: -60,
            top: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.05),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: isShortScreen ? 50 : 62,
                height: isShortScreen ? 50 : 62,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SvgPicture.asset(
                  "assets/images/Group_1.svg",
                ),
              ),

              SizedBox(height: isShortScreen ? 16 : 24),

              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  lp.translate("Selamat Datang", "Welcome Back"),
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isShortScreen ? 28 : 34,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                lp.translate("Masuk untuk memantau ternak Anda", "Sign in to monitor your livestock"),
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: isShortScreen ? 15 : 17,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }
}
