import 'package:flutter/material.dart';

import '../services/history_service.dart';
import '../models/history_model.dart';

class HistoryProvider extends ChangeNotifier {
  final HistoryService _service = HistoryService();

  List<HistoryModel> _history = [];

  List<HistoryModel> get history => _history;

  int get totalScan => _history.length;

  int get totalScanToday {
    final now = DateTime.now();
    return _history.where((e) {
      return e.createdAt.year == now.year &&
          e.createdAt.month == now.month &&
          e.createdAt.day == now.day;
    }).length;
  }

  int get healthyCountToday {
    final now = DateTime.now();
    return _history.where((e) {
      final isToday =
          e.createdAt.year == now.year &&
          e.createdAt.month == now.month &&
          e.createdAt.day == now.day;
      return isToday && e.label.toLowerCase() == "healthy";
    }).length;
  }

  int get sickCountToday {
    final now = DateTime.now();
    return _history.where((e) {
      final isToday =
          e.createdAt.year == now.year &&
          e.createdAt.month == now.month &&
          e.createdAt.day == now.day;
      return isToday && e.label.toLowerCase() != "healthy";
    }).length;
  }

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
    final result = List<int>.filled(7, 0);

    final now = DateTime.now();

    // Hilangkan jam-menit-detik
    final today = DateTime(now.year, now.month, now.day);

    for (final item in history) {
      final date = DateTime(
        item.createdAt.year,
        item.createdAt.month,
        item.createdAt.day,
      );

      final diff = today.difference(date).inDays;

      // hanya 7 hari terakhir
      if (diff >= 0 && diff < 7) {
        result[6 - diff]++;
      }
    }

    return result;
  }

  Map<String, List<HistoryModel>> groupHistory(List<HistoryModel> histories) {
    final Map<String, List<HistoryModel>> grouped = {};

    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final yesterday = today.subtract(const Duration(days: 1));

    for (final history in histories) {
      final date = DateTime(
        history.createdAt.year,
        history.createdAt.month,
        history.createdAt.day,
      );

      String section;

      if (date.year == today.year &&
          date.month == today.month &&
          date.day == today.day) {
        section = "Today";
      } else if (date.year == yesterday.year &&
          date.month == yesterday.month &&
          date.day == yesterday.day) {
        section = "Yesterday";
      } else {
        section = "Older";
      }

      grouped.putIfAbsent(section, () => []);

      grouped[section]!.add(history);
    }

    return grouped;
  }
}
