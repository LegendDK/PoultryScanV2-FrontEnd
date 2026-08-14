import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/app_notification.dart';
import '../../providers/auth_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/language_provider.dart';
import '../../services/google_auth_service.dart';
import '../../services/notification_service.dart';
import '../main_navigation.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

import 'widgets/login/login_header.dart';
import 'widgets/login/login_form.dart';
import 'widgets/login/social_login.dart';
import 'widgets/login/login_footer.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscure = true;
  bool loading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (loading) return;

    setState(() {
      loading = true;
    });

    final auth = context.read<AuthProvider>();
    final lp = context.read<LanguageProvider>();

    try {
      final success = await auth.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      setState(() {
        loading = false;
      });

      if (success) {
        await NotificationService.loginSuccess();
        if (mounted) {
          context.read<NotificationProvider>().addNotification(
                AppNotification(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: lp.translate("Selamat Datang! 👋", "Welcome! 👋"),
                  description: lp.translate(
                    "Berhasil masuk ke akun PoultryScan. Pantau terus kesehatan unggas Anda.",
                    "Successfully logged into PoultryScan. Keep monitoring your poultry health."
                  ),
                  createdAt: DateTime.now(),
                  type: NotificationType.update,
                ),
              );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const MainNavigation()),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(lp.translate("Email atau Password salah", "Invalid Email or Password"))),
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

  Future<void> loginWithGoogle() async {
    if (loading) return;

    setState(() {
      loading = true;
    });

    final lp = context.read<LanguageProvider>();
    final auth = context.read<AuthProvider>();
    final googleAuthService = GoogleAuthService();

    try {
      final credential =
      await googleAuthService.signInWithGoogle();

      if (credential == null) {
        if (mounted) {
          setState(() {
            loading = false;
          });
        }
        return;
      }

      final firebaseUser = credential.user;

      if (firebaseUser == null) {
        throw Exception("Firebase user tidak ditemukan");
      }

      final idToken = await firebaseUser.getIdToken();

      if (idToken == null) {
        throw Exception("Firebase ID token tidak ditemukan");
      }

      final success = await auth.googleLogin(
        idToken: idToken,
      );

      if (!mounted) return;

      setState(() {
        loading = false;
      });

      if (success) {
        await NotificationService.loginSuccess();

        if (!mounted) return;

        context.read<NotificationProvider>().addNotification(
          AppNotification(
            id: DateTime.now()
                .millisecondsSinceEpoch
                .toString(),
            title: lp.translate(
              "Selamat Datang! 👋",
              "Welcome! 👋",
            ),
            description: lp.translate(
              "Berhasil masuk dengan Google ke PoultryScan.",
              "Successfully signed in to PoultryScan with Google.",
            ),
            createdAt: DateTime.now(),
            type: NotificationType.update,
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const MainNavigation(),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              lp.translate(
                "Login dengan Google gagal",
                "Google login failed",
              ),
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("Google Login Error: $e");

      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            lp.translate(
              "Gagal masuk dengan Google",
              "Failed to sign in with Google",
            ),
          ),
        ),
      );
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
                  const LoginHeader().animate().fade().slideY(begin: -.2),

                  Transform.translate(
                    offset: const Offset(0, -75),
                    child: Column(
                      children: [
                        Form(
                          key: _formKey,
                          child: LoginForm(
                            emailController: emailController,
                            loading: loading,
                            passwordController: passwordController,
                            obscureText: obscure,
                            onTogglePassword: () {
                              setState(() {
                                obscure = !obscure;
                              });
                            },
                            onForgotPassword: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ForgotPasswordScreen(),
                                ),
                              );
                            },
                            onLogin: login,
                          ),
                        ).animate(delay: 200.ms).fade().slideY(begin: .3),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: SocialLogin(
                            onGoogle: loginWithGoogle,
                          ),
                        ).animate(delay: 400.ms).fade(),

                        AuthFooter(
                          onRegister: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RegisterScreen(),
                              ),
                            );
                          },
                        ).animate(delay: 600.ms).fade(),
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
