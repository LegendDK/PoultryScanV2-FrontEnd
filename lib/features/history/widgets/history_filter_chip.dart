import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoryFilterChip extends StatelessWidget {

  final List<String> filters;

  final String selected;

  final ValueChanged<String> onSelected;

  const HistoryFilterChip({
    super.key,
    required this.filters,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 42,

      child: ListView.separated(

        padding: const EdgeInsets.symmetric(horizontal: 20),

        scrollDirection: Axis.horizontal,

        itemBuilder: (_, index) {

          final filter = filters[index];

          final active = filter == selected;

          return GestureDetector(

            onTap: () => onSelected(filter),

            child: AnimatedContainer(

              duration: const Duration(milliseconds: 250),

              padding: const EdgeInsets.symmetric(
                horizontal: 18,
              ),

              decoration: BoxDecoration(

                color: active
                    ? const Color(0xff2e7d5a)
                    : Colors.white,

                borderRadius: BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 8,
                  )
                ],
              ),

              alignment: Alignment.center,

              child: Text(

                filter,

                style: GoogleFonts.poppins(

                  fontWeight: FontWeight.w600,

                  color: active
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
            ),
          );
        },

        separatorBuilder: (_, __) =>
        const SizedBox(width: 10),

        itemCount: filters.length,
      ),
    );
  }
}