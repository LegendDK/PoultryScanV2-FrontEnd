import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/widgets/empty_state.dart';
import '../../core/widgets/loading_state.dart';
import '../../models/history_model.dart';
import '../../providers/history_provider.dart';
import 'widgets/summary_card.dart';
import 'widgets/disease_pie_chart.dart';
import 'widgets/disease_bar_chart.dart';
import 'widgets/insight_card.dart';
import 'widgets/scan_line_chart.dart';

enum StatisticsFilter { today, week, month, all }

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  StatisticsFilter selectedFilter = StatisticsFilter.all;

  List<HistoryModel> filterHistory(List<HistoryModel> history) {
    final now = DateTime.now();

    switch (selectedFilter) {
      case StatisticsFilter.today:
        return history.where((item) {
          return item.createdAt.year == now.year &&
              item.createdAt.month == now.month &&
              item.createdAt.day == now.day;
        }).toList();

      case StatisticsFilter.week:
        return history.where((item) {
          return now.difference(item.createdAt).inDays < 7;
        }).toList();

      case StatisticsFilter.month:
        return history.where((item) {
          return now.difference(item.createdAt).inDays < 30;
        }).toList();

      case StatisticsFilter.all:
        return history;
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
    return Scaffold(
      backgroundColor: const Color(0xffF2F4F3),

      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          "Statistik",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Consumer<HistoryProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const LoadingState();
          }

          if (provider.history.isEmpty) {
            return const Center(child: Text("Belum ada data statistik"));
          }

          final history = filterHistory(provider.history);

          if (history.isEmpty) {
            return EmptyState(
              icon: Icons.bar_chart,
              title: "No Statistics",
              subtitle: "Statistics will appear after your first scan.",
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await context.read<HistoryProvider>().refresh();
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Wrap(
                    spacing: 8,
                    children: [
                      _buildChip("Hari Ini", StatisticsFilter.today),

                      _buildChip("7 Hari", StatisticsFilter.week),

                      _buildChip("30 Hari", StatisticsFilter.month),

                      _buildChip("Semua", StatisticsFilter.all),
                    ],
                  ),

                  const SizedBox(height: 20),

                  SummaryCard(history: history)
                      .animate()
                      .fade(duration: 500.ms)
                      .slideY(begin: .2)
                      .scale(begin: const Offset(.95, .95)),

                  const SizedBox(height: 20),

                  DiseasePieChart(
                    history: history,
                  ).animate(delay: 200.ms).fade().slideY(begin: .3),

                  const SizedBox(height: 20),

                  DiseaseBarChart(
                    history: history,
                  ).animate(delay: 400.ms).fade().slideY(begin: .3),

                  const SizedBox(height: 20),

                  ScanLineChart(
                    history: history,
                  ).animate(delay: 600.ms).fade().slideY(begin: .3),

                  const SizedBox(height: 20),

                  InsightCard(
                    history: history,
                  ).animate(delay: 800.ms).fade().slideY(begin: .3),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildChip(String text, StatisticsFilter filter) {
    final selected = selectedFilter == filter;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      child: ChoiceChip(
        label: Text(text),
        selected: selected,
        selectedColor: const Color(0xff00C853),
        labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
        onSelected: (_) {
          setState(() {
            selectedFilter = filter;
          });
        },
      ),
    );
  }
}
