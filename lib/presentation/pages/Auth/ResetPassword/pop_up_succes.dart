import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/welcome_page.dart';
import 'package:flutter/material.dart';

class ResetSuccessPopup extends StatelessWidget {
  final String email;
  const ResetSuccessPopup({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon Success
            Image.asset(
              'assets/images/success.png',
              width: 60,
              height: 60,
            ),
            const SizedBox(height: 20),

            // Judul
            const Text(
              "Reset password\nDihantar!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF94D634),
                height: 1.3,
              ),
            ),

            const SizedBox(height: 15),

            // Subtext
            const Text(
              "Sila semak emel anda di",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 10),

            // Email
            Text(
              email,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 25),

            // Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Nav.toAll(WelcomePage()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5E7EB),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Kembali di Laman Log Masuk",
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
