import 'package:flutter/material.dart';

import '../../../models/history_model.dart';

class SummaryCard extends StatelessWidget {
  final List<HistoryModel> history;

  const SummaryCard({
    super.key,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    final total = history.length;

    final healthy = history
        .where((e) => e.label.toLowerCase() == "healthy")
        .length;

    final salmonella = history
        .where((e) => e.label.toLowerCase() == "salmonella")
        .length;

    final coccidiosis = history
        .where((e) => e.label.toLowerCase() == "coccidiosis")
        .length;

    final newCastleDisease = history
        .where((e) => e.label.toLowerCase() == "new castle disease")
        .length;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xff00C853),
        borderRadius: BorderRadius.circular(22),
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
            "Total Scan",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 8),

          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: total),
            duration: const Duration(milliseconds: 1200),
            builder: (context, value, child) {
              return Text(
                value.toString(),
                style: const TextStyle(
                  fontSize: 42,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          Row(
            children: [

              Expanded(
                child: _buildItem(
                  "Healthy",
                  healthy,
                  Colors.green,
                ),
              ),

              Expanded(
                child: _buildItem(
                  "Salmonella",
                  salmonella,
                  Colors.red,
                ),
              ),

              Expanded(
                child: _buildItem(
                  "Coccidiosis",
                  coccidiosis,
                  Colors.orange,
                ),
              ),

              Expanded(
                child: _buildItem(
                  "NCD",
                  newCastleDisease,
                  Colors.purple,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItem(
      String title,
      int value,
      Color color,
      ) {
    return Column(
      children: [

        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),

        const SizedBox(height: 8),

        TweenAnimationBuilder<int>(
          tween: IntTween(begin: 0, end: value),
          duration: const Duration(milliseconds: 900),
          builder: (context, number, child) {
            return Text(
              number.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            );
          },
        ),

        const SizedBox(height: 4),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),

      ],
    );
  }
}