import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../models/history_model.dart';

class DiseasePieChart extends StatelessWidget {
  final List<HistoryModel> history;

  const DiseasePieChart({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    final healthy = history
        .where((e) => e.label.toLowerCase() == "healthy")
        .length;

    final salmonella = history
        .where((e) => e.label.toLowerCase() == "salmonella")
        .length;

    final coccidiosis = history
        .where((e) => e.label.toLowerCase() == "coccidiosis")
        .length;

    final ncd = history
        .where((e) => e.label.toLowerCase() == "new castle disease")
        .length;

    final total = history.length;

    double percent(int value) {
      if (total == 0) return 0;
      return (value / total) * 100;
    }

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
            "Distribusi Penyakit",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 250,
            child: AnimatedScale(
              duration: const Duration(milliseconds: 500),
              scale: 1,
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    enabled: true,
                  ),
                  centerSpaceRadius: 55,
                  sectionsSpace: 3,
                  sections: [
                    PieChartSectionData(
                      value: healthy.toDouble(),
                      color: Colors.green,
                      title: "${percent(healthy).toStringAsFixed(1)}%",
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      radius: 65,
                    ),

                    PieChartSectionData(
                      value: salmonella.toDouble(),
                      color: Colors.red,
                      title: "${percent(salmonella).toStringAsFixed(1)}%",
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      radius: 65,
                    ),

                    PieChartSectionData(
                      value: coccidiosis.toDouble(),
                      color: Colors.orange,
                      title: "${percent(coccidiosis).toStringAsFixed(1)}%",
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      radius: 65,
                    ),

                    PieChartSectionData(
                      value: ncd.toDouble(),
                      color: Colors.purple,
                      title: "${percent(ncd).toStringAsFixed(1)}%",
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      radius: 65,
                    ),
                  ],
                ),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutCubic,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Column(
            children: [
              if (healthy > 0) ...[
                _percentageTile(
                  Colors.green,
                  "Healthy",
                  healthy,
                  percent(healthy),
                ),
                const SizedBox(height: 14),
              ],

              if (salmonella > 0) ...[
                _percentageTile(
                  Colors.red,
                  "Salmonella",
                  salmonella,
                  percent(salmonella),
                ),
                const SizedBox(height: 14),
              ],

              if (coccidiosis > 0) ...[
                _percentageTile(
                  Colors.orange,
                  "Coccidiosis",
                  coccidiosis,
                  percent(coccidiosis),
                ),
                const SizedBox(height: 14),
              ],

              if (ncd > 0) ...[
                _percentageTile(
                  Colors.deepPurple,
                  "NCD",
                  ncd,
                  percent(ncd),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _percentageTile(
    Color color,
    String title,
    int value,
    double percentage,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),

            Text("$value", style: const TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(width: 12),

            SizedBox(
              width: 50,
              child: Text(
                "${percentage.toStringAsFixed(1)}%",
                textAlign: TextAlign.end,
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        LinearProgressIndicator(
          value: percentage / 100,
          minHeight: 8,
          borderRadius: BorderRadius.circular(20),
          color: color,
          backgroundColor: color.withOpacity(.15),
        ),
      ],
    );
  }
}
