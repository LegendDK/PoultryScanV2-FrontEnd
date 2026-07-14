import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/greeting_helper.dart';
import '../../../providers/auth_provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final date = DateFormat("EEE, d MMM yyyy").format(DateTime.now());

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
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 35),

          child: Consumer<AuthProvider>(
            builder: (context, auth, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              GreetingHelper.greeting(),

                              style: GoogleFonts.poppins(
                                color: Colors.white70,

                                fontSize: 15,
                              ),
                            ),

                            Text(
                              auth.user?.name ?? "Guest",

                              style: GoogleFonts.poppins(
                                color: Colors.white,

                                fontSize: 30,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      _HeaderButton(icon: Icons.notifications_none),

                      const SizedBox(width: 10),

                      _HeaderButton(icon: Icons.person_outline),
                    ],
                  ),

                  const SizedBox(height: 22),

                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,

                        color: Colors.white70,

                        size: 16,
                      ),

                      const SizedBox(width: 8),

                      Text(
                        date,

                        style: GoogleFonts.poppins(
                          color: Colors.white70,

                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(width: 18),

                      const Icon(
                        Icons.wb_cloudy_outlined,

                        color: Colors.white70,

                        size: 18,
                      ),

                      const SizedBox(width: 6),

                      Text(
                        "28°C • Partly Cloudy",

                        style: GoogleFonts.poppins(
                          color: Colors.white70,

                          fontSize: 14,
                        ),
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

  const _HeaderButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,

      height: 45,

      decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle),

      child: Icon(icon, color: Colors.white),
    );
  }
}
