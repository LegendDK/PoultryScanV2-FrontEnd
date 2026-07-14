import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/history_provider.dart';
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
                    total: provider.totalScan,

                    healthy: provider.healthyCount,

                    disease: provider.sickCount,
                  );
                },
              ),

              const SizedBox(height: 26),

              Consumer<HistoryProvider>(
                builder: (context, provider, _) {
                  return WeeklyOverview(data: provider.getWeeklyScan());
                },
              ),

              const SizedBox(height: 26),

              const AIStatusCard(
                online: true,

                model: "PoultryScan AI v2.4.1",

                accuracy: 96.3,

                lastUpdate: "Today",
              ),

              const SizedBox(height: 26),

              const FarmConditionsCard(),

              const SizedBox(height: 26),

              const RecentScansCard(),

              const SizedBox(height: 26),

              const DailyTipCard(),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
