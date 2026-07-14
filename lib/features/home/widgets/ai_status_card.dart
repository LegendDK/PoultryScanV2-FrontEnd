import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AIStatusCard extends StatelessWidget {
  final bool online;

  final String model;

  final double accuracy;

  final String lastUpdate;

  const AIStatusCard({
    super.key,
    required this.online,
    required this.model,
    required this.accuracy,
    required this.lastUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(28),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            "AI Model Status",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),

          const SizedBox(height: 22),

          Row(
            children: [
              Container(
                width: 14,
                height: 14,

                decoration: BoxDecoration(
                  color: online
                      ? Colors.green
                      : Colors.red,

                  shape: BoxShape.circle,
                ),
              ),

              const SizedBox(width: 10),

              Text(
                online
                    ? "Online"
                    : "Offline",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              Expanded(
                child: _Info(
                  title: "Model",
                  value: model,
                ),
              ),

              Expanded(
                child: _Info(
                  title: "Accuracy",
                  value: "${accuracy.toStringAsFixed(1)}%",
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          _Info(
            title: "Last Updated",
            value: lastUpdate,
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final String title;

  final String value;

  const _Info({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          value,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}