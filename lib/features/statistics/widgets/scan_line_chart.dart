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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    final Map<String, List<double>> dailyAcuracies = {};

    for (int i = 29; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      dailyAcuracies[DateFormat("dd/MM").format(date)] = [];
    }

    for (final item in history) {
      final key = DateFormat("dd/MM").format(item.createdAt);
      if (dailyAcuracies.containsKey(key) && item.predictions.isNotEmpty) {
        final double scanAvgConfidence = item.predictions
                .map((e) => e.prediction.confidence)
                .reduce((a, b) => a + b) /
            item.predictions.length;
        dailyAcuracies[key]!.add(scanAvgConfidence);
      }
    }

    final labels = dailyAcuracies.keys.toList();
    final List<double> avgAcuracies = dailyAcuracies.values.map((list) {
      if (list.isEmpty) return 0.0;
      return list.reduce((a, b) => a + b) / list.length;
    }).toList();

    return SizedBox(
      height: screenWidth < 360 ? 220 : 280,
      child: LineChart(
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutQuart,
        LineChartData(
          minX: 0,
          maxX: (labels.length - 1).toDouble(),
          minY: 0,
          maxY: 100,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: 20,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: isDark ? Colors.white10 : Colors.grey.shade200,
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 25,
                reservedSize: 35,
                getTitlesWidget: (value, meta) {
                  return Text(
                    "${value.toInt()}%",
                    style: TextStyle(
                      fontSize: 9,
                      color: isDark ? Colors.white38 : Colors.grey,
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final int index = value.toInt();
                  
                  bool showLabel = index % (screenWidth < 360 ? 10 : 5) == 0 || index == labels.length - 1;
                  
                  if (!showLabel || index < 0 || index >= labels.length) {
                    return const SizedBox();
                  }

                  return SideTitleWidget(
                    meta: meta,
                    space: 8,
                    child: Text(
                      labels[index],
                      style: TextStyle(
                        fontSize: 9,
                        color: isDark ? Colors.white38 : Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (touchedSpot) => const Color(0xff2E7D5A),
              tooltipBorderRadius: BorderRadius.circular(8),
              getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                return touchedBarSpots.map((barSpot) {
                  return LineTooltipItem(
                    "${labels[barSpot.x.toInt()]}\n${barSpot.y.toStringAsFixed(1)}%",
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  );
                }).toList();
              },
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              barWidth: 2,
              color: const Color(0xff2E7D5A),
              isStrokeCapRound: true,
              spots: List.generate(
                avgAcuracies.length,
                (index) => FlSpot(
                  index.toDouble(),
                  avgAcuracies[index],
                ),
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xff2E7D5A).withOpacity(isDark ? 0.2 : 0.35),
                    const Color(0xff2E7D5A).withOpacity(0.01),
                  ],
                ),
              ),
              dotData: const FlDotData(show: false),
            ),
          ],
        ),
      ),
    );
  }
}
