# 🐓 PoultryScan APK
> **Aplikasi Deteksi Kesehatan dan Manajemen Peternakan Unggas Berbasis AI (Artificial Intelligence)**[cite: 1, 2]

PoultryScan adalah aplikasi mobile berbasis Android yang dirancang khusus untuk membantu peternak memantau kesehatan unggas secara real-time[cite: 1, 2]. Dengan memanfaatkan teknologi kecerdasan buatan (AI) dan *Computer Vision*, aplikasi ini mampu mendeteksi gejala penyakit pada unggas melalui pemindaian foto/kamera serta memberikan rekomendasi penanganan dini[cite: 1, 2].

---

## 🚀 Fitur Utama

* **AI Disease Detection:** Deteksi dini penyakit unggas (seperti Newcastle Disease, Avian Influenza, Coccidiosis, dll.) hanya dengan mengambil foto kotoran atau kondisi fisik unggas[cite: 1, 2].
* **Real-time Monitoring:** Dasbor untuk memantau populasi, tingkat mortalitas, dan kondisi harian kandang[cite: 1, 2].
* **Smart Recommendation:** Rekomendasi tindakan pertolongan pertama, dosis obat, dan penanganan karantina berdasarkan hasil scan[cite: 1, 2].
* **Offline Tracking:** Tetap dapat mencatat data harian kandang meskipun sedang tidak ada koneksi internet (sinkronisasi otomatis saat online)[cite: 1, 2].

---

## 🛠️ Spesifikasi & Kebutuhan Sistem

| Komponen | Kebutuhan Minimum | Rekomendasi |
| :--- | :--- | :--- |
| **Sistem Operasi** | Android 7.0 (Nougat) atau lebih tinggi[cite: 1, 2] | Android 10.0 atau lebih tinggi[cite: 1, 2] |
| **RAM** | 2 GB[cite: 1, 2] | 4 GB atau lebih[cite: 1, 2] |
| **Kamera** | 8 MP dengan Autofokus[cite: 1, 2] | 12 MP atau lebih dengan LED Flash[cite: 1, 2] |
| **Penyimpanan** | 50 MB ruang kosong[cite: 1, 2] | 100 MB ruang kosong[cite: 1, 2] |

---

## 📲 Cara Instalasi APK

1. Unduh file `PoultryScan.apk` dari release page resmi atau repositori ini[cite: 1, 2].
2. Sebelum membuka file, aktifkan izin instalasi dari sumber tidak dikenal di HP Anda:
   `Pengaturan > Keamanan / Privasi > Izinkan Instalasi dari Sumber Tidak Dikenal`[cite: 1, 2].
3. Buka file `PoultryScan.apk` yang telah diunduh dan klik **Install**[cite: 1, 2].
4. Tunggu proses instalasi selesai, lalu buka aplikasi dan berikan izin akses **Kamera** dan **Penyimpanan** agar fitur deteksi dapat berfungsi optimal[cite: 1, 2].

> 💡 **Catatan Keamanan:** Pastikan Anda mengunduh file APK dari sumber resmi untuk menghindari modifikasi file yang berbahaya bagi perangkat Anda[cite: 1, 2].

---

## 👨‍💻 Panduan Pengembangan (Untuk Developer)

Jika Anda ingin melakukan pengembangan lebih lanjut atau *build* ulang aplikasi ini, ikuti langkah berikut[cite: 1, 2]:

### Prasyarat
* Flutter SDK v3.x atau Android Studio (tergantung framework yang digunakan)[cite: 1, 2]
* Java Development Kit (JDK) 11 atau yang terbaru[cite: 1, 2]

### Clone Repositori
```bash
git clone [https://github.com/LegendDK/PoultryScanV2-FrontEnd.git](https://github.com/LegendDK/PoultryScanV2-FrontEnd.git)
cd PoultryScanV2-FrontEnd
```[cite: 1, 2]

### Menjalankan Aplikasi di Mode Development
```bash
# Jika menggunakan Flutter
flutter pub get
flutter run

# Jika menggunakan Android Native (Gradle)
./gradlew assembleDebug
```[cite: 1, 2]

---

## 📄 Lisensi

Proyek ini dilisensikan di bawah **Lisensi MIT** - lihat berkas `LICENSE` untuk informasi lebih lanjut[cite: 1, 2].

## 📞 Kontak & Kontribusi

Jika Anda menemukan kendala (*bugs*) atau ingin berkontribusi dalam pengembangan fitur PoultryScan, silakan hubungi tim pengembang melalui[cite: 1, 2]:
* **Email:** support@poultryscan.id[cite: 1, 2]
* **Telegram:** @PoultryScanSupport[cite: 1, 2]
