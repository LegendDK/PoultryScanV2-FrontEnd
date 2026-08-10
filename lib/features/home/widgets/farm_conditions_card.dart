import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../providers/language_provider.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: EdgeInsets.all(isSmallScreen ? 18 : 22),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: isDark ? [] : [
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
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              lp.translate("Kondisi Peternakan", "Farm Conditions"),
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _ConditionItem(
                  isLoading: isLoading,
                  background: isDark ? Colors.orange.withOpacity(0.05) : const Color(0xffFFF7ED),
                  iconColor: const Color(0xffF97316),
                  icon: Icons.thermostat_rounded,
                  value: "${temperature.toStringAsFixed(0)}°C",
                  label: lp.translate("Suhu", "Temp"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ConditionItem(
                  isLoading: isLoading,
                  background: isDark ? Colors.blue.withOpacity(0.05) : const Color(0xffEFF6FF),
                  iconColor: const Color(0xff3B82F6),
                  icon: Icons.water_drop_outlined,
                  value: "$humidity%",
                  label: lp.translate("Lembap", "Humidity"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ConditionItem(
                  isLoading: isLoading,
                  background: isDark ? Colors.grey.withOpacity(0.05) : const Color(0xffF9FAFB),
                  iconColor: const Color(0xff6B7280),
                  icon: Icons.air,
                  value: "${windSpeed.toStringAsFixed(0)} ${lp.isEnglish ? 'km/h' : 'km/j'}",
                  label: lp.translate("Angin", "Wind"),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    if (isLoading) {
      return Shimmer.fromColors(
        baseColor: isDark ? Colors.white10 : Colors.grey[300]!,
        highlightColor: isDark ? Colors.white24 : Colors.grey[100]!,
        child: Container(
          height: isSmallScreen ? 110 : 130, // Adjusted height
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      );
    }

    return Container(
      // Removed fixed height, use padding and constraints instead
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: isSmallScreen ? 18 : 22,
            backgroundColor: isDark ? Colors.black26 : Colors.white,
            child: Icon(
              icon,
              color: iconColor,
              size: isSmallScreen ? 18 : 22,
            ),
          ),
          SizedBox(height: isSmallScreen ? 8 : 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                value,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: isSmallScreen ? 18 : 22,
                ),
              ),
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: isSmallScreen ? 10 : 14,
                  color: isDark ? Colors.white60 : Colors.grey.shade600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
