import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadingLogo extends StatelessWidget {
  final Animation<double> rotationAnimation;
  final Animation<double> scaleAnimation;

  const LoadingLogo({
    super.key,
    required this.rotationAnimation,
    required this.scaleAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          RotationTransition(
            turns: rotationAnimation,

            child: ScaleTransition(
              scale: scaleAnimation,

              child: Container(
                width: 120,
                height: 120,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  border: Border.all(
                    color: Colors.white30,
                    width: 2.5,
                  ),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.white.withOpacity(.15),
                      blurRadius: 25,
                      spreadRadius: 3,
                    ),

                  ],
                ),

                child: Center(

                    child: Container(
                      width: 72,

                      height: 72,

                      decoration: const BoxDecoration(
                        color: Color(0xff26B85B),
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.document_scanner_rounded,
                        color: Colors.white,
                        size: 34,
                      ),
                    ),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 40),

          Text(
            "Menganalisis...",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 34,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "AI sedang memproses gambar kotoran ayam",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(.85),
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
