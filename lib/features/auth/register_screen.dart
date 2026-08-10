import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../../services/pending_auth_service.dart';
import 'login_screen.dart';

import 'otp_screen.dart';
import 'widgets/register/register_header.dart';
import 'widgets/register/register_form.dart';
import 'widgets/register/register_footer.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscure = true;
  bool agree = false;
  bool loading = false;
  bool obscureConfirm = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final lp = context.read<LanguageProvider>();

    if (!agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(lp.translate("Mohon setujui Syarat & Ketentuan.", "Please agree to the Terms & Conditions.")),
        ),
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(lp.translate("Kata sandi tidak cocok.", "Passwords do not match.")),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    final auth = context.read<AuthProvider>();

    try {
      final success = await auth.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      if (!mounted) return;

      setState(() {
        loading = false;
      });

      if (success) {
        await PendingAuthService.save(
          email: emailController.text.trim(),
          purpose: "REGISTER",
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => OtpScreen(
              email: emailController.text.trim(),
              isRegister: true,
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(lp.translate("Registrasi gagal.", "Registration failed.")),
          ),
        );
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
                  const RegisterHeader().animate().fade().slideY(begin: -.2),

                  Transform.translate(
                    offset: const Offset(0, -35),
                    child: Column(
                      children: [
                        Form(
                          key: _formKey,
                          child: RegisterForm(
                            nameController: nameController,
                            emailController: emailController,
                            passwordController: passwordController,
                            confirmPasswordController: confirmPasswordController,
                            obscureConfirm: obscureConfirm,
                            onToggleConfirmPassword: () {
                              setState(() {
                                obscureConfirm = !obscureConfirm;
                              });
                            },
                            obscureText: obscure,
                            agreeTerms: agree,
                            loading: loading,
                            onTogglePassword: () {
                              setState(() {
                                obscure = !obscure;
                              });
                            },
                            onTermsChanged: (value) {
                              setState(() {
                                agree = value ?? false;
                              });
                            },
                            onRegister: register,
                          ),
                        ).animate(delay: 200.ms).fade().slideY(begin: .3),
                        RegisterFooter(
                          onLogin: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const LoginScreen()),
                            );
                          },
                        ).animate(delay: 400.ms).fade(),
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
