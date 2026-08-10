import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/widgets/empty_state.dart';
import '../../core/widgets/loading_state.dart';
import '../../models/history_model.dart';
import '../../providers/history_provider.dart';
import '../../providers/language_provider.dart';

import 'statistics_filter.dart';
import 'widgets/chart_container.dart';
import 'widgets/period_selector.dart';
import 'widgets/stat_card.dart';
import 'widgets/disease_distribution_card.dart';
import 'widgets/disease_legend.dart';
import 'widgets/disease_pie_chart.dart';
import 'widgets/weekly_scan_bar_chart.dart';
import 'widgets/scan_line_chart.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  StatisticsFilter selectedFilter = StatisticsFilter.week;

  List<HistoryModel> filterHistory(List<HistoryModel> history) {
    final now = DateTime.now();

    switch (selectedFilter) {
      case StatisticsFilter.week:
        return history.where((e) {
          return now.difference(e.createdAt).inDays < 7;
        }).toList();

      case StatisticsFilter.month:
        return history.where((e) {
          return now.difference(e.createdAt).inDays < 30;
        }).toList();

      case StatisticsFilter.year:
        return history.where((e) {
          return e.createdAt.year == now.year;
        }).toList();
    }
  }

  List<HistoryModel> previousHistory(List<HistoryModel> allHistory) {
    final now = DateTime.now();

    switch (selectedFilter) {
      case StatisticsFilter.week:
        return allHistory.where((e) {
          final diff = now.difference(e.createdAt).inDays;
          return diff >= 7 && diff < 14;
        }).toList();

      case StatisticsFilter.month:
        return allHistory.where((e) {
          final diff = now.difference(e.createdAt).inDays;
          return diff >= 30 && diff < 60;
        }).toList();

      case StatisticsFilter.year:
        return allHistory.where((e) {
          return e.createdAt.year == now.year - 1;
        }).toList();
    }
  }

  double _calculateDiseasePercent(List<HistoryModel> history, String label) {
    if (history.isEmpty) return 0;

    int totalFeces = 0;
    int specificFeces = 0;

    for (var scan in history) {
      totalFeces += scan.scan.totalDetected;
      specificFeces += scan.summary.counts[label] ?? 0;
    }

    if (totalFeces == 0) return 0;
    return (specificFeces / totalFeces) * 100;
  }

  int _countFecesByLabel(List<HistoryModel> history, String label) {
    int count = 0;
    for (var scan in history) {
      count += scan.summary.counts[label] ?? 0;
    }
    return count;
  }

  double calculateChange(int current, int previous) {
    if (previous == 0) {
      if (current == 0) return 0;
      return 100;
    }
    return ((current - previous) / previous) * 100;
  }

  double calculateDoubleChange(double current, double previous) {
    if (previous == 0) {
      if (current == 0) return 0;
      return 100;
    }
    return ((current - previous) / previous) * 100;
  }

  String getChartTitle(LanguageProvider lp) {
    switch (selectedFilter) {
      case StatisticsFilter.week:
        return lp.translate("Volume Pemindaian Mingguan", "Weekly Scan Volume");
      case StatisticsFilter.month:
        return lp.translate("Volume Pemindaian Bulanan", "Monthly Scan Volume");
      case StatisticsFilter.year:
        return lp.translate("Volume Pemindaian Tahunan", "Yearly Scan Volume");
    }
  }

  String getChartDesc(LanguageProvider lp) {
    switch (selectedFilter) {
      case StatisticsFilter.week:
        return lp.translate("Jumlah pemindaian dalam 7 hari terakhir", "Number of scans in the last 7 days");
      case StatisticsFilter.month:
        return lp.translate("Jumlah pemindaian dalam 4 minggu terakhir", "Number of scans in the last 4 weeks");
      case StatisticsFilter.year:
        return lp.translate("Jumlah pemindaian dalam 12 bulan terakhir", "Number of scans in the last 12 months");
    }
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<HistoryProvider>().loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;
    
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          lp.translate("Statistik", "Statistics"),
          style: GoogleFonts.poppins(
            fontSize: isTablet ? 32 : 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Consumer<HistoryProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const LoadingState();
          }

          if (provider.history.isEmpty) {
            return EmptyState(
              icon: Icons.bar_chart,
              title: lp.translate("Belum Ada Statistik", "No Statistics Yet"),
              subtitle: lp.translate(
                "Statistik akan muncul setelah pemindaian pertama Anda.",
                "Statistics will appear after your first scan."
              ),
            );
          }

          final filteredHistory = filterHistory(provider.history);
          final totalScans = filteredHistory.length;

          double totalAccuracy = 0;
          int predictionCount = 0;
          int infectedCount = 0;
          int healthyCount = 0;

          for (var scan in filteredHistory) {
            healthyCount += scan.summary.counts['Healthy'] ?? 0;
            for (var pred in scan.predictions) {
              totalAccuracy += pred.prediction.confidence;
              predictionCount++;
              if (pred.disease.label.toLowerCase() != 'healthy') {
                infectedCount++;
              }
            }
          }

          final avgAccuracy = predictionCount == 0 ? 0.0 : totalAccuracy / predictionCount;
          final healthyRatio = predictionCount == 0 ? 0.0 : (healthyCount / predictionCount) * 100;

          final prevHistory = previousHistory(provider.history);
          double prevTotalAccuracy = 0;
          int prevPredictionCount = 0;
          int prevHealthyCount = 0;
          int prevInfectedCount = 0;

          for (var scan in prevHistory) {
            prevHealthyCount += scan.summary.counts['Healthy'] ?? 0;
            for (var pred in scan.predictions) {
              prevTotalAccuracy += pred.prediction.confidence;
              prevPredictionCount++;
              if (pred.disease.label.toLowerCase() != 'healthy') {
                prevInfectedCount++;
              }
            }
          }

          final prevAvgAccuracy = prevPredictionCount == 0 ? 0.0 : prevTotalAccuracy / prevPredictionCount;
          final prevHealthyRatio = prevPredictionCount == 0 ? 0.0 : (prevHealthyCount / prevPredictionCount) * 100;

          final totalChange = calculateChange(totalScans, prevHistory.length);
          final accuracyChange = calculateDoubleChange(avgAccuracy, prevAvgAccuracy);
          final healthyRatioChange = calculateDoubleChange(healthyRatio, prevHealthyRatio);
          final diseaseChange = calculateChange(infectedCount, prevInfectedCount);

          String selectedLabel = lp.translate("Minggu", "Week");
          if (selectedFilter == StatisticsFilter.month) selectedLabel = lp.translate("Bulan", "Month");
          if (selectedFilter == StatisticsFilter.year) selectedLabel = lp.translate("Tahun", "Year");

          return RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? screenWidth * 0.1 : 24,
                vertical: 24,
              ),
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: PeriodSelector(
                      selected: selectedLabel,
                      onChanged: (value) {
                        setState(() {
                          if (value == lp.translate("Minggu", "Week")) {
                            selectedFilter = StatisticsFilter.week;
                          } else if (value == lp.translate("Bulan", "Month")) {
                            selectedFilter = StatisticsFilter.month;
                          } else if (value == lp.translate("Tahun", "Year")) {
                            selectedFilter = StatisticsFilter.year;
                          }
                        });
                      },
                    ),
                  ),
                ).animate().fade().slideY(begin: .1, duration: 400.ms),

                const SizedBox(height: 24),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount = constraints.maxWidth > 800 ? 4 : (constraints.maxWidth > 400 ? 2 : 1);
                    
                    // Use a dynamic aspect ratio based on width to prevent overflow
                    // Or even better, a fixed height if crossAxisCount is 1
                    final itemWidth = constraints.maxWidth / crossAxisCount;
                    double aspectRatio = 1.0;
                    if (crossAxisCount == 1) {
                       aspectRatio = itemWidth / 180; // Fixed height of 180
                    } else {
                       aspectRatio = itemWidth / 200; // Aiming for roughly 200 height
                    }
                    
                    return GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: aspectRatio.clamp(0.7, 2.0),
                      children: [
                        StatCard(
                          icon: Icons.qr_code_scanner_rounded,
                          color: Colors.green,
                          title: lp.translate("Total Scan", "Total Scans"),
                          value: totalScans,
                          change: "${totalChange >= 0 ? "+" : ""}${totalChange.toStringAsFixed(1)}%",
                        ),
                        StatCard(
                          icon: Icons.track_changes,
                          color: Colors.blue,
                          title: lp.translate("Rata-rata Akurasi", "Avg Accuracy"),
                          value: avgAccuracy,
                          isPercentage: true,
                          change: "${accuracyChange >= 0 ? "+" : ""}${accuracyChange.toStringAsFixed(1)}%",
                        ),
                        StatCard(
                          icon: Icons.favorite,
                          color: Colors.orange,
                          title: lp.translate("Rasio Sehat", "Healthy Ratio"),
                          value: healthyRatio,
                          isPercentage: true,
                          change: "${healthyRatioChange >= 0 ? "+" : ""}${healthyRatioChange.toStringAsFixed(1)}%",
                        ),
                        StatCard(
                          icon: Icons.coronavirus,
                          color: Colors.red,
                          title: lp.translate("Objek Sakit", "Sick Objects"),
                          value: infectedCount,
                          change: "${diseaseChange >= 0 ? "+" : ""}${diseaseChange.toStringAsFixed(1)}%",
                        ),
                      ],
                    );
                  }
                ).animate().fade(delay: 100.ms).slideY(begin: .15),

                const SizedBox(height: 24),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final stackVertically = constraints.maxWidth < 650;
                    
                    if (stackVertically) {
                      return Column(
                        children: [
                          DiseaseDistributionCard(
                            chart: DiseasePieChart(history: filteredHistory),
                            legend: DiseaseLegend(
                              items: [
                                LegendItem(
                                  title: lp.translateStatus("Healthy"),
                                  color: Colors.green,
                                  percent: _calculateDiseasePercent(filteredHistory, "Healthy"),
                                  count: _countFecesByLabel(filteredHistory, "Healthy"),
                                ),
                                LegendItem(
                                  title: lp.translateStatus("Coccidiosis"),
                                  color: Colors.orange,
                                  percent: _calculateDiseasePercent(filteredHistory, "Coccidiosis"),
                                  count: _countFecesByLabel(filteredHistory, "Coccidiosis"),
                                ),
                                LegendItem(
                                  title: lp.translateStatus("Salmonella"),
                                  color: Colors.red,
                                  percent: _calculateDiseasePercent(filteredHistory, "Salmonella"),
                                  count: _countFecesByLabel(filteredHistory, "Salmonella"),
                                ),
                                LegendItem(
                                  title: lp.translateStatus("Newcastle Disease"),
                                  color: Colors.deepPurple,
                                  percent: _calculateDiseasePercent(filteredHistory, "Newcastle Disease"),
                                  count: _countFecesByLabel(filteredHistory, "Newcastle Disease"),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          ChartContainer(
                            title: getChartTitle(lp),
                            subtitle: getChartDesc(lp),
                            child: WeeklyScanBarChart(
                              history: filteredHistory,
                              filter: selectedFilter,
                            ),
                          ),
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: DiseaseDistributionCard(
                            chart: DiseasePieChart(history: filteredHistory),
                            legend: DiseaseLegend(
                              items: [
                                LegendItem(
                                  title: lp.translateStatus("Healthy"),
                                  color: Colors.green,
                                  percent: _calculateDiseasePercent(filteredHistory, "Healthy"),
                                  count: _countFecesByLabel(filteredHistory, "Healthy"),
                                ),
                                LegendItem(
                                  title: lp.translateStatus("Coccidiosis"),
                                  color: Colors.orange,
                                  percent: _calculateDiseasePercent(filteredHistory, "Coccidiosis"),
                                  count: _countFecesByLabel(filteredHistory, "Coccidiosis"),
                                ),
                                LegendItem(
                                  title: lp.translateStatus("Salmonella"),
                                  color: Colors.red,
                                  percent: _calculateDiseasePercent(filteredHistory, "Salmonella"),
                                  count: _countFecesByLabel(filteredHistory, "Salmonella"),
                                ),
                                LegendItem(
                                  title: lp.translateStatus("Newcastle Disease"),
                                  color: Colors.deepPurple,
                                  percent: _calculateDiseasePercent(filteredHistory, "Newcastle Disease"),
                                  count: _countFecesByLabel(filteredHistory, "Newcastle Disease"),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: ChartContainer(
                            title: getChartTitle(lp),
                            subtitle: getChartDesc(lp),
                            child: WeeklyScanBarChart(
                              history: filteredHistory,
                              filter: selectedFilter,
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                ).animate().fade(delay: 200.ms).slideY(begin: .1),

                const SizedBox(height: 24),

                ChartContainer(
                  title: lp.translate("Tren Akurasi 30 Hari", "30-Day Accuracy Trend"),
                  subtitle: lp.translate(
                    "Grafik fluktuasi tingkat akurasi harian",
                    "Daily accuracy fluctuation chart"
                  ),
                  child: ScanLineChart(history: filteredHistory),
                ).animate().fade(delay: 400.ms).slideY(begin: .1),

                const SizedBox(height: 120),
              ],
            ),
          );
        },
      ),
    );
  }
}
