import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistorySearchBar extends StatelessWidget {
  final TextEditingController controller;

  final ValueChanged<String>? onChanged;

  const HistorySearchBar({super.key, required this.controller, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: TextField(
          controller: controller,
          onChanged: (value) {
            onChanged?.call(value);
          },

          decoration: InputDecoration(
            border: InputBorder.none,

            hintText: "Search history...",

            hintStyle: GoogleFonts.poppins(color: Colors.grey),

            prefixIcon: const Icon(Icons.search_rounded),

            suffixIcon: controller.text.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      controller.clear();
                      onChanged?.call("");
                    },
                    icon: const Icon(Icons.close),
                  ),

            contentPadding: const EdgeInsets.symmetric(vertical: 18),
          ),
        ),
      ),
    );
  }
}
