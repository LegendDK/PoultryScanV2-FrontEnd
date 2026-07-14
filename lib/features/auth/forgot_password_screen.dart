import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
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
    if (emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Masukkan email")));

      return;
    }

    setState(() {
      loading = true;
    });

    final auth = context.read<AuthProvider>();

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
      ).showSnackBar(const SnackBar(content: Text("Email tidak ditemukan")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      body: SingleChildScrollView(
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

                  ForgotFooter().animate(delay: 400.ms).fade(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
