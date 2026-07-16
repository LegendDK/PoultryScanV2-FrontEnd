import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/history_provider.dart';
import '../../providers/weather_provider.dart';
import '../camera/camera_screen.dart';
import 'widgets/ai_status_card.dart';
import 'widgets/daily_tip_card.dart';
import 'widgets/farm_conditions_card.dart';
import 'widgets/home_header.dart';
import 'widgets/recent_scans_card.dart';
import 'widgets/weekly_overview.dart';
import 'widgets/today_summary.dart';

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
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CameraScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F4F3),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<HistoryProvider>().refresh();
          await context.read<WeatherProvider>().loadWeather();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const HomeHeader(),

              const SizedBox(height: 26),

              Consumer<HistoryProvider>(
                builder: (context, provider, _) {
                  return TodaySummary(
                    total: provider.totalScanToday,

                    healthy: provider.healthyCountToday,

                    disease: provider.sickCountToday,
                  );
                },
              ),

              const SizedBox(height: 26),

              Consumer<HistoryProvider>(
                builder: (context, provider, _) {

                  print(provider.getWeeklyScan());

                  return WeeklyOverview(
                    data: provider.getWeeklyScan(),
                  );
                },
              ),

              const SizedBox(height: 26),

              AIStatusCard(
                online: true,

                model: "v2.4.1",

                accuracy: 91,

                lastUpdate: "Today",
              ),

              const SizedBox(height: 26),

              Consumer<WeatherProvider>(
                builder: (_, provider, __) {
                  if (provider.loading || provider.weather == null) {
                    return const FarmConditionsCard.loading();
                  }

                  return FarmConditionsCard(
                    temperature: provider.weather!.temperature,
                    humidity: provider.weather!.humidity,
                    windSpeed: provider.weather!.windSpeed,
                  );
                },
              ),

              const SizedBox(height: 26),

              const RecentScansCard(),

              const SizedBox(height: 26),

              const DailyTipCard(),

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}
