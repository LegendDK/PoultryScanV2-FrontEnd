import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/language_provider.dart';

class FarmInfoCard extends StatelessWidget {
  const FarmInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    
    String joinedDate = "Januari 2025";
    if (auth.user?.createdAt != null) {
      joinedDate = DateFormat("MMMM yyyy", lp.locale.languageCode).format(auth.user!.createdAt!);
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(isSmallScreen ? 18 : 24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff14221D) : Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: isDark ? [] : [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xff43936C).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.grid_view_rounded, color: const Color(0xff43936C), size: isSmallScreen ? 14 : 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          lp.translate("Informasi Peternakan", "Farm Information"),
                          style: GoogleFonts.poppins(
                            fontSize: isSmallScreen ? 16 : 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : const Color(0xff1F2937),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                height: isSmallScreen ? 32 : 36,
                child: TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(lp.translate("Fitur edit segera hadir", "Edit feature coming soon")), 
                        backgroundColor: const Color(0xff2E7D5A)
                      ),
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xff43936C).withOpacity(0.1),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    lp.translate("Edit", "Edit"),
                    style: GoogleFonts.poppins(
                      color: const Color(0xff43936C),
                      fontWeight: FontWeight.bold,
                      fontSize: isSmallScreen ? 12 : 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 280) {
                // Stack vertically if very narrow
                return Column(
                  children: [
                    _buildInfoItem(context, Icons.location_on_outlined, lp.translate("Lokasi", "Location"), "Bandung, Indonesia"),
                    const SizedBox(height: 20),
                    _buildInfoItem(context, Icons.home_work_outlined, lp.translate("Jenis Kandang", "Cage Type"), "Broiler"),
                    const SizedBox(height: 20),
                    _buildInfoItem(context, Icons.pets_outlined, lp.translate("Jenis Ayam", "Chicken Type"), "Broiler (Cobb 500)"),
                    const SizedBox(height: 20),
                    _buildInfoItem(context, Icons.verified_user_outlined, lp.translate("Biosekuriti", "Biosecurity"), lp.translate("Tinggi", "High")),
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _buildInfoItem(context, Icons.location_on_outlined, lp.translate("Lokasi", "Location"), "Bandung, Indonesia"),
                        const SizedBox(height: 20),
                        _buildInfoItem(context, Icons.calendar_today_outlined, lp.translate("Berdiri Sejak", "Established"), "Januari 2025"),
                        const SizedBox(height: 20),
                        _buildInfoItem(context, Icons.people_outline_rounded, lp.translate("Bergabung", "Joined"), joinedDate),
                        const SizedBox(height: 20),
                        _buildInfoItem(context, Icons.water_drop_outlined, lp.translate("Sumber Air", "Water Source"), lp.translate("Air Sumur", "Well Water")),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [
                        _buildInfoItem(context, Icons.home_work_outlined, lp.translate("Jenis Kandang", "Cage Type"), "Broiler"),
                        const SizedBox(height: 20),
                        _buildInfoItem(context, Icons.pets_outlined, lp.translate("Jenis Ayam", "Chicken Type"), "Broiler (Cobb 500)"),
                        const SizedBox(height: 20),
                        _buildInfoItem(context, Icons.thermostat_rounded, lp.translate("Suhu Rata-rata", "Avg. Temp"), "28 - 32 °C"),
                        const SizedBox(height: 20),
                        _buildInfoItem(context, Icons.verified_user_outlined, lp.translate("Biosekuriti", "Biosecurity"), lp.translate("Tinggi", "High")),
                      ],
                    ),
                  ),
                ],
              );
            }
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, IconData icon, String label, String value) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xffF9FAFB),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xff43936C), size: isSmallScreen ? 14 : 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: isDark ? Colors.white38 : Colors.grey[500],
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: isSmallScreen ? 11 : 13,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white70 : const Color(0xff1F2937),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
