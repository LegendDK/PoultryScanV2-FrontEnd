import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/history_model.dart';
import '../../providers/history_provider.dart';
import 'widgets/history_appbar.dart';
import 'widgets/history_empty.dart';
import 'widgets/history_filter_chip.dart';
import 'widgets/history_loading.dart';
import 'widgets/history_search_bar.dart';
import 'widgets/history_section.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() =>
      _HistoryScreenState();
}

class _HistoryScreenState
    extends State<HistoryScreen> {

  final searchController =
  TextEditingController();

  String selectedFilter = "All";

  final filters = [
    "All",
    "Healthy",
    "Salmonella",
    "New Castle Disease",
    "Coccidiosis",
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: const HistoryAppBar(),

      body: Consumer<HistoryProvider>(
        builder: (context, provider, _) {

          if (provider.isLoading) {
            return const HistoryLoading();
          }

          if (provider.history.isEmpty) {
            return const HistoryEmpty();
          }

          List<HistoryModel> filteredHistory = provider.history;

// Search
          if (searchController.text.isNotEmpty) {
            filteredHistory = filteredHistory.where((item) {
              return item.label
                  .toLowerCase()
                  .contains(searchController.text.toLowerCase());
            }).toList();
          }

// Filter
          if (selectedFilter != "All") {
            filteredHistory = filteredHistory.where((item) {
              return item.label == selectedFilter;
            }).toList();
          }

          final grouped =
          provider.groupHistory(filteredHistory);

          return RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [

                HistorySearchBar(
                  controller: searchController,
                  onChanged: (_) {
                    setState(() {});
                  },
                ),

                HistoryFilterChip(
                  filters: filters,
                  selected: selectedFilter,
                  onSelected: (value) {
                    setState(() {
                      selectedFilter = value;
                    });
                  },
                ),

                const SizedBox(height: 12),

                ...grouped.entries.map(
                      (section) => HistorySection(
                    title: section.key,
                    histories: section.value,
                  ),
                ),

                const SizedBox(height: 120),

              ],
            ),
          );
        },
      ),
    );
  }
}