import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/constants/api.dart';
import '../../core/enums/scan_action.dart';
import '../../providers/prediction_provider.dart';
import '../../providers/language_provider.dart';
import 'widgets/annotated_image_card.dart';
import 'widgets/overall_assessment_card.dart';
import 'widgets/prediction_card.dart';
import 'widgets/result_action_buttons.dart';
import 'widgets/summary_card.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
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
    final provider = context.watch<PredictionProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    if (provider.prediction == null) {
      return Scaffold(
        backgroundColor: isDark ? const Color(0xff0A1410) : const Color(0xffF8F9FA),
        body: const Center(
          child: CircularProgressIndicator(color: Color(0xff2E7D5A)),
        ),
      );
    }

    final result = provider.prediction!;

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
          onPressed: () => Navigator.pop(context, ResultAction.home),
        ),
        title: Text(
          lp.translate("Hasil Analisis", "Analysis Result"),
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xff1F2937),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Annotated Image
              _sectionTitle(context, lp.translate("Hasil Deteksi YOLO", "YOLO Detection Result")),
              const SizedBox(height: 12),
              AnnotatedImageCard(
                path: result.images.annotated,
                onTap: () => _showFullScreenImage(context, result.images.annotated),
              ),
              
              const SizedBox(height: 28),

              // 2. Overall Assessment Card
              _sectionTitle(context, lp.translate("Penilaian Keseluruhan", "Overall Assessment")),
              const SizedBox(height: 12),
              OverallAssessmentCard(
                status: result.assessment.status,
                reason: result.assessment.reason,
              ),

              const SizedBox(height: 28),

              // 3. Summary Card
              _sectionTitle(context, lp.translate("Ringkasan Kesehatan", "Health Summary")),
              const SizedBox(height: 12),
              SummaryCard(
                summary: result.summary,
                totalDetected: result.scan.totalDetected,
              ),

              const SizedBox(height: 32),

              // 4. Detail Temuan Header
              Row(
                children: [
                  const Icon(Icons.list_alt_rounded, color: Color(0xff2E7D5A), size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "${lp.translate('Detail Temuan', 'Detailed Findings')} (${result.predictions.length})",
                      style: GoogleFonts.poppins(
                        fontSize: isSmallScreen ? 16 : 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xff1F2937),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),

              // 5. Prediction Cards List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: result.predictions.length,
                itemBuilder: (context, index) {
                  return PredictionCard(prediction: result.predictions[index]);
                },
              ),

              const SizedBox(height: 24),

              // 6. Action Buttons
              const ResultActionButtons(),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: isSmallScreen ? 14 : 16,
        fontWeight: FontWeight.w600,
        color: isDark ? Colors.white70 : Colors.grey[700],
      ),
    );
  }
}
