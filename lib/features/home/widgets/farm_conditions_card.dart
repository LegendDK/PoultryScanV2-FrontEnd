import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class FarmConditionsCard extends StatelessWidget {
  final double temperature;
  final int humidity;
  final double windSpeed;

  const FarmConditionsCard({
    super.key,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
  });

  const FarmConditionsCard.loading({super.key})
      : temperature = 0,
        humidity = 0,
        windSpeed = 0;

  @override
  Widget build(BuildContext context) {
    final bool isLoading = temperature == 0 && humidity == 0 && windSpeed == 0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Farm Conditions",
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: const Color(0xff1F2937),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _ConditionItem(
                  isLoading: isLoading,
                  background: const Color(0xffFFF7ED),
                  iconColor: const Color(0xffF97316),
                  icon: Icons.thermostat_rounded,
                  value: "${temperature.toStringAsFixed(0)}°C",
                  label: "Temp",
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _ConditionItem(
                  isLoading: isLoading,
                  background: const Color(0xffEFF6FF),
                  iconColor: const Color(0xff3B82F6),
                  icon: Icons.water_drop_outlined,
                  value: "$humidity%",
                  label: "Humidity",
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _ConditionItem(
                  isLoading: isLoading,
                  background: const Color(0xffF9FAFB),
                  iconColor: const Color(0xff6B7280),
                  icon: Icons.air,
                  value: "${windSpeed.toStringAsFixed(0)} km/h",
                  label: "Wind",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConditionItem extends StatelessWidget {
  final bool isLoading;
  final Color background;
  final Color iconColor;
  final IconData icon;
  final String value;
  final String label;

  const _ConditionItem({
    required this.isLoading,
    required this.background,
    required this.iconColor,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          height: 138,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      );
    }

    return Container(
      height: 138,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white,
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: const Color(0xff1F2937),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
