import 'package:flutter/material.dart';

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
    return Container(
      height: 78,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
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
                0,
                Icons.home_rounded,
                "Home",
              ),
            ),

            Expanded(
              child: _item(
                1,
                Icons.history_rounded,
                "Riwayat",
              ),
            ),

            Expanded(
              child: _cameraItem(context),
            ),

            Expanded(
              child: _item(
                2,
                Icons.biotech_rounded,
                "Statistik",
              ),
            ),

            Expanded(
              child: _item(
                3,
                Icons.settings_rounded,
                "Setting",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cameraItem(BuildContext context) {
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
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Color(0xff2e7d5a),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.photo_camera,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
      int index,
      IconData icon,
      String text,
      ) {
    final selected = currentIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => onTap?.call(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: selected
                  ? const Color(0xff2e7d5a).withOpacity(.15)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: selected
                  ? const Color(0xff2e7d5a)
                  : Colors.grey,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight:
              selected ? FontWeight.w600 : FontWeight.w400,
              color: selected
                  ? const Color(0xff2e7d5a)
                  : Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}