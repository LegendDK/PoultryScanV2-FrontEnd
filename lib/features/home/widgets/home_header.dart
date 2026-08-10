import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/greeting_helper.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/navigation_provider.dart';
import '../../../providers/notification_provider.dart';
import '../../../providers/language_provider.dart';
import '../../notifications/notifications_screen.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    
    String date;
    try {
      date = DateFormat("EEE, d MMM yyyy", lp.locale.languageCode).format(DateTime.now());
    } catch (_) {
      date = DateFormat("EEE, d MMM yyyy").format(DateTime.now());
    }

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xff2E7D5A),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 20, 24, isSmallScreen ? 25 : 35),
          child: Consumer<AuthProvider>(
            builder: (context, auth, _) {
              return Column(
                mainAxisSize: MainAxisSize.min, // Added
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min, // Added
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                GreetingHelper.greeting(isEnglish: lp.isEnglish),
                                style: GoogleFonts.poppins(
                                  color: Colors.white70,
                                  fontSize: isSmallScreen ? 13 : 15,
                                ),
                              ),
                            ),
                            Text(
                              auth.user?.name ?? (lp.isEnglish ? "Guest" : "Tamu"),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: isSmallScreen ? 24 : 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 8),

                      Consumer<NotificationProvider>(
                        builder: (context, notificationProvider, _) {
                          final unreadCount = notificationProvider.unreadCount;
                          return Badge(
                            label: Text("$unreadCount"),
                            isLabelVisible: unreadCount > 0,
                            backgroundColor: const Color(0xffE25C5C),
                            child: _HeaderButton(
                              icon: Icons.notifications_none,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                                );
                              },
                            ),
                          );
                        },
                      ),

                      const SizedBox(width: 10),

                      _HeaderButton(
                        icon: Icons.person_outline,
                        onTap: () {
                          context.read<NavigationProvider>().changeTab(3); // Profile tab
                        },
                      ),
                    ],
                  ),

                  SizedBox(height: isSmallScreen ? 16 : 22),

                  Wrap(
                    spacing: 18,
                    runSpacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            color: Colors.white70,
                            size: 14,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            date,
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.wb_cloudy_outlined,
                            color: Colors.white70,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            lp.isEnglish ? "28°C • Partly Cloudy" : "28°C • Berawan Sebagian",
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _HeaderButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: isSmallScreen ? 40 : 45,
        height: isSmallScreen ? 40 : 45,
        decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
        child: Icon(icon, color: Colors.white, size: isSmallScreen ? 20 : 24),
      ),
    );
  }
}
