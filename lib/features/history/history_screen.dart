import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../models/history_model.dart';
import '../../providers/history_provider.dart';
import '../../providers/language_provider.dart';
import 'widgets/history/history_appbar.dart';
import 'widgets/history/history_empty.dart';
import 'widgets/history/history_filter_chip.dart';
import 'widgets/history/history_loading.dart';
import 'widgets/history/history_search_bar.dart';
import 'widgets/history/history_section.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final searchController = TextEditingController();
  String? selectedFilter;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<HistoryProvider>().loadHistory();
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    
    final filters = [
      lp.translate("Semua", "All"),
      lp.translate("Sehat", "Healthy"),
      lp.translate("Salmonella", "Salmonella"),
      lp.translate("Newcastle Disease", "Newcastle Disease"),
      lp.translate("Coccidiosis", "Coccidiosis"),
    ];

    if (selectedFilter == null || !filters.contains(selectedFilter)) {
      selectedFilter = filters[0];
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: const HistoryAppBar(),
      body: SlidableAutoCloseBehavior(
        child: Consumer<HistoryProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const HistoryLoading();
            }

            if (provider.history.isEmpty) {
               return const HistoryEmpty(isAll: true);
            }

            List<HistoryModel> filteredHistory = provider.history;
            bool isSearching = searchController.text.isNotEmpty;
            
            if (isSearching) {
              filteredHistory = filteredHistory.where((item) {
                return item.summary.dominant
                    .toLowerCase()
                    .contains(searchController.text.toLowerCase());
              }).toList();
            }

            bool isAll = selectedFilter == filters[0];

            // If not "All", apply disease filter
            if (!isAll) {
              filteredHistory = filteredHistory.where((item) {
                final label = item.summary.dominant.toLowerCase();
                if (selectedFilter == lp.translate("Sehat", "Healthy")) return label.contains("healthy");
                if (selectedFilter == lp.translate("Salmonella", "Salmonella")) return label.contains("salmonella");
                if (selectedFilter == lp.translate("Newcastle Disease", "Newcastle Disease")) return label.contains("newcastle");
                if (selectedFilter == lp.translate("Coccidiosis", "Coccidiosis")) return label.contains("cocci");
                return true;
              }).toList();
            }

            return RefreshIndicator(
              onRefresh: provider.refresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 800),
                      child: Column(
                        children: [
                          HistorySearchBar(
                            controller: searchController,
                            onChanged: (_) {
                              setState(() {});
                            },
                          ).animate().fade(duration: 400.ms).slideY(begin: .3, curve: Curves.easeOutBack),
                          HistoryFilterChip(
                            filters: filters,
                            selected: selectedFilter!,
                            onSelected: (value) {
                              setState(() {
                                selectedFilter = value;
                              });
                            },
                          ).animate(delay: 150.ms).fade(duration: 400.ms).slideY(begin: .5, curve: Curves.easeOutBack),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 12),

                  if (filteredHistory.isEmpty)
                    HistoryEmpty(
                      isAll: isAll,
                      category: isAll ? null : selectedFilter,
                    ).animate(delay: 300.ms).fade()
                  else if (isAll)
                    // TAB SEMUA: Group by Date (Hari Ini, Kemarin, dsb)
                    ...provider.groupHistory(filteredHistory).entries.map((entry) {
                      return HistorySection(
                        title: entry.key,
                        histories: entry.value,
                      );
                    })
                  else
                    // TAB SPESIFIK: Show all matching data under the category title
                    _buildSpecificCategorySection(selectedFilter!, filteredHistory, lp),
                  
                  const SizedBox(height: 120),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSpecificCategorySection(String filterName, List<HistoryModel> items, LanguageProvider lp) {
    String displayTitle = filterName;
    if (filterName.toLowerCase() == "healthy" || filterName == lp.translate("Sehat", "Healthy")) {
       displayTitle = lp.translate("Riwayat Kondisi Sehat", "Healthy Condition History");
    }

    return HistorySection(
      title: displayTitle,
      histories: items,
    );
  }
}
