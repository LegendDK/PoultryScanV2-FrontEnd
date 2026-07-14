import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../../providers/history_provider.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/loading_state.dart';
import '../../models/history_model.dart';
import 'history_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class HistoryColor {
  static Color getColor(String label) {
    switch (label.toLowerCase()) {
      case "healthy":
        return Colors.green;

      case "salmonella":
        return Colors.red;

      case "coccidiosis":
        return Colors.orange;

      default:
        return Colors.deepPurple;
    }
  }

  static IconData getIcon(String label) {
    switch (label.toLowerCase()) {
      case "healthy":
        return Icons.check_circle;

      case "salmonella":
      case "coccidiosis":
        return Icons.warning_amber_rounded;

      default:
        return Icons.info_outline;
    }
  }
}

enum HistoryFilter {
  all,
  healthy,
  disease,
}

class _HistoryScreenState extends State<HistoryScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = "";

  HistoryFilter selectedFilter = HistoryFilter.all;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<HistoryProvider>().loadHistory();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<HistoryModel> filterHistory(List<HistoryModel> history) {

    List<HistoryModel> filtered = history;

    // Filter berdasarkan chip
    switch (selectedFilter) {

      case HistoryFilter.healthy:
        filtered = filtered.where(
              (e) => e.label.toLowerCase() == "healthy",
        ).toList();
        break;

      case HistoryFilter.disease:
        filtered = filtered.where(
              (e) => e.label.toLowerCase() != "healthy",
        ).toList();
        break;

      case HistoryFilter.all:
        break;
    }

    // Search
    if (searchQuery.isNotEmpty) {

      filtered = filtered.where((item) {

        final query = searchQuery.toLowerCase();

        return item.label.toLowerCase().contains(query) ||
            item.address.toLowerCase().contains(query);

      }).toList();

    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F4F3),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: const Text(
          "History",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Consumer<HistoryProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const LoadingState();
          }

          if (provider.history.isEmpty) {
            return EmptyState(
              icon: Icons.history,
              title: "No Scan History",
              subtitle:
                  "Start scanning your poultry to build your scan history.",
              buttonText: "Scan Now",
              onPressed: () {
                Navigator.pop(context);
              },
            );
          }

          final filteredHistory = filterHistory(provider.history);

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: "Search history...",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              searchController.clear();

                              setState(() {
                                searchQuery = "";
                              });
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 8,
                  children: [

                    _buildChip(
                      "All",
                      HistoryFilter.all,
                    ),

                    _buildChip(
                      "Healthy",
                      HistoryFilter.healthy,
                    ),

                    _buildChip(
                      "Disease",
                      HistoryFilter.disease,
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: filteredHistory.isEmpty
                    ? EmptyState(
                        icon: Icons.search_off,
                        title: "No Result",
                        subtitle: "No scan matches your search.",
                      )
                    : RefreshIndicator(
                        onRefresh: provider.loadHistory,
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          itemCount: filteredHistory.length,
                          itemBuilder: (context, index) {
                            final history = filteredHistory[index];

                            final color = HistoryColor.getColor(history.label);
                            final icon = HistoryColor.getIcon(history.label);

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 8,
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(18),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          HistoryDetailScreen(history: history),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(.05),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 54,
                                        height: 54,
                                        decoration: BoxDecoration(
                                          color: color.withOpacity(.12),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          icon,
                                          color: color,
                                          size: 30,
                                        ),
                                      ),

                                      const SizedBox(width: 16),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              history.label,
                                              style: const TextStyle(
                                                fontSize: 17,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            Text(
                                              history.severity,
                                              style: TextStyle(
                                                color: color,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),

                                            const SizedBox(height: 6),

                                            Text(
                                              DateFormat(
                                                'dd MMM yyyy • HH:mm',
                                              ).format(history.createdAt),
                                              style: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: 13,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 18,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
  
  Widget _buildChip(
      String text,
      HistoryFilter filter,
      ) {

    final selected = selectedFilter == filter;

    return ChoiceChip(

      label: Text(text),

      selected: selected,

      selectedColor: const Color(0xff00C853),

      labelStyle: TextStyle(
        color: selected
            ? Colors.white
            : Colors.black,
        fontWeight: FontWeight.w600,
      ),

      onSelected: (_) {

        setState(() {

          selectedFilter = filter;

        });

      },
    );
  }
}

