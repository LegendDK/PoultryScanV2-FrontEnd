import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/enums/scan_action.dart';
import '../../providers/history_provider.dart';
import '../../providers/prediction_provider.dart';
import '../../providers/language_provider.dart';
import '../../shared/app_bottom_sheet.dart';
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
    try {
      debugPrint("Starting prediction process...");
      final predictionProvider = context.read<PredictionProvider>();

      // 1. Run AI Prediction
      await predictionProvider.predict(context, widget.imagePath);

      if (!mounted) return;

      if (predictionProvider.error != null) {
        debugPrint("Prediction error: ${predictionProvider.error}");
        _showErrorDialog(predictionProvider.error!);
        return;
      }

      debugPrint("Prediction successful. Updating history...");

      // 2. Load History (Background)
      try {
        await context.read<HistoryProvider>().loadHistory();
      } catch (e) {
        debugPrint("Warning: Failed to reload history after scan: $e");
      }

      debugPrint("Analysis flow completed.");
    } catch (e) {
      debugPrint("Critical Error in _predict: $e");
      _showErrorDialog("Terjadi kesalahan sistem saat melakukan analisis.");
    } finally {
      if (mounted) {
        setState(() {
          aiFinished = true;
        });
      }
    }
  }

  void _showErrorDialog(String message) {
    if (!mounted) return;
    
    final lp = context.read<LanguageProvider>();
    final isNoFeces = message.contains("kotoran") || message.toLowerCase().contains("feces");

    setState(() {
      hasError = true;
    });

    showAppBottomSheet(
      context,
      title: isNoFeces 
          ? lp.translate("Kotoran Tidak Terdeteksi", "Feces Not Detected")
          : lp.translate("Analisis Gagal", "Analysis Failed"),
      description: message,
      icon: isNoFeces ? Icons.zoom_out_map_rounded : Icons.error_outline_rounded,
      iconColor: isNoFeces ? Colors.orange : Colors.red,
      confirmText: lp.translate("Ambil Foto Ulang", "Retake Photo"),
      cancelText: lp.translate("Tutup", "Close"),
      confirmColor: const Color(0xff2E7D5A),
      onConfirm: () {
        // Pop LoadingScreen then pop PreviewScreen to go straight back to Camera
        Navigator.pop(context); 
        Navigator.pop(context);
      },
      onCancel: () {
        // Pop LoadingScreen, PreviewScreen, and CameraScreen to go back to Home
        Navigator.pop(context);
        Navigator.pop(context);
        Navigator.pop(context);
      },
    );
  }

  void startProgress() {
    Future.doWhile(() async {
      await Future.delayed(
        const Duration(milliseconds: 70),
      );

      if (!mounted || hasError) return false;

      setState(() {
        if (!aiFinished) {
          if (progress < 0.90) {
            progress += 0.005;
          }
        } else {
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
        if (!mounted) return false;

        final result = await Navigator.of(context).push<ResultAction>(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (_, animation, __) => const ResultScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );

        if (mounted) {
          Navigator.pop(context, result);
        }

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
      backgroundColor: const Color(0xff2E7D5A),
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
