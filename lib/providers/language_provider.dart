import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('id');
  
  LanguageProvider() {
    _initIntl();
    _loadFromPrefs();
  }

  Future<void> _initIntl() async {
    await initializeDateFormatting('id', null);
    await initializeDateFormatting('en', null);
    notifyListeners();
  }

  Locale get locale => _locale;
  bool get isEnglish => _locale.languageCode == 'en';

  void setLanguage(String languageCode) async {
    _locale = Locale(languageCode);
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', languageCode);
  }

  void _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('language_code') ?? 'id';
    _locale = Locale(code);
    notifyListeners();
  }

  String translate(String idText, String enText) {
    return isEnglish ? enText : idText;
  }

  String translateStatus(String status) {
    if (!isEnglish) return status;
    switch (status.toLowerCase()) {
      case 'healthy': case 'sehat': return 'Healthy';
      case 'warning': case 'peringatan': return 'Warning';
      case 'critical': case 'kritis': return 'Critical';
      case 'coccidiosis': case 'koksidiosis': return 'Coccidiosis';
      case 'salmonella': case 'salmonela': return 'Salmonella';
      case 'newcastle disease': case 'tetelo': return 'Newcastle Disease';
      case 'low': case 'rendah': return 'Low';
      case 'moderate': case 'sedang': return 'Moderate';
      case 'high': case 'tinggi': return 'High';
      default: return status;
    }
  }

  // Translation for Dynamic Backend Data
  String translateDynamic(String text) {
    if (!isEnglish) return text;
    
    final Map<String, String> mappings = {
      // Overall Assessments
      "Mayoritas kotoran ayam dalam kondisi normal.": "The majority of chicken droppings are in normal condition.",
      "Kotoran terlihat sehat dengan warna dan tekstur normal.": "Droppings look healthy with normal color and texture.",
      "Beberapa kotoran menunjukkan tanda infeksi.": "Some droppings show signs of infection.",
      "Terdeteksi indikasi penyakit pada kotoran ayam.": "Disease indications detected in chicken droppings.",
      
      // Disease Descriptions
      "Indikasi infeksi bakteri Salmonella terdeteksi.": "Indications of Salmonella bacterial infection detected.",
      "Terdapat tanda-anda penyakit Coccidiosis.": "There are signs of Coccidiosis disease.",
      "Terdapat indikasi penyakit Newcastle Disease (Tetelo).": "Indications of Newcastle Disease (Tetelo) detected.",
      "Kotoran tampak encer dan berwarna putih kehijauan.": "Droppings appear watery and greenish-white in color.",
      "Kotoran berdarah atau berwarna coklat kemerahan.": "Bloody or reddish-brown droppings.",

      // Recommendations
      "Berikan air minum bersih.": "Provide clean drinking water.",
      "Lakukan isolasi pada ayam yang sakit.": "Isolate the sick chickens.",
      "Berikan antibiotik sesuai saran dokter hewan.": "Give antibiotics as advised by a veterinarian.",
      "Bersihkan kandang secara menyeluruh.": "Clean the coop thoroughly.",
      "Tingkatkan biosekuriti kandang.": "Improve coop biosecurity.",
      "Berikan multivitamin untuk meningkatkan imun.": "Provide multivitamins to boost immunity.",
      "Segera hubungi dokter hewan terdekat.": "Contact a veterinarian immediately.",
      "Lakukan vaksinasi ulang jika diperlukan.": "Re-vaccinate if necessary.",
    };

    return mappings[text] ?? text;
  }
}
