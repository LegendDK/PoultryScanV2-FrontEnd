import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/api.dart';

class AnnotatedImageCard extends StatelessWidget {
  final String path;
  final String heroTag;
  final VoidCallback? onTap;

  const AnnotatedImageCard({
    super.key,
    required this.path,
    this.heroTag = 'annotated_image',
    this.onTap,
  });

  String get _fullUrl => "${Api.baseUrl}/$path";

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isShortScreen = screenHeight < 600;

    if (path.isEmpty) {
      return Container(
        width: double.infinity,
        height: isShortScreen ? 180 : 240,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.image_not_supported_rounded, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            const Text("Gambar hasil deteksi tidak tersedia", style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return Hero(
      tag: heroTag,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(28),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight: screenHeight * 0.4, // Max 40% of screen height
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: AspectRatio(
              aspectRatio: 16 / 9, // Standard aspect ratio for photos
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: CachedNetworkImage(
                  imageUrl: _fullUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(color: Color(0xff2E7D5A)),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey.shade100,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.broken_image_rounded, size: 48, color: Colors.redAccent),
                        const SizedBox(height: 12),
                        const Text("Gagal memuat gambar hasil deteksi"),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
