import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class ForgotForm extends StatelessWidget {
  final TextEditingController emailController;

  final bool loading;

  final VoidCallback onContinue;

  const ForgotForm({
    super.key,
    required this.emailController,
    required this.loading,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        children: [

          Align(
            alignment: Alignment.centerLeft,

            child: Text(
              lp.translate("ALAMAT EMAIL", "EMAIL ADDRESS"),

              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                color: Colors.grey,
                fontSize: 12,
                letterSpacing: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: emailController,
            maxLength: 254,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              counterText: "", // Hide counter but limit input
              hintText: "your@email.com",
              prefixIcon: const Icon(Icons.mail_outline),

              filled: true,

              fillColor: const Color(0xffF5F7F8),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),

                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,

            height: 58,

            child: ElevatedButton(
              onPressed: loading ? null : onContinue,

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2E7D5A),

                elevation: 6,

                shadowColor: Colors.green.withOpacity(.35),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),

              child: loading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              )
                  : Text(
                lp.translate("Lanjutkan", "Continue"),

                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
