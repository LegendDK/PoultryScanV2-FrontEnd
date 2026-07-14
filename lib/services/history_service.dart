import '../../services/api_service.dart';
import '../../models/history_model.dart';

class HistoryService {
  final ApiService _api = ApiService();

  Future<List<HistoryModel>> getHistory() async {
    final response = await _api.dio.get(
      "/history",
    );

    final List data = response.data["data"];

    return data
        .map((e) => HistoryModel.fromJson(e))
        .toList();
  }

  Future<void> deleteHistory(int id) async {
    await _api.dio.delete(
      "/history/$id",
    );
  }

  Future<void> deleteAllHistory() async {
    await _api.dio.delete(
      "/history/all",
    );
  }
}