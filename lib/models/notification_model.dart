class NotificationModel {
  final int id;
  final String title;
  final String message;
  final String type;
  final String label;
  final String severity;
  final double confidence;
  final DateTime createdAt;
  final int historyId;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.label,
    required this.severity,
    required this.confidence,
    required this.createdAt,
    required this.historyId,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json["id"],
      title: json["title"],
      message: json["message"],
      type: json["type"],
      label: json["label"],
      severity: json["severity"],
      confidence: (json["confidence"] as num).toDouble(),
      createdAt: DateTime.parse(json["created_at"]),
      historyId: json["history_id"],
    );
  }
}