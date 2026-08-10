import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../providers/language_provider.dart';

class OtpTimer extends StatefulWidget {
  final VoidCallback onResend;

  const OtpTimer({
    super.key,
    required this.onResend,
  });

  @override
  State<OtpTimer> createState() => _OtpTimerState();
}

class _OtpTimerState extends State<OtpTimer> {

  int seconds = 30;

  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {

    seconds = 30;

    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (t) {

        if (seconds == 0) {

          t.cancel();

        } else {

          setState(() {
            seconds--;
          });

        }

      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();

    return Column(

      children: [

        Text(
          lp.translate("Tidak menerima kode?", "Didn't receive the code?"),
          style: GoogleFonts.poppins(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 8),

        TextButton(

          onPressed: seconds == 0
              ? () {

            widget.onResend();

            startTimer();

          }
              : null,

          child: Text(

            seconds == 0
                ? lp.translate("Kirim Ulang OTP", "Resend OTP")
                : "${lp.translate('Kirim Ulang OTP', 'Resend OTP')} (${seconds}s)",

            style: GoogleFonts.poppins(

              fontWeight: FontWeight.bold,

              color: seconds == 0
                  ? const Color(0xff2E7D5A)
                  : Colors.grey,

            ),
          ),
        ),
      ],
    );
  }
}
