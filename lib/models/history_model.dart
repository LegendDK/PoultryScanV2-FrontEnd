import 'package:intl/intl.dart';
import '../core/constants/api.dart';
import '../providers/language_provider.dart';
import 'prediction.dart';

class HistoryModel {
  final int id;
  final DateTime createdAt;
  final String address;
  
  // New fields from YOLO + CNN pipeline
  final ScanInfoModel scan;
  final ImageInfoModel images;
  final SummaryModel summary;
  final OverallAssessmentModel assessment;
  final List<PredictionItemModel> predictions;

  HistoryModel({
    required this.id,
    required this.createdAt,
    required this.address,
    required this.scan,
    required this.images,
    required this.summary,
    required this.assessment,
    required this.predictions,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> toMap(dynamic e) {
      if (e is Map<String, dynamic>) return e;
      if (e is Map) return Map<String, dynamic>.from(e);
      return {};
    }

    final dynamic listData = json["predictions"];
    final List<dynamic> predictionsList = (listData is List) ? listData : [];

    return HistoryModel(
      id: json["id"] ?? 0,
      createdAt: DateTime.parse(json["created_at"].toString()),
      address: json["address"] ?? "-",
      scan: ScanInfoModel.fromJson(toMap(json["scan"])),
      images: ImageInfoModel.fromJson(toMap(json["images"])),
      summary: SummaryModel.fromJson(toMap(json["summary"])),
      assessment: OverallAssessmentModel.fromJson(toMap(json["overall_assessment"])),
      predictions: predictionsList
          .map((e) => PredictionItemModel.fromJson(toMap(e)))
          .toList(),
    );
  }

  String getFormattedDate(LanguageProvider lp) {
    final now = DateTime.now();
    final locale = lp.locale.languageCode;
    
    if (createdAt.day == now.day &&
        createdAt.month == now.month &&
        createdAt.year == now.year) {
      return "${lp.translate('Hari Ini', 'Today')}, ${DateFormat("HH:mm", locale).format(createdAt)}";
    }

    final yesterday = now.subtract(const Duration(days: 1));
    if (createdAt.day == yesterday.day &&
        createdAt.month == yesterday.month &&
        createdAt.year == yesterday.year) {
      return "${lp.translate('Kemarin', 'Yesterday')}, ${DateFormat("HH:mm", locale).format(createdAt)}";
    }

    return DateFormat("dd MMM yyyy • HH:mm", locale).format(createdAt);
  }

  // Deprecated: use getFormattedDate(lp) instead
  String get formattedDate => DateFormat("dd MMM yyyy • HH:mm").format(createdAt);

  String get annotatedImageUrl {
    if (images.annotated.isEmpty) return "";
    final fixedPath = images.annotated.replaceAll("\\", "/");
    return "${Api.baseUrl}/$fixedPath";
  }

  String get originalImageUrl {
    if (images.original.isEmpty) return "";
    final fixedPath = images.original.replaceAll("\\", "/");
    return "${Api.baseUrl}/$fixedPath";
  }
}
