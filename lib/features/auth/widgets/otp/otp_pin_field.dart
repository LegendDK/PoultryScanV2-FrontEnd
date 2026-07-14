import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpPinField extends StatelessWidget {
  final TextEditingController controller;

  final Function(String)? onCompleted;

  const OtpPinField({
    super.key,
    required this.controller,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {

    final defaultPinTheme = PinTheme(

      width: 52,

      height: 60,

      textStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: Colors.grey.shade300,
        ),

      ),
    );

    return Pinput(

      controller: controller,

      length: 6,

      keyboardType: TextInputType.number,

      defaultPinTheme: defaultPinTheme,

      focusedPinTheme: defaultPinTheme.copyDecorationWith(

        border: Border.all(
          color: const Color(0xff2E7D5A),
          width: 2,
        ),

      ),

      submittedPinTheme: defaultPinTheme.copyDecorationWith(

        color: const Color(0xffF3FAF6),

        border: Border.all(
          color: const Color(0xff2E7D5A),
        ),

      ),

      onCompleted: onCompleted,
    );
  }
}