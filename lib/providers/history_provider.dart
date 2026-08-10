import 'package:flutter/material.dart';

import '../services/history_service.dart';
import '../models/history_model.dart';

class HistoryProvider extends ChangeNotifier {
  final HistoryService _service = HistoryService();

  List<HistoryModel> _history = [];

  List<HistoryModel> get history => List.unmodifiable(_history);

  int get totalScan => _history.length;

  int get totalScanToday {
    final now = DateTime.now();
    return _history.where((e) {
      return e.createdAt.year == now.year &&
          e.createdAt.month == now.month &&
          e.createdAt.day == now.day;
    }).length;
  }

  // Statistics based on total detected feces
  int get totalDetectedFeces {
    return _history.fold(0, (sum, item) => sum + item.scan.totalDetected);
  }

  int get totalHealthyFeces {
    int count = 0;
    for (var scan in _history) {
      count += scan.summary.counts['Healthy'] ?? 0;
    }
    return count;
  }

  int get totalSickFeces {
    return totalDetectedFeces - totalHealthyFeces;
  }

  String get dominantDiseaseOverall {
    if (_history.isEmpty) return "None";
    Map<String, int> overallStats = {};
    bool hasDisease = false;

    for (var scan in _history) {
      scan.summary.counts.forEach((label, count) {
        // Hanya hitung jika bukan 'Healthy'
        if (label.toLowerCase() != 'healthy' && count > 0) {
          overallStats[label] = (overallStats[label] ?? 0) + count;
          hasDisease = true;
        }
      });
    }

    if (!hasDisease) return "Healthy";
    
    var sorted = overallStats.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    return sorted.first.key;
  }

  int get healthyCountToday {
    final now = DateTime.now();
    int count = 0;
    for (var scan in _history) {
      if (scan.createdAt.year == now.year &&
          scan.createdAt.month == now.month &&
          scan.createdAt.day == now.day) {
        count += scan.summary.counts['Healthy'] ?? 0;
      }
    }
    return count;
  }

  int get sickCountToday {
    final now = DateTime.now();
    int totalToday = 0;
    int healthyToday = 0;
    for (var scan in _history) {
      if (scan.createdAt.year == now.year &&
          scan.createdAt.month == now.month &&
          scan.createdAt.day == now.day) {
        totalToday += scan.scan.totalDetected;
        healthyToday += scan.summary.counts['Healthy'] ?? 0;
      }
    }
    return totalToday - healthyToday;
  }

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
      debugPrint("ERROR HISTORY: $e");
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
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

  Map<String, List<HistoryModel>> groupHistoryByDisease(List<HistoryModel> histories) {
    final Map<String, List<HistoryModel>> grouped = {
      'Healthy': [],
      'Salmonella': [],
      'Coccidiosis': [],
      'Newcastle Disease': [],
    };

    for (final history in histories) {
      final dominant = history.summary.dominant;
      
      // Map dominant disease to our keys
      String? key;
      final lowDominant = dominant.toLowerCase();
      if (lowDominant.contains('healthy') || lowDominant.contains('sehat')) {
        key = 'Healthy';
      } else if (lowDominant.contains('salmonella')) {
        key = 'Salmonella';
      } else if (lowDominant.contains('cocci')) {
        key = 'Coccidiosis';
      } else if (lowDominant.contains('newcastle') || lowDominant.contains('tetelo')) {
        key = 'Newcastle Disease';
      }

      if (key != null) {
        grouped[key]!.add(history);
      }
    }
    return grouped;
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
    final today = DateTime(now.year, now.month, now.day);

    for (final item in _history) {
      final date = DateTime(
        item.createdAt.year,
        item.createdAt.month,
        item.createdAt.day,
      );
      final diff = today.difference(date).inDays;
      if (diff >= 0 && diff < 7) {
        result[6 - diff]++;
      }
    }
    return result;
  }
}
