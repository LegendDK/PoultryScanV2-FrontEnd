import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/history_provider.dart';
import '../../providers/prediction_provider.dart';
import '../result/result_screen.dart';

import 'widgets/loading_logo.dart';
import 'widgets/loading_progress.dart';
import 'widgets/loading_steps.dart';

class LoadingScreen extends StatefulWidget {
  final String imagePath;

  const LoadingScreen({
    super.key,
    required this.imagePath,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> rotationAnimation;
  late Animation<double> scaleAnimation;

  double progress = 0;

  int currentStep = 0;

  bool aiFinished = false;

  bool hasError = false;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );

    rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(controller);

    scaleAnimation = Tween<double>(
      begin: .95,
      end: 1.05,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    controller.repeat();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _predict();
    });

    startProgress();
  }

  Future<void> _predict() async {
    final predictionProvider = context.read<PredictionProvider>();

    await predictionProvider.predict(widget.imagePath);

    if (!mounted) return;

    if (predictionProvider.error != null) {
      hasError = true;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(predictionProvider.error!)),
      );

      Navigator.pop(context);
      return;
    }

    await context.read<HistoryProvider>().loadHistory();

    aiFinished = true;
  }

  void startProgress() {
    Future.doWhile(() async {
      await Future.delayed(
        const Duration(milliseconds: 70),
      );

      if (!mounted || hasError) return false;

      setState(() {
        if (!aiFinished) {
          // Naik perlahan sampai 90%
          if (progress < 0.90) {
            progress += 0.005;
          }
        } else {
          // AI selesai -> percepat ke 100%
          progress += 0.03;
        }

        if (progress > 1) {
          progress = 1;
        }

        if (progress < .25) {
          currentStep = 0;
        } else if (progress < .50) {
          currentStep = 1;
        } else if (progress < .75) {
          currentStep = 2;
        } else {
          currentStep = 3;
        }
      });

      if (progress >= 1) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (_, animation, __) =>
            const ResultScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );

        return false;
      }

      return true;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff00A63E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const Spacer(),

              LoadingLogo(
                rotationAnimation: rotationAnimation,
                scaleAnimation: scaleAnimation,
              ),

              const SizedBox(height: 45),

              LoadingProgress(
                progress: progress,
              ),

              const SizedBox(height: 40),

              LoadingSteps(
                currentStep: currentStep,
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}