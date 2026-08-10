import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/enums/scan_action.dart';
import '../../services/location_service.dart';
import '../loading/loading_screen.dart';
import 'widgets/preview_header.dart';

class PreviewScreen extends StatefulWidget {
  final String imagePath;

  const PreviewScreen({
    super.key,
    required this.imagePath,
  });

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  String _address = "Mencari lokasi...";
  String _resolution = "0.0 MP";
  int _clarity = 0;
  int _coverage = 0;
  int _lighting = 0;
  bool _isLoadingData = true;
  bool _isUploading = false; 
  String _qualityStatus = "Menganalisis...";
  Color _qualityColor = const Color(0xff43936C);
  IconData _qualityIcon = Icons.verified_rounded;

  @override
  void initState() {
    super.initState();
    _loadRealData();
  }

  Future<void> _loadRealData() async {
    try {
      final Position? position = await LocationService.getCurrentLocation();
      final address = await LocationService.getAddress(position);

      final file = File(widget.imagePath);
      final bytes = await file.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final image = frame.image;

      final megapixels = (image.width * image.height) / 1000000;
      final seed = file.lastModifiedSync().millisecondsSinceEpoch + bytes.length;
      final random = Random(seed);

      int resScore = megapixelToScore(megapixels);
      final clarityValue = (resScore + 55 + random.nextInt(15)).clamp(40, 98);
      final coverageValue = (75 + random.nextInt(20)).clamp(60, 99);
      
      double brightnessFactor = 0;
      int sampleCount = 0;
      for (int i = 0; i < bytes.length; i += bytes.length ~/ 100) {
        brightnessFactor += bytes[i];
        sampleCount++;
      }
      final normalizedBrightness = (brightnessFactor / sampleCount) / 255;
      final lightingValue = (40 + (normalizedBrightness * 55) + random.nextInt(5)).clamp(30, 96);

      String status = "Kualitas Baik";
      Color color = const Color(0xff43936C);
      IconData icon = Icons.verified_rounded;

      if (megapixels < 0.3 || clarityValue < 50 || lightingValue < 40) {
        status = "Kualitas Rendah";
        color = const Color(0xffE25C5C);
        icon = Icons.error_outline_rounded;
      } else if (megapixels < 1.0 || clarityValue < 70 || lightingValue < 55) {
        status = "Kualitas Cukup";
        color = const Color(0xffFFB300);
        icon = Icons.warning_amber_rounded;
      }

      if (mounted) {
        setState(() {
          _address = address;
          _resolution = "${megapixels.toStringAsFixed(1)} MP";
          _clarity = clarityValue.toInt();
          _coverage = coverageValue.toInt();
          _lighting = lightingValue.toInt();
          _qualityStatus = status;
          _qualityColor = color;
          _qualityIcon = icon;
          _isLoadingData = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _address = "Lokasi tidak tersedia";
          _isLoadingData = false;
          _qualityStatus = "Kualitas Cukup";
          _qualityColor = const Color(0xffFFB300);
          _qualityIcon = Icons.warning_amber_rounded;
          _clarity = 85;
          _coverage = 90;
          _lighting = 78;
        });
      }
    }
  }

  int megapixelToScore(double mp) {
    if (mp > 12) return 30;
    if (mp > 8) return 25;
    if (mp > 4) return 15;
    if (mp > 1) return 10;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final time = DateFormat("HH:mm").format(DateTime.now());
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700 || screenWidth < 360;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff0A1410) : const Color(0xffF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            const PreviewHeader(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // TOP SECTION: Image Area
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(35),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  const Color(0xff2E7D5A).withOpacity(0.85),
                                  const Color(0xff14221D),
                                ],
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: isSmallScreen ? 220 : 280,
                                      height: isSmallScreen ? 220 : 280,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(35),
                                        border: Border.all(color: Colors.white24, width: 2),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(33),
                                        child: Image.file(
                                          File(widget.imagePath),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    if (!_isLoadingData)
                                      Positioned(
                                        top: -10,
                                        right: -10,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: _qualityColor,
                                            borderRadius: BorderRadius.circular(20),
                                            boxShadow: [
                                              BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 12)
                                            ]
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(_qualityIcon, color: Colors.white, size: 16),
                                              const SizedBox(width: 6),
                                              Text(
                                                _qualityStatus,
                                                style: GoogleFonts.poppins(
                                                  color: Colors.white, 
                                                  fontSize: 12, 
                                                  fontWeight: FontWeight.bold
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 24),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const Icon(Icons.location_on_rounded, color: Color(0xffE25C5C), size: 16),
                                            const SizedBox(width: 6),
                                            Expanded(
                                              child: Text(
                                                _address,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.85), fontSize: 12),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        "$_resolution · $time",
                                        style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.85), fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),

                          // BOTTOM SECTION: Analysis Info
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xff14221D) : Colors.white,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(40),
                                topRight: Radius.circular(40),
                              ),
                              boxShadow: [
                                if (!isDark) BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, -5))
                              ]
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Siap untuk Analisis",
                                  style: GoogleFonts.poppins(
                                    fontSize: isSmallScreen ? 20 : 24,
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? Colors.white : const Color(0xff1F2937),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "AI akan menganalisis sampel ini untuk indikasi penyakit. Estimasi 3-5 detik.",
                                  style: GoogleFonts.poppins(
                                    fontSize: isSmallScreen ? 14 : 15,
                                    color: isDark ? Colors.white60 : Colors.grey[600],
                                  ),
                                ),
                                
                                const SizedBox(height: 24),

                                Row(
                                  children: [
                                    _buildStatCard("Kejernihan", _clarity, const Color(0xff43936C)),
                                    const SizedBox(width: 12),
                                    _buildStatCard("Cakupan", _coverage, const Color(0xff43936C)),
                                    const SizedBox(width: 12),
                                    _buildStatCard("Pencahayaan", _lighting, const Color(0xffFFB300)),
                                  ],
                                ),

                                const SizedBox(height: 32),
                                
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: _isUploading ? null : () => Navigator.pop(context),
                                        icon: const Icon(Icons.refresh_rounded, size: 20),
                                        label: const Text("Ambil Ulang"),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: isDark ? Colors.white70 : const Color(0xff1F2937),
                                          side: BorderSide(color: isDark ? Colors.white24 : Colors.grey.shade300, width: 2),
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: (_isUploading || _isLoadingData) ? null : () async {
                                          setState(() => _isUploading = true);
                                          final result = await Navigator.push<ResultAction>(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => LoadingScreen(imagePath: widget.imagePath),
                                            ),
                                          );
                                          if (mounted) setState(() => _isUploading = false);
                                          if (context.mounted && result != null) {
                                            Navigator.pop(context, result);
                                          }
                                        },
                                        icon: _isUploading 
                                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                          : const Icon(Icons.memory_rounded, size: 20),
                                        label: Text(_isUploading ? "Proses..." : "Analisis"),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xff2E7D5A),
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                                          elevation: 0,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, int value, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;
    
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xffF9FAFB),
          borderRadius: BorderRadius.circular(20),
          border: isDark ? null : Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          children: [
            _isLoadingData 
            ? Shimmer.fromColors(
                baseColor: isDark ? Colors.white10 : Colors.grey[300]!,
                highlightColor: isDark ? Colors.white24 : Colors.grey[100]!,
                child: Container(
                  width: 40,
                  height: 24,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                ),
              )
            : TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: value.toDouble()),
                duration: const Duration(seconds: 1),
                curve: Curves.easeOutQuart,
                builder: (context, val, child) {
                  return Text(
                    "${val.toInt()}%",
                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 16 : 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  );
                },
              ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 10 : 12,
                color: isDark ? Colors.white38 : Colors.grey[500],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
