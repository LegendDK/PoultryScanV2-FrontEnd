import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import '../models/history_model.dart';
import '../models/app_notification.dart';
import '../providers/notification_provider.dart';
import 'notification_service.dart';

class PdfService {
  static Future<void> exportHistoryPdf(BuildContext context, HistoryModel history) async {
    final pdf = pw.Document();

    try {
      // Load Image (Annotated)
      final imageResponse = await http.get(Uri.parse(history.annotatedImageUrl));
      final imageBytes = imageResponse.statusCode == 200 ? imageResponse.bodyBytes : null;
      final pw.MemoryImage? image = imageBytes != null ? pw.MemoryImage(imageBytes) : null;

      final dateStr = DateFormat('dd MMMM yyyy').format(history.createdAt);
      final reportDate = DateFormat('dd MMM yyyy, HH:mm').format(DateTime.now());

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context pwContext) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Header
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "PoultryScan",
                          style: pw.TextStyle(
                            fontSize: 24,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.green800,
                          ),
                        ),
                        pw.Text(
                          "Chicken Health Detection Report",
                          style: pw.TextStyle(
                            fontSize: 14,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ],
                    ),
                    pw.Text(
                      dateStr,
                      style: const pw.TextStyle(color: PdfColors.grey700),
                    ),
                  ],
                ),
                pw.Divider(thickness: 2, color: PdfColors.green800),
                pw.SizedBox(height: 20),

                // Image
                if (image != null)
                  pw.Center(
                    child: pw.Container(
                      height: 200,
                      width: double.infinity,
                      decoration: const pw.BoxDecoration(
                        borderRadius: pw.BorderRadius.all(pw.Radius.circular(10)),
                      ),
                      child: pw.Image(image, fit: pw.BoxFit.cover),
                    ),
                  ),
                pw.SizedBox(height: 20),

                // Overall Assessment
                pw.Text(
                  "Overall Assessment",
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.green900,
                  ),
                ),
                pw.SizedBox(height: 10),
                _buildInfoRow("Status", history.assessment.status),
                _buildInfoRow("Reason", history.assessment.reason),
                _buildInfoRow("Total Detected", "${history.scan.totalDetected} feces"),
                pw.SizedBox(height: 20),

                // Summary
                pw.Text(
                  "Detection Summary",
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.green900,
                  ),
                ),
                pw.SizedBox(height: 8),
                ...history.summary.counts.entries.map((e) => _buildInfoRow(e.key, e.value.toString())),
                _buildInfoRow("Dominant", history.summary.dominant),
                
                pw.SizedBox(height: 20),

                // Scan Information
                pw.Text(
                  "Scan Information",
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.green900,
                  ),
                ),
                pw.SizedBox(height: 10),
                _buildInfoRow("Date", DateFormat('dd MMM yyyy, HH:mm').format(history.createdAt)),
                _buildInfoRow("Location", history.address),
                _buildInfoRow("Model Version", history.scan.modelVersion),
                _buildInfoRow("Processing Time", "${history.scan.processingTime} s"),

                pw.Spacer(),
                // Footer
                pw.Divider(),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Generated by PoultryScan (YOLOv8 + ChickenCNN)",
                      style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
                    ),
                    pw.Text(
                      reportDate,
                      style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      );

      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save(),
        name: "PoultryScan_Report_${history.id}",
      );

      // Show system notification
      await NotificationService.showInfoNotification(
        title: "Ekspor Berhasil ✅",
        body: "Laporan PDF riwayat scan berhasil dibuat.",
      );

      if (context.mounted) {
        context.read<NotificationProvider>().addNotification(
              AppNotification(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: "Ekspor Berhasil",
                description: "Laporan PDF berhasil dibuat.",
                createdAt: DateTime.now(),
                type: NotificationType.export,
              ),
            );
      }
    } catch (e) {
      debugPrint("PDF Export Error: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to export PDF: ${e.toString()}")),
        );
      }
    }
  }

  static pw.Widget _buildInfoRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        children: [
          pw.SizedBox(
            width: 120,
            child: pw.Text(
              label,
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.Text(": $value"),
        ],
      ),
    );
  }
}
