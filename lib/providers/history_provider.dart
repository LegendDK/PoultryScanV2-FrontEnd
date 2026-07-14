import 'package:flutter/material.dart';

import '../services/history_service.dart';
import '../models/history_model.dart';

class HistoryProvider extends ChangeNotifier {
  final HistoryService _service = HistoryService();

  List<HistoryModel> _history = [];

  List<HistoryModel> get history => _history;

  int get totalScan => _history.length;

  int get healthyCount =>
      _history.where((e) => e.label.toLowerCase() == "healthy").length;

  int get sickCount =>
      _history.where((e) => e.label.toLowerCase() != "healthy").length;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String? _error;

  String? get error => _error;

  Future<void> loadHistory() async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _service.getHistory();

      print("HISTORY RESULT: $result"); // 🔥 DEBUG

      _history = result;
    } catch (e) {
      print("ERROR HISTORY: $e"); // 🔥 DEBUG
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refresh() async {
    await loadHistory();
  }

  void addHistory(HistoryModel history) {
    _history.insert(0, history);
    notifyListeners();
  }

  Future<void> deleteHistory(int id) async {
    await _service.deleteHistory(id);

    _history.removeWhere((item) => item.id == id);

    notifyListeners();
  }

  Future<void> deleteAllHistory() async {
    try {
      await _service.deleteAllHistory();

      _history = [];

      _error = null;

      notifyListeners();
    } catch (e) {
      _error = e.toString();

      notifyListeners();

      rethrow;
    }
  }

  List<int> getWeeklyScan() {
    final now = DateTime.now();

    List<int> result = List.filled(7, 0);

    for (final item in history) {
      final diff = now.difference(item.createdAt).inDays;

      if (diff >= 0 && diff < 7) {
        final index = 6 - diff;

        result[index]++;
      }
    }

    return result;
  }
}
