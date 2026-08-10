import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../providers/history_provider.dart';
import '../../providers/weather_provider.dart';
import '../../providers/language_provider.dart';
import '../camera/camera_screen.dart';
import 'widgets/ai_status_card.dart';
import 'widgets/daily_tip_card.dart';
import 'widgets/farm_conditions_card.dart';
import 'widgets/home_header.dart';
import 'widgets/recent_scans_card.dart';
import 'widgets/weekly_overview.dart';
import 'widgets/today_summary.dart';
import 'widgets/dashboard_stats_card.dart';

class HomeScreen extends StatefulWidget {
  final bool openCamera;

  const HomeScreen({super.key, this.openCamera = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<HistoryProvider>().loadHistory();
      context.read<WeatherProvider>().loadWeather();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.openCamera) {
        _openCamera();
      }
    });
  }

  Future<void> _openCamera() async {
    final scanAgain = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const CameraScreen(),
      ),
    );

    if (!mounted) return;

    if (scanAgain == true) {
      Future.microtask(_openCamera);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final spacing = (screenHeight * 0.03).clamp(16.0, 26.0);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Consumer3<HistoryProvider, WeatherProvider, LanguageProvider>(
        builder: (context, historyProv, weatherProv, lp, _) {
          return RefreshIndicator(
            onRefresh: () async {
              await historyProv.refresh();
              await weatherProv.loadWeather();
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  const HomeHeader().animate().fade(duration: 500.ms).slideY(begin: -0.1),

                  SizedBox(height: spacing),

                  TodaySummary(
                    total: historyProv.totalScanToday,
                    healthy: historyProv.healthyCountToday,
                    disease: historyProv.sickCountToday,
                  ).animate(delay: 100.ms).fade().slideY(begin: 0.2),

                  SizedBox(height: spacing),
                  
                  const DashboardStatsCard().animate(delay: 150.ms).fade().slideY(begin: 0.2),

                  SizedBox(height: spacing),

                  WeeklyOverview(
                    data: historyProv.getWeeklyScan(),
                  ).animate(delay: 200.ms).fade().slideY(begin: 0.2),

                  SizedBox(height: spacing),

                  AIStatusCard(
                    online: true,
                    model: "YOLOv8 + ChickenCNN",
                    accuracy: 94.5,
                    lastUpdate: lp.translate("Hari Ini", "Today"),
                  ).animate(delay: 300.ms).fade().slideY(begin: 0.2),

                  SizedBox(height: spacing),

                  (() {
                    if (weatherProv.loading || weatherProv.weather == null) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      children: [
                        FarmConditionsCard(
                          temperature: weatherProv.weather!.temperature,
                          humidity: weatherProv.weather!.humidity,
                          windSpeed: weatherProv.weather!.windSpeed,
                        ),
                        SizedBox(height: spacing),
                      ],
                    );
                  })().animate(delay: 400.ms).fade().slideY(begin: 0.2),

                  const RecentScansCard().animate(delay: 500.ms).fade().slideY(begin: 0.2),

                  SizedBox(height: spacing),

                  const DailyTipCard().animate(delay: 600.ms).fade().slideY(begin: 0.2),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
