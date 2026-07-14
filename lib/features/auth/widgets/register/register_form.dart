import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/validator.dart';

class RegisterForm extends StatelessWidget {
  final TextEditingController nameController;
  // final TextEditingController farmController;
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
    // required this.farmController,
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
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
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
          label("FULL NAME"),

          TextFormField(
            controller: nameController,
            validator: Validator.name,
            decoration: inputDecoration(
              hint: "John Doe",
              icon: Icons.person_outline,
            ),
          ),

          // const SizedBox(height: 20),
          //
          // label("CHICKEN FARM NAME"),
          //
          // TextField(
          //   controller: farmController,
          //   decoration: inputDecoration(
          //     hint: "My Poultry Farm",
          //     icon: Icons.agriculture_outlined,
          //   ),
          // ),

          const SizedBox(height: 20),

          label("EMAIL ADDRESS"),

          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            validator: Validator.email,
            decoration: inputDecoration(
              hint: "your@email.com",
              icon: Icons.mail_outline,
            ),
          ),

          const SizedBox(height: 20),

          label("PASSWORD"),

          TextFormField(
            controller: passwordController,
            obscureText: obscureText,
            validator: Validator.password,
            decoration: inputDecoration(
              hint: "Min. 8 characters",
              icon: Icons.lock_outline,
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

          label("CONFIRM PASSWORD"),

          TextFormField(
            controller: confirmPasswordController,
            obscureText: obscureConfirm,
            validator: (value) {
              return Validator.confirmPassword(
                passwordController.text,
                value,
              );
            },
            decoration: inputDecoration(
              hint: "Re-enter password",
              icon: Icons.lock_outline,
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
                      children: const [
                        TextSpan(text: "I agree to the "),
                        TextSpan(
                          text: "Terms of Service",
                          style: TextStyle(
                            color: Color(0xff2E7D5A),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: " and "),
                        TextSpan(
                          text: "Privacy Policy",
                          style: TextStyle(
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
                "Create Account",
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