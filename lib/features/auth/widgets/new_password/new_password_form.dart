import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class NewPasswordForm extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmController;

  final bool obscurePassword;
  final bool obscureConfirm;

  final bool loading;

  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirm;

  final VoidCallback onSave;

  const NewPasswordForm({
    super.key,
    required this.passwordController,
    required this.confirmController,
    required this.obscurePassword,
    required this.obscureConfirm,
    required this.loading,
    required this.onTogglePassword,
    required this.onToggleConfirm,
    required this.onSave,
  });

  InputDecoration decoration({
    required String hint,
    required Widget suffix,
    String? counterText,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: const Icon(Icons.lock_outline),
      suffixIcon: suffix,
      counterText: counterText,
      filled: true,

      fillColor: const Color(0xffF5F7F8),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget label(String text) {
    return Align(
      alignment: Alignment.centerLeft,

      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),

        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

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

          label(lp.translate("KATA SANDI BARU", "NEW PASSWORD")),

          TextField(
            controller: passwordController,
            obscureText: obscurePassword,
            maxLength: 128,
            decoration: decoration(
              counterText: "",
              hint: lp.translate("Minimal 8 karakter", "Minimum 8 characters"),
              suffix: IconButton(
                onPressed: onTogglePassword,

                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          label(lp.translate("KONFIRMASI KATA SANDI", "CONFIRM PASSWORD")),

          TextField(
            controller: confirmController,
            obscureText: obscureConfirm,
            maxLength: 128,
            decoration: decoration(
              counterText: "",
              hint: lp.translate("Masukkan kembali kata sandi", "Re-enter password"),
              suffix: IconButton(
                onPressed: onToggleConfirm,

                icon: Icon(
                  obscureConfirm
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 58,

            child: ElevatedButton(
              onPressed: loading ? null : onSave,

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2E7D5A),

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
                lp.translate("Simpan Kata Sandi", "Save Password"),
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
