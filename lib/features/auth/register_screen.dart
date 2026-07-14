import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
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
  // final farmController = TextEditingController();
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
    // farmController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> register() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please agree to Terms of Service."),
        ),
      );
      return;
    }

    // Password minimal
    if (passwordController.text.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password minimal 8 karakter."),
        ),
      );
      return;
    }

    // Confirm Password
    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password dan Confirm Password tidak sama."),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    final success = await context.read<AuthProvider>().register(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    if (!mounted) return;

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
        const SnackBar(
          content: Text("Registrasi gagal."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      body: SingleChildScrollView(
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
    );
  }
}
