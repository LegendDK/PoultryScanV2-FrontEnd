import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../models/history_model.dart';

class DiseaseBarChart extends StatelessWidget {
  final List<HistoryModel> history;

  const DiseaseBarChart({super.key, required this.history});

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

    final maxValue = [
      healthy,
      salmonella,
      coccidiosis,
      ncd,
    ].reduce((a, b) => a > b ? a : b);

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
            "Jumlah Penyakit",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 260,
            child: AnimatedScale(
              scale: 1,
              duration: const Duration(milliseconds: 500),

              child: BarChart(
                BarChartData(
                  barTouchData: BarTouchData(
                    enabled: true,

                    touchTooltipData: BarTouchTooltipData(
                      tooltipBorderRadius: BorderRadius.circular(12),

                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final labels = [
                          "Healthy",
                          "Salmonella",
                          "Coccidiosis",
                          "NCD",
                        ];

                        return BarTooltipItem(
                          "${labels[group.x]}\n${rod.toY.toInt()} Scan",
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                  maxY: (maxValue + 2).toDouble(),

                  borderData: FlBorderData(show: false),

                  gridData: FlGridData(show: true),

                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(),

                    rightTitles: const AxisTitles(),

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,

                        getTitlesWidget: (value, meta) {
                          switch (value.toInt()) {
                            case 0:
                              return const Text("Healthy");

                            case 1:
                              return const Text("Salmon");

                            case 2:
                              return const Text("Cocci");

                            case 3:
                              return const Text("NCD");
                          }

                          return const SizedBox();
                        },
                      ),
                    ),
                  ),

                  barGroups: [
                    _bar(0, healthy, Colors.green),

                    _bar(1, salmonella, Colors.red),

                    _bar(2, coccidiosis, Colors.orange),

                    _bar(3, ncd, Colors.purple),
                  ],
                ),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutBack,
              ),
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _bar(int x, int value, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value.toDouble(),
          color: color,
          width: 28,
          borderRadius: BorderRadius.circular(8),
        ),
      ],
    );
  }
}
