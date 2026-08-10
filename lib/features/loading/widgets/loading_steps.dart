import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'spinning_icon.dart';

class LoadingSteps extends StatelessWidget {
  final int currentStep;

  const LoadingSteps({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final steps = [
      "Memuat gambar",

      "Mendeteksi pola kotoran",

      "Mencocokkan database penyakit",

      "Menyusun rekomendasi",
    ];

    return Column(
      children: List.generate(steps.length, (index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),

          child: _StepTile(
            title: steps[index],

            state: index < currentStep
                ? StepState.done
                : index == currentStep
                ? StepState.loading
                : StepState.waiting,
          ),
        );
      }),
    );
  }
}

enum StepState { waiting, loading, done }

class _StepTile extends StatelessWidget {
  final String title;

  final StepState state;

  const _StepTile({required this.title, required this.state});

  @override
  Widget build(BuildContext context) {
    Widget icon;

    switch (state) {
      case StepState.done:
        icon = const Icon(Icons.check_circle, color: Colors.white, size: 23);

        break;

      case StepState.loading:

        icon = const SpinningIcon();

        break;

      default:
        icon = const Icon(
          Icons.radio_button_unchecked,

          color: Colors.white38,

          size: 22,
        );
    }

    return Row(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          transitionBuilder: (child, animation) {
            return ScaleTransition(
              scale: animation,
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: icon,
        ),

        const SizedBox(width: 14),

        Text(
          title,

          style: GoogleFonts.poppins(
            color: state == StepState.waiting ? Colors.white38 : Colors.white,

            fontSize: 15,

            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
