import 'package:intl/intl.dart';

class HistoryModel {
  final int id;
  final String label;
  final double confidence;
  final String imagePath;
  final String description;
  final List<String> recommendation;
  final String severity;
  final String modelVersion;
  final double processingTime;
  final DateTime createdAt;
  final String address;

  HistoryModel({
    required this.id,
    required this.label,
    required this.confidence,
    required this.imagePath,
    required this.description,
    required this.recommendation,
    required this.severity,
    required this.modelVersion,
    required this.processingTime,
    required this.createdAt,
    required this.address,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      id: json["id"],
      label: json["label"],
      confidence: (json["confidence"] as num).toDouble(),
      imagePath: json["image_path"],
      description: json["description"],
      recommendation: List<String>.from(json["recommendation"]),
      severity: json["severity"],
      modelVersion: json["model_version"],
      processingTime: (json["processing_time"] as num).toDouble(),
      createdAt: DateTime.tryParse(
        json["created_at"].toString().replaceAll(" GMT", "Z"),
      ) ?? DateTime.now(),
      address: json["address"] ?? "-",
    );
  }

  String get formattedDate {
    final now = DateTime.now();

    if (createdAt.day == now.day &&
        createdAt.month == now.month &&
        createdAt.year == now.year) {
      return "Today, ${DateFormat("HH:mm").format(createdAt)}";
    }

    final yesterday = now.subtract(const Duration(days: 1));

    if (createdAt.day == yesterday.day &&
        createdAt.month == yesterday.month &&
        createdAt.year == yesterday.year) {
      return "Yesterday";
    }

    return DateFormat("dd MMM yyyy").format(createdAt);
  }
}