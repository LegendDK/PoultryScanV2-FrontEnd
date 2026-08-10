import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/validator.dart';
import '../../../../providers/language_provider.dart';

class RegisterForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  final bool obscureText;
  final bool agreeTerms;
  final bool loading;
  final bool obscureConfirm;

  final VoidCallback onToggleConfirmPassword;
  final VoidCallback onTogglePassword;
  final ValueChanged<bool?> onTermsChanged;
  final VoidCallback onRegister;

  const RegisterForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.obscureText,
    required this.agreeTerms,
    required this.loading,
    required this.onTogglePassword,
    required this.onTermsChanged,
    required this.onRegister,
    required this.confirmPasswordController,
    required this.obscureConfirm,
    required this.onToggleConfirmPassword,
  });

  InputDecoration inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
    String? counterText,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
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
          label(lp.translate("NAMA LENGKAP", "FULL NAME")),

          TextFormField(
            controller: nameController,
            validator: Validator.name,
            maxLength: 100,
            decoration: inputDecoration(
              hint: "John Doe",
              icon: Icons.person_outline,
            ),
          ),

          const SizedBox(height: 20),

          label(lp.translate("ALAMAT EMAIL", "EMAIL ADDRESS")),

          TextFormField(
            controller: emailController,
            maxLength: 254,
            keyboardType: TextInputType.emailAddress,
            validator: Validator.email,
            decoration: inputDecoration(
              hint: "your@email.com",
              icon: Icons.mail_outline,
              counterText: "",
            ),
          ),

          const SizedBox(height: 20),

          label(lp.translate("KATA SANDI", "PASSWORD")),

          TextFormField(
            controller: passwordController,
            obscureText: obscureText,
            validator: Validator.password,
            maxLength: 128,
            decoration: inputDecoration(
              hint: lp.translate("Min. 8 karakter", "Min. 8 characters"),
              icon: Icons.lock_outline,
              counterText: "",
              suffix: IconButton(
                onPressed: onTogglePassword,
                icon: Icon(
                  obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          label(lp.translate("KONFIRMASI KATA SANDI", "CONFIRM PASSWORD")),

          TextFormField(
            controller: confirmPasswordController,
            obscureText: obscureConfirm,
            maxLength: 128,
            validator: (value) {
              return Validator.confirmPassword(
                passwordController.text,
                value,
              );
            },
            decoration: inputDecoration(
              hint: lp.translate("Masukkan kembali kata sandi", "Re-enter your password"),
              icon: Icons.lock_outline,
              counterText: "",
              suffix: IconButton(
                onPressed: onToggleConfirmPassword,
                icon: Icon(
                  obscureConfirm
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: agreeTerms,
                activeColor: const Color(0xff2E7D5A),
                onChanged: onTermsChanged,
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        color: Colors.black87,
                        fontSize: 13,
                      ),
                      children: [
                        TextSpan(text: lp.translate("Saya setuju dengan ", "I agree with ")),
                        TextSpan(
                          text: lp.translate("Syarat & Ketentuan", "Terms & Conditions"),
                          style: const TextStyle(
                            color: Color(0xff2E7D5A),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: lp.translate(" dan ", " and ")),
                        TextSpan(
                          text: lp.translate("Kebijakan Privasi", "Privacy Policy"),
                          style: const TextStyle(
                            color: Color(0xff2E7D5A),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 58,
            child: ElevatedButton(
              onPressed: loading ? null : onRegister,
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
                  strokeWidth: 3,
                  color: Colors.white,
                ),
              )
                  : Text(
                lp.translate("Buat Akun", "Create Account"),
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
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
