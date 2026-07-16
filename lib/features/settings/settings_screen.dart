import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/auth_provider.dart';

import '../../providers/history_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../services/notification_service.dart';
import '../auth/login_screen.dart';
import 'profile_screen.dart';
import 'widgets/profile_header.dart';
import 'widgets/settings_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text(
            "Are you sure you want to logout?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    await NotificationService.logout();

    await context.read<AuthProvider>().logout();

    context.read<NavigationProvider>().reset();

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
          (_) => false,
    );
  }

  Future<void> _showDeleteAllDialog(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Delete All History"),
          content: const Text(
            "Are you sure?\n\nThis action cannot be undone.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      await NotificationService.deleteHistory();

      await context.read<HistoryProvider>().deleteAllHistory();

      await context.read<HistoryProvider>().loadHistory();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("All history deleted successfully"),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to delete history"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const ProfileHeader(),

            const SizedBox(height: 32),

            SettingsTile(
              icon: Icons.person_outline,
              title: "My Profile",
              subtitle: "View your account",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              },
            ),

            SettingsTile(
              icon: Icons.notifications_none,
              title: "Notification",
              subtitle: "Coming Soon",
              onTap: () {},
            ),

            SettingsTile(
              icon: Icons.dark_mode_outlined,
              title: "Dark Mode",
              subtitle: "Coming Soon",
              onTap: () {},
            ),

            SettingsTile(
              icon: Icons.delete_forever_rounded,
              iconColor: Colors.red,
              title: "Delete All History",
              subtitle: "Delete all scan history",
              onTap: () => _showDeleteAllDialog(context),
            ),

            SettingsTile(
              icon: Icons.info_outline,
              title: "About PoultryScan",
              subtitle: "Version 1.0.0",
              onTap: () {},
            ),

            SettingsTile(
              icon: Icons.logout,
              iconColor: Colors.red,
              textColor: Colors.red,
              title: "Logout",
              subtitle: "Sign out from PoultryScan",
              onTap: () => _logout(context),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}