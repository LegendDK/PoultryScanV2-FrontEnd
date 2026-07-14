import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeeklyOverview extends StatelessWidget {
  final List<int> data;

  const WeeklyOverview({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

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
          Text(
            "Weekly Overview",

            style: GoogleFonts.poppins(
              fontSize: 20,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 120,

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: List.generate(7, (index) {
                final value = data[index];

                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),

                      width: 18,

                      height: value == 0 ? 5 : value * 8,

                      decoration: BoxDecoration(
                        color: const Color(0xff2E7D5A),

                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      days[index],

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

          const SizedBox(height: 20),

          Text(
            "${data.reduce((a, b) => a + b)} scans this week",

            style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
