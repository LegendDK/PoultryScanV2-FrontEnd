import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoryAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  const HistoryAppBar({super.key});

  @override
  Widget build(BuildContext context) {

    return AppBar(

      backgroundColor: Colors.white,

      elevation: 0,

      centerTitle: false,

      title: Text(
        "History",
        style: GoogleFonts.poppins(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),

      actions: [

        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.search,
            color: Colors.black87,
          ),
        ),

      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}