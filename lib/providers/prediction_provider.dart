import 'package:flutter/material.dart';

import '../models/prediction.dart';

import '../repositories/prediction_repository.dart';
import '../services/notification_service.dart';

class PredictionProvider extends ChangeNotifier {

  final PredictionRepository repository =
  PredictionRepository();

  PredictionModel? prediction;

  bool loading = false;

  String? error;

  Future<void> predict(String imagePath) async {

    try {

      loading = true;

      error = null;

      notifyListeners();

      prediction = await repository.predict(
        imagePath,
      );

      if (prediction != null) {

        if (prediction!.label.toLowerCase() == "healthy") {

          await NotificationService.scanSuccess(
            label: prediction!.label,
            confidence: prediction!.confidence,
          );

        } else {

          await NotificationService.diseaseDetected(
            disease: prediction!.label,
          );

        }

      }

    } catch (e) {

      error = e.toString();

    } finally {

      loading = false;

      notifyListeners();

    }

  }

}