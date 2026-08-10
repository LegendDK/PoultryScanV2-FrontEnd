import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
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
    final lp = context.read<LanguageProvider>();
    if (passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lp.translate("Password tidak boleh kosong", "Password cannot be empty"))),
      );
      return;
    }

    if (passwordController.text != confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lp.translate("Konfirmasi password tidak sama", "Passwords do not match"))),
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
        SnackBar(content: Text(lp.translate("Password berhasil diperbarui", "Password updated successfully"))),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(lp.translate("Reset password gagal", "Reset password failed"))));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.lightTheme,
      child: Scaffold(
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
      ),
    );
  }
}
