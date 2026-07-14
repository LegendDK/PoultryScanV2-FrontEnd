import 'dart:async';
import 'package:poultryscan/features/home/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../providers/auth_provider.dart';
import '../../services/onboarding_service.dart';
import '../../services/pending_auth_service.dart';
import '../auth/otp_screen.dart';
import '../onboarding/onboarding_screen.dart';
import '../auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    _initialize();
  }

  Future<void> _initialize() async {

    await Future.delayed(const Duration(seconds: 5));

    if (!mounted) return;

    final onboarding = OnboardingService();

    final completed = await onboarding.isCompleted();

    if (!completed) {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) => const OnboardingScreen(),

        ),

      );

      return;

    }

    final auth = context.read<AuthProvider>();

    final logged = await auth.checkLogin();

    if (!mounted) return;

    if (logged) {

      // TODO:
      // Ganti dengan DashboardScreen/HomeScreen milikmu
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );

      return;
    }

    final pending = await PendingAuthService.get();

    if (pending != null) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => OtpScreen(
            email: pending["email"],
            isRegister:
            pending["purpose"] == "REGISTER",
          ),
        ),
      );

      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff2e7d5a),
      body: Stack(
        children: [
          Positioned(
            top: -90,
            right: -70,
            child: Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.05),
              ),
            ),
          ),

          Positioned(
            bottom: -120,
            left: -90,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.05),
              ),
            ),
          ),

          Positioned(
            bottom: -120,
            left: -90,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.05),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const Spacer(),

                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: SvgPicture.asset(
                      "assets/images/Group_1.svg", // ganti sesuai lokasi logo
                    ),
                  ),
                )
                    .animate()
                    .fade(duration: 700.ms)
                    .scale(begin: const Offset(.7, .7)),

                const SizedBox(height: 28),

                Text(
                  "PoultryScan",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                  ),
                )
                    .animate()
                    .fade(delay: 300.ms)
                    .slideY(begin: .3),

                const SizedBox(height: 10),

                Text(
                  "AI Poultry Health Detection",
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ).animate().fade(delay: 500.ms),

                const SizedBox(height: 45),

                const _AnimatedDots(),

                const Spacer(),

                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    "v2.4.1 • Powered by PoultryScan AI",
                    style: GoogleFonts.poppins(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                ).animate().fade(delay: 800.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedDots extends StatefulWidget {
  const _AnimatedDots();

  @override
  State<_AnimatedDots> createState() => _AnimatedDotsState();
}

class _AnimatedDotsState extends State<_AnimatedDots> {
  int active = 0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(
      const Duration(milliseconds: 350),
          (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        setState(() {
          active = (active + 1) % 3;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active == index ? 18 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active == index
                ? Colors.white
                : Colors.white38,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
