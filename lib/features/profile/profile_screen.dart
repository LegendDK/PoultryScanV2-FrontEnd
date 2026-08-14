import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/language_provider.dart';
import '../../services/notification_service.dart';
import '../../shared/app_bottom_sheet.dart';
import '../auth/login_screen.dart';
import '../notifications/notifications_screen.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_summary_stats.dart';
import 'widgets/settings_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  Future<void> _logout(BuildContext context) async {
    final lp = context.read<LanguageProvider>();
    await showAppBottomSheet(
      context,
      title: lp.translate("Keluar", "Logout"),
      description: lp.translate(
        "Apakah Anda yakin ingin keluar? Anda perlu masuk kembali untuk mengakses data Anda.",
        "Are you sure you want to logout? You will need to sign in again to access your data."
      ),
      icon: Icons.logout_rounded,
      iconColor: Colors.orange,
      confirmText: lp.translate("Keluar", "Logout"),
      cancelText: lp.translate("Batal", "Cancel"),
      confirmColor: Colors.orange,
      onConfirm: () async {
        // 1. Show logout notification first (optional, before clearing)
        await NotificationService.logout();
        
        // 2. Clear all local notifications
        await NotificationService.clearAllNotifications();
        
        if (mounted) {
          // 3. Clear NotificationProvider data
          context.read<NotificationProvider>().clearAll();
          
          // 4. Reset theme to Light Mode
          context.read<ThemeProvider>().setLightMode();
          
          // 5. Perform Auth logout and navigation reset
          await context.read<AuthProvider>().logout();
          context.read<NavigationProvider>().reset();

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const LoginScreen(),
            ),
            (_) => false,
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = context.watch<ThemeProvider>();
    final lp = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff0A1410) : const Color(0xffF8F9FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ProfileHeader(),
            
            Transform.translate(
              offset: const Offset(0, -30),
              child: const ProfileSummaryStats(),
            ),
            
            const SizedBox(height: 6),

            // MENU ITEMS
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(28),
                boxShadow: isDark ? [] : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Consumer<NotificationProvider>(
                    builder: (context, notificationProvider, _) {
                      final unreadCount = notificationProvider.unreadCount;
                      return SettingsTile(
                        icon: Icons.notifications_none_rounded,
                        title: lp.translate("Notifikasi", "Notifications"),
                        subtitle: lp.translate("Kelola preferensi notifikasi Anda", "Manage your notification preferences"),
                        trailing: unreadCount > 0
                            ? Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Color(0xffE25C5C),
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  "$unreadCount",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            : null,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                          );
                        },
                      );
                    },
                  ),
                  _divider(),
                  SettingsTile(
                    icon: Icons.history_rounded,
                    title: lp.translate("Riwayat Scan", "Scan History"),
                    subtitle: lp.translate("Lihat aktivitas scan & laporan", "View scan activity & reports"),
                    onTap: () {
                      context.read<NavigationProvider>().changeTab(1);
                    },
                  ),
                  _divider(),
                  SettingsTile(
                    icon: Icons.dark_mode_outlined,
                    title: lp.translate("Mode Gelap", "Dark Mode"),
                    subtitle: themeProvider.isDarkMode 
                        ? lp.translate("Sedang aktif: Gelap", "Status: Dark") 
                        : lp.translate("Sedang aktif: Terang", "Status: Light"),
                    trailing: Switch(
                      value: themeProvider.isDarkMode,
                      activeColor: const Color(0xff43936C),
                      onChanged: (val) => themeProvider.toggleTheme(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // SIGN OUT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () => _logout(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xffE25C5C),
                    side: const BorderSide(color: Color(0xffFEE2E2), width: 1),
                    backgroundColor: const Color(0xffFFF5F5).withOpacity(isDark ? 0.05 : 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout_rounded, size: 18),
                      const SizedBox(width: 10),
                      Text(
                        lp.translate("Keluar", "Logout"),
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
            
            Text(
              "PoultryScan v1.0 • Build 241",
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: isDark ? Colors.white24 : Colors.grey[400],
              ),
            ),
            const SizedBox(height: 120),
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
