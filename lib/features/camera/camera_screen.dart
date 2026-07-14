import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:camera/camera.dart';

import '../../services/camera_service.dart';
import 'preview_screen.dart';
import 'widgets/camera_bottom_bar.dart';
import 'widgets/camera_header.dart';
import 'widgets/scanner_overlay.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scanAnimation;

  late CameraController _cameraController;

  final ImagePicker _picker = ImagePicker();

  bool _cameraReady = false;
  bool _isFlashOn = false;
  bool _flash = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _scanAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    initCamera();
  }

  Future<void> initCamera() async {
    if (CameraService.cameras.isEmpty) {
      await CameraService.init();
    }

    _cameraController = CameraController(
      CameraService.cameras.first,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _cameraController.initialize();

    if (!mounted) return;

    setState(() {
      _cameraReady = true;
    });
  }

  Future<void> toggleFlash() async {
    if (!_cameraReady) return;

    _isFlashOn = !_isFlashOn;

    await _cameraController.setFlashMode(
      _isFlashOn ? FlashMode.torch : FlashMode.off,
    );

    if (!mounted) return;

    setState(() {});
  }

  Future<void> pickFromGallery() async {

    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 100,
    );

    if (image == null) return;

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PreviewScreen(
          imagePath: image.path,
        ),
      ),
    );
  }

  @override
  void dispose() {
    try {
      _cameraController.dispose();
    } catch (_) {}

    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: _cameraReady
                ? FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _cameraController.value.previewSize!.height,
                height: _cameraController.value.previewSize!.width,
                child: CameraPreview(_cameraController),
              ),
            )
                : const Center(
              child: CircularProgressIndicator(),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const CameraHeader(),

                const Spacer(),

                ScannerOverlay(animation: _scanAnimation),

                const Spacer(),

                CameraBottomBar(
                  onGallery: pickFromGallery,
                  onFlash: toggleFlash,
                  isFlashOn: _isFlashOn,

                  onCapture: () async {
                    setState(() {
                      _flash = true;
                    });

                    await Future.delayed(const Duration(milliseconds: 120));

                    if (!mounted) return;

                    setState(() {
                      _flash = false;
                    });

                    final XFile image = await _cameraController.takePicture();
                    debugPrint(image.path);

                    if (!mounted) return;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PreviewScreen(imagePath: image.path),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          if (_flash)
            AnimatedOpacity(
              opacity: 1,
              duration: const Duration(milliseconds: 100),
              child: Container(color: Colors.white),
            ),
        ],
      ),
    );
  }
}
