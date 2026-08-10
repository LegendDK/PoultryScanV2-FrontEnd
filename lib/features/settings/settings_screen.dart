import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../providers/theme_provider.dart';
import '../../providers/history_provider.dart';
import '../../providers/language_provider.dart';
import '../../shared/app_bottom_sheet.dart';
import 'simple_page.dart';
import 'widgets/settings_section.dart';
import 'widgets/settings_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushNotifications = true;
  bool dailyReminders = true;

  Future<void> _showDeleteAllDialog(BuildContext context, LanguageProvider lp) async {
    await showAppBottomSheet(
      context,
      title: lp.translate("Hapus Semua Riwayat", "Delete All History"),
      description: lp.translate(
        "Apakah Anda yakin? Tindakan ini tidak dapat dibatalkan dan semua data scan Anda akan dihapus secara permanen.",
        "Are you sure? This action cannot be undone and all your scan data will be permanently deleted."
      ),
      icon: Icons.delete_forever_rounded,
      iconColor: Colors.red,
      confirmText: lp.translate("Hapus Semua", "Delete All"),
      cancelText: lp.translate("Batal", "Cancel"),
      confirmColor: Colors.red,
      onConfirm: () async {
        try {
          await context.read<HistoryProvider>().deleteAllHistory();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(lp.translate("Semua riwayat berhasil dihapus", "All history deleted successfully"))),
            );
          }
        } catch (_) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(lp.translate("Gagal menghapus riwayat", "Failed to delete history"))),
            );
          }
        }
      },
    );
  }

  void _showLanguageSelector(BuildContext context, LanguageProvider lp) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xff14221D) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: isDark ? Colors.white10 : Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Text(
              lp.translate("Pilih Bahasa", "Select Language"),
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            _buildLanguageItem(
              context,
              lp,
              "Bahasa Indonesia",
              "id",
              "🇮🇩",
            ),
            const SizedBox(height: 12),
            _buildLanguageItem(
              context,
              lp,
              "English",
              "en",
              "🇺🇸",
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageItem(
    BuildContext context,
    LanguageProvider lp,
    String label,
    String code,
    String flag,
  ) {
    final isSelected = lp.locale.languageCode == code;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: () {
        lp.setLanguage(code);
        Navigator.pop(context);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xff2E7D5A).withOpacity(0.1)
              : (isDark ? Colors.white.withOpacity(0.03) : Colors.grey[50]),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xff2E7D5A) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 16),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? const Color(0xff2E7D5A) : null,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(Icons.check_circle_rounded, color: Color(0xff2E7D5A)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = context.watch<ThemeProvider>();
    final lp = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff0A1410) : const Color(0xffF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDark ? Colors.white : const Color(0xff1F2937),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          lp.translate("Pengaturan", "Settings"),
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xff1F2937),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // APPEARANCE
            SettingsSection(
              title: lp.translate("Tampilan", "Appearance"),
              children: [
                SettingsTile(
                  icon: Icons.light_mode_outlined,
                  title: lp.translate("Mode Gelap", "Dark Mode"),
                  subtitle: themeProvider.isDarkMode 
                      ? lp.translate("Saat ini aktif", "Currently active") 
                      : lp.translate("Saat ini tidak aktif", "Currently inactive"),
                  trailing: CupertinoSwitch(
                    value: themeProvider.isDarkMode,
                    activeColor: const Color(0xff43936C),
                    onChanged: (val) => themeProvider.toggleTheme(),
                  ),
                ),
                _divider(),
                SettingsTile(
                  icon: Icons.language_rounded,
                  title: lp.translate("Bahasa", "Language"),
                  subtitle: lp.isEnglish ? "English" : "Bahasa Indonesia",
                  onTap: () => _showLanguageSelector(context, lp),
                ),
              ],
            ),

            // NOTIFICATIONS
            SettingsSection(
              title: lp.translate("Notifikasi", "Notifications"),
              children: [
                SettingsTile(
                  icon: Icons.notifications_none_rounded,
                  title: lp.translate("Notifikasi Push", "Push Notifications"),
                  subtitle: lp.translate("Peringatan penyakit & tips harian", "Disease alerts & daily tips"),
                  trailing: CupertinoSwitch(
                    value: pushNotifications,
                    activeColor: const Color(0xff43936C),
                    onChanged: (val) => setState(() => pushNotifications = val),
                  ),
                ),
                _divider(),
                SettingsTile(
                  icon: Icons.access_time_rounded,
                  title: lp.translate("Pengingat Harian", "Daily Reminders"),
                  subtitle: lp.translate("Pengingat scan jam 08:00 pagi", "Scan reminder at 08:00 AM"),
                  trailing: CupertinoSwitch(
                    value: dailyReminders,
                    activeColor: const Color(0xff43936C),
                    onChanged: (val) => setState(() => dailyReminders = val),
                  ),
                ),
              ],
            ),

            // DATA & STORAGE
            SettingsSection(
              title: lp.translate("Data & Penyimpanan", "Data & Storage"),
              children: [
                SettingsTile(
                  icon: Icons.file_download_outlined,
                  title: lp.translate("Ekspor Data Scan", "Export Scan Data"),
                  subtitle: lp.translate("Unduh sebagai CSV atau PDF", "Download as CSV or PDF"),
                  onTap: () {},
                ),
                _divider(),
                SettingsTile(
                  icon: Icons.delete_outline_rounded,
                  title: lp.translate("Hapus Riwayat", "Delete History"),
                  subtitle: lp.translate("Hapus semua catatan scan", "Remove all scan records"),
                  isDestructive: true,
                  onTap: () => _showDeleteAllDialog(context, lp),
                ),
              ],
            ),

            // LEGAL
            SettingsSection(
              title: lp.translate("Hukum & Privasi", "Legal & Privacy"),
              children: [
                SettingsTile(
                  icon: Icons.info_outline_rounded,
                  title: lp.translate("Tentang Aplikasi", "About Application"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SimplePage(
                          title: lp.translate("Tentang Aplikasi", "About Application"),
                          content: lp.translate(
                              "PoultryScan adalah platform cerdas berbasis kecerdasan buatan (AI) yang dirancang khusus untuk membantu peternak unggas dalam mendeteksi kesehatan ternak secara dini melalui analisis gambar.\n\nDengan teknologi Deep Learning, PoultryScan mampu mengidentifikasi berbagai kondisi kesehatan unggas dari sampel gambar dengan tingkat akurasi tinggi, membantu Anda mengambil tindakan pencegahan sebelum penyakit menyebar.\n\nVersi: 1.0.0 (Build 25)\nDikembangkan oleh Tim Inovasi Peternakan Digital.",
                              "PoultryScan is a smart platform based on artificial intelligence (AI) specifically designed to help poultry farmers detect livestock health early through image analysis.\n\nUsing Deep Learning technology, PoultryScan is able to identify various poultry health conditions from image samples with high accuracy, helping you take preventive action before diseases spread.\n\nVersion: 1.0.0 (Build 25)\nDeveloped by Digital Livestock Innovation Team."
                          ),
                        ),
                      ),
                    );
                  },
                ),
                _divider(),
                SettingsTile(
                  icon: Icons.article_outlined,
                  title: lp.translate("Kebijakan Privasi", "Privacy Policy"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SimplePage(
                          title: lp.translate("Kebijakan Privasi", "Privacy Policy"),
                          content: lp.translate(
                              "1. Pengumpulan Data: Kami mengumpulkan data gambar yang Anda unggah semata-mata untuk kebutuhan analisis AI dan peningkatan akurasi model.\n\n2. Keamanan: Data Anda disimpan secara aman dan terenkripsi. Kami berkomitmen untuk melindungi informasi pribadi dan data peternakan Anda.\n\n3. Penggunaan Pihak Ketiga: Kami tidak membagikan data identitas pribadi Anda kepada pihak ketiga tanpa persetujuan eksplisit dari Anda.\n\n4. Hak Akses: Anda memiliki kendali penuh atas data Anda, termasuk kemampuan untuk menghapus riwayat scan kapan saja melalui pengaturan aplikasi.",
                              "1. Data Collection: We collect the image data you upload solely for AI analysis needs and model accuracy improvement.\n\n2. Security: Your data is stored securely and encrypted. We are committed to protecting your personal information and farm data.\n\n3. Third Party Use: We do not share your personally identifiable data with third parties without your explicit consent.\n\n4. Access Rights: You have full control over your data, including the ability to delete scan history at any time through application settings."
                          ),
                        ),
                      ),
                    );
                  },
                ),
                _divider(),
                SettingsTile(
                  icon: Icons.gavel_outlined,
                  title: lp.translate("Syarat & Ketentuan", "Terms & Conditions"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SimplePage(
                          title: lp.translate("Syarat & Ketentuan", "Terms & Conditions"),
                          content: lp.translate(
                              "1. Layanan: PoultryScan menyediakan alat bantu analisis kesehatan unggas. Hasil analisis AI adalah prediksi dan tidak boleh menggantikan diagnosis profesional dari dokter hewan.\n\n2. Tanggung Jawab: Pengguna bertanggung jawab atas tindakan yang diambil berdasarkan hasil analisis aplikasi.\n\n3. Penggunaan Wajar: Aplikasi ini ditujukan untuk membantu peternak dan dilarang digunakan untuk tujuan yang melanggar hukum atau merugikan pihak lain.\n\n4. Perubahan Layanan: Kami berhak memperbarui atau mengubah fitur aplikasi demi meningkatkan kualitas layanan kepada peternak.",
                              "1. Service: PoultryScan provides poultry health analysis tools. AI analysis results are predictions and should not replace professional diagnosis from a veterinarian.\n\n2. Responsibility: Users are responsible for actions taken based on the application's analysis results.\n\n3. Fair Use: This application is intended to help farmers and is prohibited for use for illegal purposes or harming other parties.\n\n4. Service Changes: We reserve the right to update or change application features to improve the quality of service to farmers."
                          ),
                        ),
                      ),
                    );
                  },
                ),
                _divider(),
                SettingsTile(
                  icon: Icons.contact_support_outlined,
                  title: lp.translate("Hubungi Pengembang", "Contact Developer"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SimplePage(
                          title: lp.translate("Hubungi Pengembang", "Contact Developer"),
                          content: lp.translate(
                              "Kami senang mendengar masukan dari Anda untuk membuat PoultryScan lebih baik.\n\n📧 Email: support@poultryscan.id\n🌐 Website: www.poultryscan.id\n📍 Lokasi: Bandung, Jawa Barat, Indonesia\n\nUntuk bantuan teknis atau kerjasama, silakan hubungi kami melalui kanal resmi di atas.",
                              "We love hearing feedback from you to make PoultryScan better.\n\n📧 Email: support@poultryscan.id\n🌐 Website: www.poultryscan.id\n📍 Location: Bandung, West Java, Indonesia\n\nFor technical assistance or partnership, please contact us through the official channels above."
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 32),
            
            // FOOTER
            Text(
              "PoultryScan v1.0 • Build 241",
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: isDark ? Colors.white24 : Colors.grey[500],
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1, color: Colors.grey.withOpacity(0.05)),
    );
  }
}
