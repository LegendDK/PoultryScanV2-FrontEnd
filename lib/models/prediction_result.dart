class PredictionResult {
  final String disease;
  final double confidence;
  final String description;
  final String treatment;
  final String prevention;

  PredictionResult({
    required this.disease,
    required this.confidence,
    required this.description,
    required this.treatment,
    required this.prevention,
  });

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      disease: json["disease"] ?? "",
      confidence: (json["confidence"] as num).toDouble(),
      description: json["description"] ?? "",
      treatment: json["treatment"] ?? "",
      prevention: json["prevention"] ?? "",
    );
  }
}
