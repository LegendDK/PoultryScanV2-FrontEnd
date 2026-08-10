import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../../providers/language_provider.dart';
import '../../camera/camera_screen.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Container(
      height: isSmallScreen ? 72 : 78,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(30),
        boxShadow: isDark ? [] : [
          BoxShadow(
            color: Colors.black.withOpacity(.12),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: BottomAppBar(
        color: Colors.transparent,
        elevation: 0,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row(
          children: [
            Expanded(
              child: _item(
                context,
                0,
                Icons.home_rounded,
                lp.translate("Beranda", "Home"),
              ).animate().fade(delay: 100.ms).slideY(begin: 0.3),
            ),

            Expanded(
              child: _item(
                context,
                1,
                Icons.history_rounded,
                lp.translate("Riwayat", "History"),
              ).animate().fade(delay: 200.ms).slideY(begin: 0.3),
            ),

            Expanded(
              child: _cameraItem(context).animate().fade(delay: 300.ms).scale(begin: const Offset(0.5, 0.5)),
            ),

            Expanded(
              child: _item(
                context,
                2,
                Icons.biotech_rounded,
                lp.translate("Statistik", "Stats"), // Shortened for small screens
              ).animate().fade(delay: 400.ms).slideY(begin: 0.3),
            ),

            Expanded(
              child: _item(
                context,
                3,
                Icons.person_outline_rounded,
                lp.translate("Profil", "Profile"),
              ).animate().fade(delay: 500.ms).slideY(begin: 0.3),
            ),
          ],
        ),
      ),
    ).animate().fade().slideY(begin: 1, duration: 600.ms, curve: Curves.easeOutQuart);
  }

  Widget _cameraItem(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 360;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CameraScreen(),
          ),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: isSmallScreen ? 40 : 48,
            height: isSmallScreen ? 40 : 48,
            decoration: const BoxDecoration(
              color: Color(0xff2e7d5a),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.photo_camera,
              color: Colors.white,
              size: isSmallScreen ? 20 : 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
      BuildContext context,
      int index,
      IconData icon,
      String text,
      ) {
    final selected = currentIndex == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => onTap?.call(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.all(isSmallScreen ? 4 : 6),
            decoration: BoxDecoration(
              color: selected
                  ? const Color(0xff2e7d5a).withOpacity(.15)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: isSmallScreen ? 20 : 24,
              color: selected
                  ? const Color(0xff2e7d5a)
                  : (isDark ? Colors.white54 : Colors.grey),
            ),
          ),
          const SizedBox(height: 3),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: TextStyle(
              fontSize: isSmallScreen ? 9 : 11,
              fontFamily: 'Poppins',
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? const Color(0xff2e7d5a) : (isDark ? Colors.white54 : Colors.grey),
            ),
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ).animate(target: selected ? 1 : 0).scale(
          begin: const Offset(1, 1),
          end: const Offset(1.05, 1.1), // Reduced scale factor
          duration: 200.ms,
          curve: Curves.easeOutBack,
        );
  }
}
