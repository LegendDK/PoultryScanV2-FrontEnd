import 'package:flutter/material.dart';

class CameraHeader extends StatelessWidget {
  const CameraHeader({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),

      child: Row(

        children: [

          InkWell(

            borderRadius: BorderRadius.circular(50),

            onTap: () {
              Navigator.pop(context);
            },

            child: Container(

              width: 42,
              height: 42,

              decoration: BoxDecoration(

                color: Colors.white.withOpacity(.10),

                shape: BoxShape.circle,

              ),

              child: const Icon(
                Icons.close,
                color: Colors.white,
              ),

            ),

          ),

          const Expanded(

            child: Center(

              child: Text(

                "Kamera Scan",

                style: TextStyle(

                  color: Colors.white,

                  fontSize: 18,

                  fontWeight: FontWeight.w600,

                ),

              ),

            ),

          ),

          const SizedBox(width: 42),

        ],

      ),

    );

  }
}