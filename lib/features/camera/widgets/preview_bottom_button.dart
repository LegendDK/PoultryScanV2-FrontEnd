import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poultryscan/core/enums/scan_action.dart';
import 'package:poultryscan/features/loading/loading_screen.dart';

class PreviewBottomButton extends StatelessWidget {
  final String imagePath;

  const PreviewBottomButton({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 30),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Ambil Ulang",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push<ResultAction>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LoadingScreen(imagePath: imagePath),
                  ),
                );

                if (context.mounted && result != null) {
                  Navigator.pop(context, result);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2E7D5A),
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Gunakan Foto",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
