import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/language_provider.dart';
import 'widgets/otp/otp_card.dart';

class OtpScreen extends StatelessWidget {
  final String email;
  final bool isRegister;

  const OtpScreen({super.key, required this.email, required this.isRegister});

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;

    return Theme(
      data: AppTheme.lightTheme,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isTablet ? 500 : double.infinity),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                      decoration: const BoxDecoration(
                        color: Color(0xff2E7D5A),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(35),
                          bottomRight: Radius.circular(35),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const BackButton(color: Colors.white),
                          const SizedBox(height: 20),
                          Text(
                            lp.translate("Verifikasi Email", "Email Verification"),
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            lp.translate(
                              "Masukkan 6 digit kode yang dikirim ke email Anda",
                              "Enter the 6-digit code sent to your email"
                            ),
                            style: GoogleFonts.poppins(
                              color: Colors.white70, 
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),

                    Transform.translate(
                      offset: const Offset(0, -40),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: OtpCard(email: email, isRegister: isRegister),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
