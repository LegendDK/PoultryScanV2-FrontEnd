import 'package:flutter/material.dart';

class PredictionModel {
  final int historyId;

  final String label;

  final double confidence;

  final String description;

  final List<String> recommendation;

  final String severity;

  final String color;

  PredictionModel({
    required this.historyId,
    required this.label,
    required this.confidence,
    required this.description,
    required this.recommendation,
    required this.severity,
    required this.color,
  });

  factory PredictionModel.fromJson(Map<String, dynamic> json) {
    return PredictionModel(
      historyId: json["history_id"],

      label: json["prediction"]["label"],

      confidence: (json["prediction"]["confidence"] as num).toDouble(),

      description: json["disease"]["description"],

      recommendation: List<String>.from(json["disease"]["recommendation"]),

      severity: json["disease"]["severity"],

      color: json["disease"]["color"],
    );
  }

  Color get colorValue {
    String hex = color.replaceAll("#", "");

    if (hex.length == 6) {
      hex = "FF$hex";
    }

    return Color(int.parse(hex, radix: 16));
  }

  IconData get icon {
    switch (label.toLowerCase()) {
      case "healthy":
        return Icons.favorite;

      case "salmonella":
        return Icons.warning_amber_rounded;

      case "coccidiosis":
        return Icons.coronavirus;

      default:
        return Icons.info;
    }
  }

  String get confidenceText => "${confidence.toStringAsFixed(2)}%";
}
