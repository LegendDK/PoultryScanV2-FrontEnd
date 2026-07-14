// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../providers/auth_provider.dart';
// import '../../providers/navigation_provider.dart';
// import '../../services/notification_service.dart';
// import '../main_navigation.dart';
//
// import 'register_screen.dart';
// import 'widgets/auth_button.dart';
// import 'widgets/register_header.dart';
// import 'widgets/register_form.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   final emailController = TextEditingController();
//
//   final passwordController = TextEditingController();
//
//   bool obscure = true;
//
//   @override
//   void dispose() {
//     emailController.dispose();
//     passwordController.dispose();
//
//     super.dispose();
//   }
//
//   Future<void> login() async {
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }
//
//     final auth = context.read<AuthProvider>();
//
//     final success = await auth.login(
//       email: emailController.text.trim(),
//       password: passwordController.text,
//     );
//
//     if (!mounted) return;
//
//     if (success) {
//
//       context.read<NavigationProvider>().reset();
//       await NotificationService.loginSuccess();
//
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const MainNavigation(),
//         ),
//       );
//
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Email atau Password salah"),
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF2F4F3),
//
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(24),
//
//             child: Form(
//               key: _formKey,
//
//               child: Consumer<AuthProvider>(
//                 builder: (context, auth, child) {
//                   return Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//
//                     children: [
//                       const AuthHeader(
//                         title: "Welcome Back",
//
//                         subtitle: "Sign in to continue",
//                       ),
//
//                       const SizedBox(height: 40),
//
//                       AuthTextField(
//                         controller: emailController,
//
//                         hint: "Email Address",
//
//                         icon: Icons.email_outlined,
//
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return "Email wajib diisi";
//                           }
//
//                           return null;
//                         },
//                       ),
//
//                       const SizedBox(height: 20),
//
//                       AuthTextField(
//                         controller: passwordController,
//
//                         hint: "Password",
//
//                         icon: Icons.lock_outline,
//
//                         obscure: obscure,
//
//                         suffixIcon: IconButton(
//                           onPressed: () {
//                             setState(() {
//                               obscure = !obscure;
//                             });
//                           },
//
//                           icon: Icon(
//                             obscure ? Icons.visibility_off : Icons.visibility,
//                           ),
//                         ),
//
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return "Password wajib diisi";
//                           }
//
//                           return null;
//                         },
//                       ),
//
//                       const SizedBox(height: 10),
//
//                       Align(
//                         alignment: Alignment.centerRight,
//
//                         child: TextButton(
//                           onPressed: () {},
//
//                           child: const Text("Forgot Password?"),
//                         ),
//                       ),
//
//                       const SizedBox(height: 10),
//
//                       AuthButton(
//                         onPressed: login,
//
//                         loading: auth.isLoading,
//
//                         text: "Sign In",
//                       ),
//
//                       const SizedBox(height: 24),
//
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//
//                         children: [
//                           const Text("Don't have an account?"),
//
//                           TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (_) => const RegisterScreen(),
//                                 ),
//                               );
//                             },
//
//                             child: const Text("Create Account"),
//                           ),
//                         ],
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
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

    final success = await auth.login(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainNavigation()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email atau Password salah")),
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
                      onGoogle: () {
                        // nanti kita buat Google Login
                      },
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
    );
  }
}
