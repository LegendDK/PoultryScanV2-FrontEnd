import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../providers/navigation_provider.dart';

class WeeklyOverview extends StatelessWidget {
  final List<int> data;

  const WeeklyOverview({
    super.key,
    required this.data,
  });

  List<String> getLast7DayLabels() {
    const names = [
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ];

    final now = DateTime.now();

    return List.generate(7, (index) {
      final day = now.subtract(Duration(days: 6 - index));
      return names[day.weekday - 1];
    });
  }

  @override
  Widget build(BuildContext context) {
    final labels = getLast7DayLabels();

    final maxValue = data.reduce((a, b) => a > b ? a : b);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Weekly Overview",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              TextButton(
                onPressed: () {
                  context.read<NavigationProvider>().changeTab(2);
                },
                child: Text(
                  "See All",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: const Color(0xff2E7D5A),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 130,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (index) {
                final value = data[index];

                final height = maxValue == 0
                    ? 8.0
                    : (value / maxValue) * 90 + 8;

                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      value.toString(),
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 4),

                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOut,
                      width: 18,
                      height: height,
                      decoration: BoxDecoration(
                        color: const Color(0xff2E7D5A),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      labels[index],
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            "${data.fold(0, (a, b) => a + b)} scans in last 7 days",
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}