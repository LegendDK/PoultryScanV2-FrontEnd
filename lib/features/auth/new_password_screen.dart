import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../services/pending_auth_service.dart';
import 'login_screen.dart';
import 'widgets/new_password/new_password_footer.dart';
import 'widgets/new_password/new_password_form.dart';
import 'widgets/new_password/new_password_header.dart';

class NewPasswordScreen extends StatefulWidget {
  final String email;
  final String otp;

  const NewPasswordScreen({super.key, required this.email, required this.otp});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool obscure1 = true;
  bool obscure2 = true;

  bool loading = false;

  Future<void> savePassword() async {
    if (passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password tidak boleh kosong")),
      );

      return;
    }

    if (passwordController.text != confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Konfirmasi password tidak sama")),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    final auth = context.read<AuthProvider>();

    final success = await auth.resetPassword(
      email: widget.email,

      otp: widget.otp,

      password: passwordController.text,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    if (success) {
      await PendingAuthService.clear();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password berhasil diperbarui")),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Reset password gagal")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const NewPasswordHeader().animate().fade().slideY(begin: -.2),

            Transform.translate(
              offset: const Offset(0, -35),

              child: Column(
                children: [
                  NewPasswordForm(
                    passwordController: passwordController,
                    confirmController: confirmController,

                    obscurePassword: obscure1,
                    obscureConfirm: obscure2,

                    loading: loading,

                    onTogglePassword: () {
                      setState(() {
                        obscure1 = !obscure1;
                      });
                    },

                    onToggleConfirm: () {
                      setState(() {
                        obscure2 = !obscure2;
                      });
                    },

                    onSave: savePassword,
                  ).animate(delay: 200.ms).fade().slideY(begin: .3),

                  const NewPasswordFooter().animate(delay: 400.ms).fade(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
