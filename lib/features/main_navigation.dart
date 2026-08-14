import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_notification.dart';
import '../providers/language_provider.dart';
import '../providers/notification_provider.dart';
import '../providers/weather_provider.dart';
import '../providers/history_provider.dart';
import '../providers/navigation_provider.dart';
import 'home/home_screen.dart';
import 'history/history_screen.dart';
import 'home/widgets/custom_bottom_nav.dart';
import 'profile/profile_screen.dart';
import 'statistics/statistics_screen.dart';

class MainNavigation extends StatefulWidget {
  final bool openCamera;

  const MainNavigation({
    super.key,
    this.openCamera = false,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [
      HomeScreen(openCamera: widget.openCamera),
      const HistoryScreen(),
      const StatisticsScreen(),
      const ProfileScreen(),
    ];

    // Cek apakah perlu menambahkan notifikasi jam 9 pagi ke UI
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndAddDailyReminder();
    });
  }

  Future<void> _checkAndAddDailyReminder() async {
    final now = DateTime.now();
    
    // Jika sudah lewat jam 9 pagi
    if (now.hour >= 9) {
      final prefs = await SharedPreferences.getInstance();
      final todayStr = "${now.year}-${now.month}-${now.day}";
      final lastReminderKey = "last_daily_reminder_added";
      
      final lastDate = prefs.getString(lastReminderKey);
      
      // Jika belum ditambahkan hari ini
      if (lastDate != todayStr) {
        if (!mounted) return;
        
        final lp = context.read<LanguageProvider>();
        final np = context.read<NotificationProvider>();
        
        np.addNotification(
          AppNotification(
            id: "daily_reminder_$todayStr",
            title: lp.translate("Waktunya Cek Kesehatan! 🐔", "Time for Health Check! 🐔"),
            description: lp.translate(
              "Sudah jam 9 pagi, yuk lakukan scan kotoran rutin hari ini untuk menjaga kesehatan peternakan Anda.",
              "It's 9 AM, let's do a routine dropping scan today to maintain your farm's health."
            ),
            createdAt: DateTime(now.year, now.month, now.day, 9, 0),
            type: NotificationType.reminder,
          ),
        );
        
        await prefs.setString(lastReminderKey, todayStr);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: false,

      body: Consumer<NavigationProvider>(
        builder: (_, nav, __) {
          return pages[nav.currentIndex];
        },
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: CustomBottomNav(
          currentIndex: context.watch<NavigationProvider>().currentIndex,
          onTap: (index) {
            context.read<NavigationProvider>().changeTab(index);
            
            if (index == 0) {
              context.read<HistoryProvider>().loadHistory();
              context.read<WeatherProvider>().loadWeather();
            } else if (index == 1) {
              context.read<HistoryProvider>().loadHistory();
            } else if (index == 2) {
              context.read<HistoryProvider>().loadHistory();
            }
          },
        ),
      ),
    );
  }
}