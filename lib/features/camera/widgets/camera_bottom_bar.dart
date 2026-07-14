import 'package:flutter/material.dart';

class CameraBottomBar extends StatelessWidget {
  final VoidCallback onCapture;
  final VoidCallback onGallery;
  final VoidCallback onFlash;
  final bool isFlashOn;

  const CameraBottomBar({
    super.key,
    required this.onCapture,
    required this.onGallery,
    required this.onFlash,
    required this.isFlashOn,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30, bottom: 26),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          _SideButton(icon: Icons.photo_library_outlined, onTap: onGallery),

          CaptureButton(onPressed: onCapture),

          _SideButton(
            icon: isFlashOn
                ? Icons.flash_on
                : Icons.flash_off,
            onTap: onFlash,
          ),
        ],
      ),
    );
  }
}

class _SideButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _SideButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,

        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.12),

          shape: BoxShape.circle,
        ),

        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }
}

class CaptureButton extends StatefulWidget {
  final VoidCallback onPressed;

  const CaptureButton({super.key, required this.onPressed});

  @override
  State<CaptureButton> createState() => _CaptureButtonState();
}

class _CaptureButtonState extends State<CaptureButton> {
  double scale = 1;

  void _tap() async {
    setState(() {
      scale = .90;
    });

    await Future.delayed(const Duration(milliseconds: 120));

    if (!mounted) return;

    setState(() {
      scale = 1;
    });

    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _tap,

      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),

        scale: scale,

        child: Container(
          width: 92,

          height: 92,

          decoration: BoxDecoration(
            shape: BoxShape.circle,

            color: Colors.white.withOpacity(.08),

            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(.12),

                blurRadius: 18,

                spreadRadius: 2,
              ),
            ],
          ),

          child: Center(
            child: Container(
              width: 76,

              height: 76,

              decoration: BoxDecoration(
                color: Colors.white,

                shape: BoxShape.circle,

                border: Border.all(color: Colors.grey.shade300, width: 2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
