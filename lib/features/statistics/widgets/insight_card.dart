import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../models/history_model.dart';

class InsightCard extends StatelessWidget {
  final List<HistoryModel> history;

  const InsightCard({
    super.key,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    // =========================
    // Confidence rata-rata
    // =========================

    final averageConfidence = history.isEmpty
        ? 0
        : history
        .map((e) => e.confidence)
        .reduce((a, b) => a + b) /
        history.length;

    // =========================
    // High Severity
    // =========================

    final highSeverity = history
        .where((e) => e.severity.toLowerCase() == "high")
        .length;

    // =========================
    // Hitung jumlah tiap penyakit
    // =========================

    final Map<String, int> diseaseCount = {};

    for (final item in history) {
      diseaseCount[item.label] =
          (diseaseCount[item.label] ?? 0) + 1;
    }

    String mostDisease = "-";

    if (diseaseCount.isNotEmpty) {
      mostDisease = diseaseCount.entries
          .reduce(
            (a, b) => a.value > b.value ? a : b,
      )
          .key;
    }

    final latest = history.first;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [

          const Text(
            "Insight",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _item(
            Icons.emoji_events,
            Colors.amber,
            "Penyakit Terbanyak",
            mostDisease,
          ),

          const Divider(),

          _item(
            Icons.analytics,
            Colors.green,
            "Confidence Rata-rata",
            "${averageConfidence.toStringAsFixed(2)}%",
          ),

          const Divider(),

          _item(
            Icons.warning_amber_rounded,
            Colors.red,
            "High Severity",
            "$highSeverity Scan",
          ),

          const Divider(),

          _item(
            Icons.history,
            Colors.blue,
            "Scan Terakhir",
            DateFormat(
              "dd MMM yyyy HH:mm",
            ).format(latest.createdAt),
          ),

        ],
      ),
    );
  }

  Widget _item(
      IconData icon,
      Color color,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [

          CircleAvatar(
            radius: 22,
            backgroundColor: color.withOpacity(.12),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}