import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:camera/camera.dart';
import 'package:poultryscan/core/enums/scan_action.dart';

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

  CameraController? _cameraController;

  final ImagePicker _picker = ImagePicker();

  bool _cameraReady = false;
  bool _isFlashOn = false;
  bool _flash = false;

  // Zoom fields
  double _minAvailableZoom = 1.0;
  double _maxAvailableZoom = 1.0;
  double _currentZoomLevel = 1.0;
  double _baseZoomLevel = 1.0;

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

    try {
      await _cameraController!.initialize();
      
      // Get zoom limits
      _minAvailableZoom = await _cameraController!.getMinZoomLevel();
      _maxAvailableZoom = await _cameraController!.getMaxZoomLevel();
      
      if (!mounted) return;
      setState(() {
        _cameraReady = true;
      });
    } catch (e) {
      debugPrint("Camera Error: $e");
      if (mounted) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Kamera Gagal"),
            content: const Text("Aplikasi tidak dapat mengakses kamera. Pastikan izin kamera sudah diberikan."),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Tutup")),
            ],
          ),
        );
      }
    }
  }

  Future<void> toggleFlash() async {
    if (!_cameraReady || _cameraController == null) return;

    _isFlashOn = !_isFlashOn;

    await _cameraController!.setFlashMode(
      _isFlashOn ? FlashMode.torch : FlashMode.off,
    );

    if (!mounted) return;

    setState(() {});
  }

  Future<void> _handleScanResult(ResultAction? action) async {
    if (action == null) return;

    if (action == ResultAction.history || action == ResultAction.home) {
      if (mounted) {
        Navigator.pop(context);
      }
    } else if (action == ResultAction.scanAgain) {
      debugPrint("Staying in CameraScreen for Scan Again");
    }
  }

  Future<void> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 100,
    );

    if (image == null) return;

    if (!mounted) return;

    final action = await Navigator.push<ResultAction>(
      context,
      MaterialPageRoute(
        builder: (_) => PreviewScreen(
          imagePath: image.path,
        ),
      ),
    );

    _handleScanResult(action);
  }

  void _handleScaleStart(ScaleStartDetails details) {
    _baseZoomLevel = _currentZoomLevel;
  }

  Future<void> _handleScaleUpdate(ScaleUpdateDetails details) async {
    if (!_cameraReady || _cameraController == null) return;

    // Calculate new zoom level
    double zoom = _baseZoomLevel * details.scale;

    // Clamp zoom level between min and max
    if (zoom < _minAvailableZoom) zoom = _minAvailableZoom;
    if (zoom > _maxAvailableZoom) zoom = _maxAvailableZoom;

    if (zoom != _currentZoomLevel) {
      setState(() {
        _currentZoomLevel = zoom;
      });
      await _cameraController!.setZoomLevel(zoom);
    }
  }

  Future<void> _setZoom(double zoom) async {
    if (!_cameraReady || _cameraController == null) return;
    
    double finalZoom = zoom.clamp(_minAvailableZoom, _maxAvailableZoom);
    
    setState(() {
      _currentZoomLevel = finalZoom;
    });
    await _cameraController!.setZoomLevel(finalZoom);
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: (_cameraReady && _cameraController != null)
                ? GestureDetector(
                    onScaleStart: _handleScaleStart,
                    onScaleUpdate: _handleScaleUpdate,
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _cameraController!.value.previewSize!.height,
                        height: _cameraController!.value.previewSize!.width,
                        child: CameraPreview(_cameraController!),
                      ),
                    ),
                  )
                : const Center(
                    child: CircularProgressIndicator(color: Color(0xff2E7D5A)),
                  ),
          ),

          SafeArea(
            child: Column(
              children: [
                const CameraHeader(),

                const Spacer(),

                ScannerOverlay(animation: _scanAnimation),

                const Spacer(),

                // Quick Zoom Buttons
                if (_cameraReady && _maxAvailableZoom > 1.0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _zoomButton(1.0, "1x"),
                      const SizedBox(width: 12),
                      if (_maxAvailableZoom >= 2.0) _zoomButton(2.0, "2x"),
                    ],
                  ),
                
                const SizedBox(height: 20),

                CameraBottomBar(
                  onGallery: pickFromGallery,
                  onFlash: toggleFlash,
                  isFlashOn: _isFlashOn,

                  onCapture: () async {
                    if (!_cameraReady || _cameraController == null) return;

                    setState(() {
                      _flash = true;
                    });

                    await Future.delayed(const Duration(milliseconds: 120));

                    if (!mounted) return;

                    setState(() {
                      _flash = false;
                    });

                    try {
                      final XFile image = await _cameraController!.takePicture();
                      debugPrint(image.path);

                      if (!mounted) return;

                      final action = await Navigator.push<ResultAction>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PreviewScreen(imagePath: image.path),
                        ),
                      );

                      _handleScanResult(action);
                    } catch (e) {
                      debugPrint("Error taking picture: $e");
                    }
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

  Widget _zoomButton(double zoom, String label) {
    bool isSelected = (_currentZoomLevel - zoom).abs() < 0.1;
    return GestureDetector(
      onTap: () => _setZoom(zoom),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff2E7D5A) : Colors.black.withOpacity(0.4),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24, width: 1),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
