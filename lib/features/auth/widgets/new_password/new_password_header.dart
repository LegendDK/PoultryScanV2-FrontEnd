import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class NewPasswordHeader extends StatelessWidget {
  const NewPasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(
        24,
        70,
        24,
        60,
      ),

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
          Container(
            width: 62,
            height: 62,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: SvgPicture.asset(
              "assets/images/Group_1.svg",
            ),
          ),

          const SizedBox(height: 20),

          Text(
            lp.translate("Buat Kata Sandi\nBaru", "Create New\nPassword"),
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 34,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            lp.translate(
              "Kata sandi baru Anda harus berbeda dari kata sandi sebelumnya.",
              "Your new password must be different from the previous password."
            ),
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
