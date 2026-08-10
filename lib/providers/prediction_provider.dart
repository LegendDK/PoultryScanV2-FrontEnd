import 'package:flutter/material.dart';
import '../models/prediction.dart';
import '../models/app_notification.dart';
import '../repositories/prediction_repository.dart';
import '../services/notification_service.dart';
import 'notification_provider.dart';
import 'language_provider.dart';
import 'package:provider/provider.dart';

class PredictionProvider extends ChangeNotifier {
  final PredictionRepository repository = PredictionRepository();
  PredictionModel? prediction;
  bool loading = false;
  String? error;

  Future<void> predict(BuildContext context, String imagePath) async {
    try {
      loading = true;
      error = null;
      notifyListeners();

      prediction = await repository.predict(imagePath);

      if (prediction != null) {
        final lp = context.read<LanguageProvider>();
        final status = prediction!.assessment.status;
        final reason = prediction!.assessment.reason;
        final dominant = prediction!.summary.dominant;

        final isHealthy = status.toLowerCase() == "healthy";

        if (!isHealthy) {
          await NotificationService.diseaseDetected(disease: dominant);

          if (context.mounted) {
            context.read<NotificationProvider>().addNotification(
              AppNotification(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: lp.translate("Peringatan Penyakit ⚠️", "Disease Warning ⚠️"),
                description: lp.translateDynamic(reason),
                createdAt: DateTime.now(),
                type: NotificationType.disease,
              ),
            );
          }
        } else {
          await NotificationService.scanSuccess(
            label: "Sehat",
            confidence: 100,
          );

          if (context.mounted) {
            context.read<NotificationProvider>().addNotification(
              AppNotification(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: lp.translate("Scan Berhasil ✅", "Scan Successful ✅"),
                description: lp.translateDynamic(reason),
                createdAt: DateTime.now(),
                type: NotificationType.tip,
              ),
            );
          }
        }
      }
    } catch (e) {
      // Improved error message based on requirements
      String msg = e.toString().toLowerCase();
      
      if (msg.contains("192.168") || msg.contains("connection error") || msg.contains("socketexception")) {
        error = "Periksa koneksi internet atau server.";
      } else if (msg.contains("timeout")) {
        error = "Server AI tidak merespons.";
      } else if (msg.contains("feces not detected") || msg.contains("404")) {
        error = "Tidak ditemukan kotoran ayam. Silakan ambil foto lain.";
      } else if (msg.contains("500") || msg.contains("internal server error")) {
        error = "Terjadi kesalahan pada server.";
      } else {
        error = e.toString().replaceFirst("Exception: ", "");
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
