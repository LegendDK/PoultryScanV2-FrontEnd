import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../../services/pending_auth_service.dart';
import 'otp_screen.dart';
import 'widgets/forgot_password/forgot_footer.dart';
import 'widgets/forgot_password/forgot_form.dart';
import 'widgets/forgot_password/forgot_header.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();

  bool loading = false;

  Future<void> sendOtp() async {
    final lp = context.read<LanguageProvider>();
    if (emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(lp.translate("Masukkan email", "Enter your email"))));

      return;
    }

    setState(() {
      loading = true;
    });

    final auth = context.read<AuthProvider>();

    try {
      final success = await auth.forgotPassword(
        email: emailController.text.trim(),
      );

      if (!mounted) return;

      setState(() {
        loading = false;
      });

      if (success) {
        await PendingAuthService.save(
          email: emailController.text.trim(),
          purpose: "RESET_PASSWORD",
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                OtpScreen(email: emailController.text.trim(), isRegister: false),
          ),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(lp.translate("Email tidak ditemukan", "Email not found"))));
      }
    } catch (e) {
      if (mounted) {
        setState(() => loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(lp.translate("Terjadi kesalahan koneksi", "A connection error occurred"))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;

    return Theme(
      data: AppTheme.lightTheme,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isTablet ? 500 : double.infinity),
              child: Column(
                children: [
                  const ForgotHeader().animate().fade().slideY(begin: -.2),

                  Transform.translate(
                    offset: const Offset(0, -35),
                    child: Column(
                      children: [
                        ForgotForm(
                          emailController: emailController,
                          loading: loading,
                          onContinue: sendOtp,
                        ).animate(delay: 200.ms).fade().slideY(begin: .3),

                        const ForgotFooter().animate(delay: 400.ms).fade(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
