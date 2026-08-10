import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../models/history_model.dart';
import '../statistics_filter.dart';

class WeeklyScanBarChart extends StatelessWidget {
  final List<HistoryModel> history;
  final StatisticsFilter filter;

  const WeeklyScanBarChart({
    super.key,
    required this.history,
    required this.filter,
  });

  List<int> _generateChartData() {
    switch (filter) {
      case StatisticsFilter.week:
        return _weeklyData();

      case StatisticsFilter.month:
        return _monthlyData();

      case StatisticsFilter.year:
        return _yearlyData();
    }
  }

  List<int> _weeklyData() {
    final now = DateTime.now();

    final data = List.filled(7, 0);

    for (final item in history) {
      final diff = now.difference(item.createdAt).inDays;

      if (diff >= 0 && diff < 7) {
        data[6 - diff]++;
      }
    }

    return data;
  }

  List<int> _monthlyData() {
    final now = DateTime.now();

    final data = List.filled(4, 0);

    for (final item in history) {
      if (item.createdAt.month == now.month &&
          item.createdAt.year == now.year) {
        final week = ((item.createdAt.day - 1) ~/ 7);

        if (week < 4) {
          data[week]++;
        }
      }
    }

    return data;
  }

  List<int> _yearlyData() {
    final now = DateTime.now();

    final data = List.filled(12, 0);

    for (final item in history) {
      if (item.createdAt.year == now.year) {
        data[item.createdAt.month - 1]++;
      }
    }

    return data;
  }

  @override
  Widget build(BuildContext context) {
    final chartData = _generateChartData();
    final maxData = chartData.isEmpty ? 0 : chartData.reduce((a, b) => a > b ? a : b);
    final maxY = (maxData + 2).toDouble();
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      height: screenWidth < 360 ? 220 : 280,
      child: BarChart(
        BarChartData(
          maxY: maxY,
          alignment: BarChartAlignment.spaceAround,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: (maxY / 4).clamp(1.0, 100.0),
            getDrawingHorizontalLine: (_) {
              return FlLine(
                color: Colors.grey.shade200,
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: const AxisTitles(),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: _bottomTitle,
                reservedSize: 32,
              ),
            ),
          ),
          barGroups: List.generate(
            chartData.length,
            (i) => _bar(
              i,
              chartData[i],
              screenWidth < 360,
            ),
          ),
        ),
      ),
    );
  }

  Widget _bottomTitle(
    double value,
    TitleMeta meta,
  ) {
    late final List<String> labels;

    switch (filter) {
      case StatisticsFilter.week:
        labels = ["Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min"];
        break;
      case StatisticsFilter.month:
        labels = ["W1", "W2", "W3", "W4"];
        break;
      case StatisticsFilter.year:
        labels = ["Jan", "Feb", "Mar", "Apr", "Mei", "Jun", "Jul", "Agu", "Sep", "Okt", "Nov", "Des"];
        break;
    }

    if (value.toInt() < 0 || value.toInt() >= labels.length) {
      return const SizedBox();
    }

    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text(
        labels[value.toInt()],
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 10,
        ),
      ),
    );
  }

  BarChartGroupData _bar(
    int x,
    int value,
    bool isSmall,
  ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value.toDouble(),
          width: isSmall ? 12 : 18,
          borderRadius: BorderRadius.circular(isSmall ? 8 : 12),
          gradient: const LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Color(0xff2E7D5A),
              Color(0xff7AD7A5),
            ],
          ),
        ),
      ],
    );
  }
}
