import 'package:flutter/material.dart';

class OnboardingData {
  final IconData icon;
  final String title;
  final String description;

  const OnboardingData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

const onboardingItems = [
  OnboardingData(
    icon: Icons.document_scanner_rounded,
    title: "Pemindaian Cerdas\nKesehatan Unggas",
    description:
    "Cukup foto kotoran ayam Anda dan AI kami akan langsung menganalisis indikasi penyakit.",
  ),

  OnboardingData(
    icon: Icons.memory_rounded,
    title: "Deteksi Penyakit\nBerbasis AI",
    description:
    "Didukung oleh AI dengan akurasi tinggi untuk mendeteksi kondisi Sehat, Salmonella, dan Coccidiosis.",
  ),

  OnboardingData(
    icon: Icons.analytics_rounded,
    title: "Pantau, Cegah\n& Lindungi",
    description:
    "Simpan setiap hasil scan, pantau tren kesehatan, dan dapatkan rekomendasi untuk ternak Anda.",
  ),
];
