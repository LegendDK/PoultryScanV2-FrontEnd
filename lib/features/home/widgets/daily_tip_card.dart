import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../providers/language_provider.dart';

class DailyTipCard extends StatelessWidget {
  const DailyTipCard({super.key});

  static const List<Map<String, String>> tips = [
    {
      "id": "Ensure good ventilation to reduce heat stress inside the cage.",
      "en": "Ensure good ventilation to reduce heat stress inside the cage."
    },
    {
      "id": "Selalu sediakan air minum bersih untuk ayam-ayam Anda.",
      "en": "Always provide clean drinking water for your chickens."
    },
    {
      "id": "Bersihkan kotoran setiap hari untuk mengurangi bakteri dan parasit.",
      "en": "Clean droppings every day to reduce bacteria and parasites."
    },
    {
      "id": "Amati perilaku ayam setiap hari untuk mendeteksi penyakit lebih dini.",
      "en": "Observe chicken behavior daily to detect diseases earlier."
    },
    {
      "id": "Disinfeksi kandang secara rutin untuk mencegah penularan virus.",
      "en": "Disinfect the coop regularly to prevent virus transmission."
    },
    {
      "id": "Pisahkan ayam yang sakit segera untuk mencegah wabah.",
      "en": "Separate sick chickens immediately to prevent an outbreak."
    },
    {
      "id": "Jaga kelembapan ideal antara 50%–70% di dalam kandang.",
      "en": "Maintain ideal humidity between 50%–70% inside the coop."
    },
    {
      "id": "Berikan nutrisi seimbang untuk meningkatkan kekebalan tubuh.",
      "en": "Provide balanced nutrition to boost immunity."
    },
    {
      "id": "Vaksinasi ayam sesuai dengan jadwal yang direkomendasikan.",
      "en": "Vaccinate chickens according to the recommended schedule."
    },
    {
      "id": "Simpan stok pakan di tempat kering dan terlindung dari hewan pengerat.",
      "en": "Store feed stock in a dry place protected from rodents."
    },
  ];

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final today = DateTime.now();
    final random = Random(today.year + today.month + today.day);
    final tipMap = tips[random.nextInt(tips.length)];
    final tip = lp.translate(tipMap["id"]!, tipMap["en"]!);
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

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
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: isSmallScreen ? 38 : 46,
                height: isSmallScreen ? 38 : 46,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xffE9F8EF),
                  borderRadius: BorderRadius.circular(23),
                ),
                child: Icon(
                  Icons.lightbulb_outline,
                  color: const Color(0xff2E7D5A),
                  size: isSmallScreen ? 20 : 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    lp.translate("TIPS HARIAN", "DAILY TIPS"),
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff2E7D5A),
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            tip,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 14 : 16,
              height: 1.6,
              color: isDark ? Colors.white70 : const Color(0xff4B5563),
            ),
          ),
        ],
      ),
    );
  }
}
