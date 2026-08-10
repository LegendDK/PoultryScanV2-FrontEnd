import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/constants/api.dart';
import '../../models/history_model.dart';
import '../../providers/language_provider.dart';
import '../result/widgets/annotated_image_card.dart';
import '../result/widgets/overall_assessment_card.dart';
import '../result/widgets/prediction_card.dart';
import '../result/widgets/summary_card.dart';
import 'widgets/detail/detail_action_buttons.dart';

class HistoryDetailScreen extends StatelessWidget {
  final HistoryModel history;

  const HistoryDetailScreen({super.key, required this.history});

  void _showFullScreenImage(BuildContext context, String path) {
    final fullUrl = "${Api.baseUrl}/$path";
    
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          alignment: Alignment.center,
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black.withOpacity(0.9),
              ),
            ),
            InteractiveViewer(
              maxScale: 5.0,
              child: CachedNetworkImage(
                imageUrl: fullUrl,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(color: Color(0xff2E7D5A)),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.broken_image, color: Colors.white, size: 50),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff0A1410) : const Color(0xffF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDark ? Colors.white : const Color(0xff1F2937),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          lp.translate("Detail Riwayat", "History Detail"),
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xff1F2937),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Annotated Image
              _sectionTitle(context, lp.translate("Hasil Deteksi YOLO", "YOLO Detection Result")),
              const SizedBox(height: 12),
              AnnotatedImageCard(
                path: history.images.annotated,
                heroTag: "history_image_${history.id}",
                onTap: () => _showFullScreenImage(context, history.images.annotated),
              ),
              
              const SizedBox(height: 28),

              // 2. Overall Assessment
              _sectionTitle(context, lp.translate("Penilaian Keseluruhan", "Overall Assessment")),
              const SizedBox(height: 12),
              OverallAssessmentCard(
                status: history.assessment.status,
                reason: history.assessment.reason,
              ),

              const SizedBox(height: 28),

              // 3. Summary Card
              _sectionTitle(context, lp.translate("Ringkasan Kesehatan", "Health Summary")),
              const SizedBox(height: 12),
              SummaryCard(
                summary: history.summary,
                totalDetected: history.scan.totalDetected,
              ),

              const SizedBox(height: 32),

              // 4. Detailed Predictions
              Row(
                children: [
                  const Icon(Icons.list_alt_rounded, color: Color(0xff2E7D5A), size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "${lp.translate('Detail Temuan', 'Detailed Findings')} (${history.predictions.length})",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xff1F2937),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),

              // 5. Prediction Cards
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: history.predictions.length,
                itemBuilder: (context, index) {
                  return PredictionCard(prediction: history.predictions[index]);
                },
              ),

              const SizedBox(height: 24),
              
              // Metadata Footer
              _buildMetadata(context),

              const SizedBox(height: 32),

              // 6. Action Buttons
              DetailActionButtons(history: history),

              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: isDark ? Colors.white70 : Colors.grey[700],
      ),
    );
  }

  Widget _buildMetadata(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.03) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _metadataRow(lp.translate("Waktu Scan", "Scan Time"), history.getFormattedDate(lp)),
          const Divider(height: 24),
          _metadataRow(lp.translate("Model AI", "AI Model"), history.scan.modelVersion),
          const Divider(height: 24),
          _metadataRow(lp.translate("Waktu Proses", "Processing Time"), "${history.scan.processingTime}s"),
          const Divider(height: 24),
          _metadataRow(lp.translate("Lokasi", "Location"), history.address),
        ],
      ),
    );
  }

  Widget _metadataRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value, 
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)
          ),
        ),
      ],
    );
  }
}
