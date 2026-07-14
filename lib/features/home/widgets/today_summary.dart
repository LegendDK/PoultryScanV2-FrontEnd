import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class TodaySummary extends StatelessWidget {
  final int total;
  final int healthy;
  final int disease;

  const TodaySummary({
    super.key,
    required this.total,
    required this.healthy,
    required this.disease,
  });

  @override
  Widget build(BuildContext context) {
    final date = DateFormat("d MMM").format(DateTime.now());

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),

      padding: const EdgeInsets.all(20),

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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Today's Summary",

                style: GoogleFonts.poppins(
                  fontSize: 20,

                  fontWeight: FontWeight.bold,
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,

                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xffE8F5EE),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  date,

                  style: GoogleFonts.poppins(
                    color: const Color(0xff2E7D5A),

                    fontWeight: FontWeight.w600,

                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _Item(
                  icon: Icons.center_focus_weak,

                  value: total.toString(),

                  title: "Total Scan",

                  color: const Color(0xffEAF5EF),

                  iconColor: const Color(0xff2E7D5A),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _Item(
                  icon: Icons.check_circle_outline,

                  value: healthy.toString(),

                  title: "Healthy",

                  color: const Color(0xffE8FFF1),

                  iconColor: Colors.green,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _Item(
                  icon: Icons.warning_amber_rounded,

                  value: disease.toString(),

                  title: "Disease",

                  color: const Color(0xffffeeee),

                  iconColor: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final IconData icon;

  final String value;

  final String title;

  final Color color;

  final Color iconColor;

  const _Item({
    required this.icon,

    required this.value,

    required this.title,

    required this.color,

    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),

      decoration: BoxDecoration(
        color: color,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),

            decoration: const BoxDecoration(
              color: Colors.white,

              shape: BoxShape.circle,
            ),

            child: Icon(icon, color: iconColor, size: 22),
          ),

          const SizedBox(height: 10),

          Text(
            value,

            style: GoogleFonts.poppins(
              fontSize: 22,

              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            title,

            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
