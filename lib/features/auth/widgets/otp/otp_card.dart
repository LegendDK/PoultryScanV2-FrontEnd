import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../providers/auth_provider.dart';
import '../../../../services/pending_auth_service.dart';
import '../../new_password_screen.dart';
import 'otp_pin_field.dart';
import 'otp_timer.dart';

class OtpCard extends StatefulWidget {
  final String email;

  final bool isRegister;

  const OtpCard({super.key, required this.email, required this.isRegister});

  @override
  State<OtpCard> createState() => _OtpCardState();
}

class _OtpCardState extends State<OtpCard> {
  final otpController = TextEditingController();

  bool loading = false;

  @override
  void dispose() {
    otpController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),

      padding: const EdgeInsets.all(28),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(35),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),

            blurRadius: 20,

            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        children: [
          const Icon(
            Icons.verified_user_rounded,
            size: 60,
            color: Color(0xff2E7D5A),
          ),

          const SizedBox(height: 20),

          const Text(
            "Verification Code",

            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            "Please enter the OTP sent to your email",

            textAlign: TextAlign.center,

            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          OtpPinField(controller: otpController),

          const SizedBox(height: 30),

          OtpTimer(
            onResend: () async {
              final success = await context.read<AuthProvider>().resendOtp(
                email: widget.email,
                purpose: widget.isRegister ? "REGISTER" : "RESET_PASSWORD",
              );

              if (!mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    success
                        ? "Kode OTP berhasil dikirim ulang."
                        : "Gagal mengirim ulang OTP.",
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,

            height: 58,

            child: ElevatedButton(
              onPressed: () async {
                if (otpController.text.length != 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("OTP harus 6 digit")),
                  );

                  return;
                }

                setState(() {
                  loading = true;
                });

                final auth = context.read<AuthProvider>();

                bool success;

                if (widget.isRegister) {
                  success = await auth.completeRegister(
                    email: widget.email,
                    otp: otpController.text,
                  );
                } else {
                  success = await auth.verifyOtp(
                    email: widget.email,
                    otp: otpController.text,
                    purpose: "RESET_PASSWORD",
                  );
                }

                if (!mounted) return;

                setState(() {
                  loading = false;
                });

                if (!success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("OTP salah atau sudah kadaluarsa"),
                    ),
                  );

                  return;
                }

                if (widget.isRegister) {
                  await PendingAuthService.clear();

                  Navigator.popUntil(context, (route) => route.isFirst);
                } else {
                  Navigator.pushReplacement(
                    context,

                    MaterialPageRoute(
                      builder: (_) => NewPasswordScreen(
                        email: widget.email,

                        otp: otpController.text,
                      ),
                    ),
                  );
                }
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2E7D5A),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),

              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      "Verify Code",

                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
