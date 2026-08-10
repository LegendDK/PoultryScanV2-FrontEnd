import 'package:flutter/material.dart';

class PredictionModel {
  final ScanInfoModel scan;
  final ImageInfoModel images;
  final SummaryModel summary;
  final OverallAssessmentModel assessment;
  final List<PredictionItemModel> predictions;

  PredictionModel({
    required this.scan,
    required this.images,
    required this.summary,
    required this.assessment,
    required this.predictions,
  });

  factory PredictionModel.fromJson(Map<String, dynamic> json) {
    // Check if it's wrapped in "data" or already the root
    final dynamic rawData = json.containsKey("data") ? json["data"] : json;
    
    // Safety check: ensure data is a Map
    final Map<String, dynamic> data = (rawData is Map<String, dynamic>) 
        ? rawData 
        : (rawData is Map) ? Map<String, dynamic>.from(rawData) : {};

    // Helper to ensure we pass Map<String, dynamic>
    Map<String, dynamic> toMap(dynamic e) {
      if (e is Map<String, dynamic>) return e;
      if (e is Map) return Map<String, dynamic>.from(e);
      return {};
    }

    final dynamic listData = data["predictions"];
    final List<dynamic> predictionsList = (listData is List) ? listData : [];

    return PredictionModel(
      scan: ScanInfoModel.fromJson(toMap(data["scan"])),
      images: ImageInfoModel.fromJson(toMap(data["images"])),
      summary: SummaryModel.fromJson(toMap(data["summary"])),
      assessment: OverallAssessmentModel.fromJson(toMap(data["overall_assessment"])),
      predictions: predictionsList
          .map((e) => PredictionItemModel.fromJson(toMap(e)))
          .toList(),
    );
  }
}

class ScanInfoModel {
  final int historyId;
  final int totalDetected;
  final double processingTime;
  final String modelVersion;

  ScanInfoModel({
    required this.historyId,
    required this.totalDetected,
    required this.processingTime,
    required this.modelVersion,
  });

  factory ScanInfoModel.fromJson(Map<String, dynamic> json) {
    return ScanInfoModel(
      historyId: json["history_id"] ?? 0,
      totalDetected: json["total_detected"] ?? 0,
      processingTime: (json["processing_time"] as num?)?.toDouble() ?? 0.0,
      modelVersion: json["model_version"] ?? "Unknown",
    );
  }
}

class ImageInfoModel {
  final String original;
  final String annotated;

  ImageInfoModel({
    required this.original,
    required this.annotated,
  });

  factory ImageInfoModel.fromJson(Map<String, dynamic> json) {
    return ImageInfoModel(
      original: json["original"] ?? "",
      annotated: json["annotated"] ?? "",
    );
  }
}

class SummaryModel {
  final Map<String, int> counts;
  final String dominant;

  SummaryModel({
    required this.counts,
    required this.dominant,
  });

  factory SummaryModel.fromJson(Map<String, dynamic> json) {
    final Map<String, int> counts = {};
    json.forEach((key, value) {
      if (key != "dominant" && value is int) {
        counts[key] = value;
      }
    });

    return SummaryModel(
      counts: counts,
      dominant: json["dominant"] ?? "Unknown",
    );
  }
}

class OverallAssessmentModel {
  final String status;
  final String reason;

  OverallAssessmentModel({
    required this.status,
    required this.reason,
  });

  factory OverallAssessmentModel.fromJson(Map<String, dynamic> json) {
    return OverallAssessmentModel(
      status: json["status"] ?? "Unknown",
      reason: json["reason"] ?? "",
    );
  }
}

class PredictionItemModel {
  final int fecesNumber;
  final DetectionModel detection;
  final DiseasePredictionModel prediction;
  final DiseaseModel disease;

  PredictionItemModel({
    required this.fecesNumber,
    required this.detection,
    required this.prediction,
    required this.disease,
  });

  factory PredictionItemModel.fromJson(Map<String, dynamic> json) {
    // Helper to ensure we pass Map<String, dynamic>
    Map<String, dynamic> toMap(dynamic e) {
      if (e is Map<String, dynamic>) return e;
      if (e is Map) return Map<String, dynamic>.from(e);
      return {};
    }

    return PredictionItemModel(
      fecesNumber: json["feces_number"] ?? 0,
      detection: DetectionModel.fromJson(toMap(json["detection"])),
      prediction: DiseasePredictionModel.fromJson(toMap(json["prediction"])),
      disease: DiseaseModel.fromJson(toMap(json["disease"])),
    );
  }
}

class DetectionModel {
  final double confidence;
  final List<int> bbox;

  DetectionModel({
    required this.confidence,
    required this.bbox,
  });

  factory DetectionModel.fromJson(Map<String, dynamic> json) {
    return DetectionModel(
      confidence: (json["confidence"] as num?)?.toDouble() ?? 0.0,
      bbox: List<int>.from(json["bbox"] ?? []),
    );
  }
}

class DiseasePredictionModel {
  final String label;
  final double confidence;

  DiseasePredictionModel({
    required this.label,
    required this.confidence,
  });

  factory DiseasePredictionModel.fromJson(Map<String, dynamic> json) {
    return DiseasePredictionModel(
      label: json["label"] ?? "Unknown",
      confidence: (json["confidence"] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class DiseaseModel {
  final String label;
  final String description;
  final List<String> recommendation;
  final String severity;
  final String color;

  DiseaseModel({
    required this.label,
    required this.description,
    required this.recommendation,
    required this.severity,
    required this.color,
  });

  factory DiseaseModel.fromJson(Map<String, dynamic> json) {
    return DiseaseModel(
      label: json["label"] ?? "Unknown",
      description: json["description"] ?? "",
      recommendation: List<String>.from(json["recommendation"] ?? []),
      severity: json["severity"] ?? "Low",
      color: json["color"] ?? "#4CAF50",
    );
  }

  Color get colorValue {
    String hex = color.replaceAll("#", "");
    if (hex.length == 6) {
      hex = "FF$hex";
    }
    return Color(int.parse(hex, radix: 16));
  }
}
