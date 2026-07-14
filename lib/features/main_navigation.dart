import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/navigation_provider.dart';
import 'home/home_screen.dart';
import 'history/history_screen.dart';
import 'home/widgets/custom_bottom_nav.dart';
import 'settings/settings_screen.dart';
import 'statistics/statistics_screen.dart';

class MainNavigation extends StatefulWidget {
  final int initialIndex;
  final bool openCamera;

  const MainNavigation({
    super.key,
    this.initialIndex = 0,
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
      const SettingsScreen(),
    ];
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
          },
        ),
      ),
    );
  }
}