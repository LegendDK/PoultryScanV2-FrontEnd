import 'package:flutter/material.dart';

class LoadingProgress extends StatelessWidget {

  final double progress;

  const LoadingProgress({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [

        Row(

          children: [

            Text(
              "Memproses gambar",
              style: TextStyle(
                color: Colors.white70,
              ),
            ),

            Spacer(),

            Text(
              "${(progress * 100).round()}%",
              style: TextStyle(
                color: Colors.white,
              ),
            ),

          ],

        ),

        SizedBox(height: 10),

        ClipRRect(

          borderRadius: BorderRadius.circular(20),

          child: ClipRRect(

            borderRadius: BorderRadius.circular(50),

            child: LinearProgressIndicator(

              value: progress,

              minHeight: 7,

              backgroundColor: Colors.white24,

              valueColor: const AlwaysStoppedAnimation(
                Colors.white,
              ),

            ),

          )

        ),

      ],

    );

  }
}