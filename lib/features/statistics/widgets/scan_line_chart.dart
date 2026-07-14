import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../models/history_model.dart';

class ScanLineChart extends StatelessWidget {
  final List<HistoryModel> history;

  const ScanLineChart({
    super.key,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final Map<String, int> dailyCount = {};

    // 7 hari terakhir
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final key = DateFormat("dd/MM").format(date);

      dailyCount[key] = 0;
    }

    // Hitung scan
    for (final item in history) {
      final key = DateFormat("dd/MM").format(item.createdAt);

      if (dailyCount.containsKey(key)) {
        dailyCount[key] = dailyCount[key]! + 1;
      }
    }

    final labels = dailyCount.keys.toList();
    final values = dailyCount.values.toList();

    final maxY = values.isEmpty
        ? 5
        : values.reduce((a, b) => a > b ? a : b) + 1;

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
            "Scan 7 Hari Terakhir",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 250,
            child: LineChart(
              LineChartData(

                minY: 0,
                maxY: maxY.toDouble(),

                gridData: FlGridData(show: true),

                borderData: FlBorderData(show: false),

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

                        if (value.toInt() >= labels.length) {
                          return const SizedBox();
                        }

                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            labels[value.toInt()],
                            style: const TextStyle(fontSize: 11),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                lineBarsData: [

                  LineChartBarData(

                    isCurved: true,

                    barWidth: 4,

                    color: const Color(0xff00C853),

                    dotData: FlDotData(show: true),

                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.green.withOpacity(.15),
                    ),

                    spots: List.generate(
                      values.length,
                          (index) => FlSpot(
                        index.toDouble(),
                        values[index].toDouble(),
                      ),
                    ),

                  ),
                ],
              ),
              duration: const Duration(milliseconds: 1400),
              curve: Curves.easeInOut,
            ),
          ),

        ],
      ),
    );
  }
}