import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/validator.dart';
import '../../../../providers/language_provider.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool loading;
  final bool obscureText;
  final VoidCallback onTogglePassword;
  final VoidCallback onLogin;
  final VoidCallback onForgotPassword;

  const LoginForm({
    super.key,
    required this.loading,
    required this.emailController,
    required this.passwordController,
    required this.obscureText,
    required this.onTogglePassword,
    required this.onLogin,
    required this.onForgotPassword,
  });

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();

    return Container(
      margin: const EdgeInsets.only(
        left: 20,
        right: 20,
        top: 45,
      ),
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

          TextFormField(
            controller: emailController,
            validator: Validator.email,
            maxLength: 254,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              counterText: "",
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

          const SizedBox(height: 24),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              lp.translate("KATA SANDI", "PASSWORD"),
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                color: Colors.grey,
                fontSize: 12,
                letterSpacing: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 10),

          TextFormField(
            controller: passwordController,
            validator: Validator.password,
            maxLength: 128,
            obscureText: obscureText,
            decoration: InputDecoration(
              counterText: "",
              hintText: "••••••••",
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: onTogglePassword,
                icon: Icon(
                  obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
              filled: true,
              fillColor: const Color(0xffF5F7F8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onForgotPassword,
              child: Text(
                lp.translate("Lupa Kata Sandi?", "Forgot Password?"),
                style: const TextStyle(
                  color: Color(0xff2E7D5A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            height: 58,
            child: ElevatedButton(
              onPressed: onLogin,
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
                lp.translate("Masuk", "Login"),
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
