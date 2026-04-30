import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/welcome_page.dart';
import 'package:flutter/material.dart';

class ResetSuccessNewPopup extends StatelessWidget {
  final String status;
  const ResetSuccessNewPopup({super.key, required this.status});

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
            Image.asset( status == 'succes' ?
              'assets/images/success.png' : 'assets/images/warning.png',
              width: 60,
              height: 60,
            ),
            const SizedBox(height: 20),

            // Judul
             Text(
               status == 'succes' ? "Permohonan  Dihantar!" : "Emel Dipilih Tidak Sah",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color:  status == 'succes' ? Color(0xFF94D634) : Color(
                    0xFFDA4B55),
                height: 1.3,
              ),
            ),

            const SizedBox(height: 15),

            // Subtext
             Text(
               status == 'succes' ? "Sila semak emel anda di" : "Emel ini dimiliki oleh pendaftaran lain. Sila gunakan emel lain",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 40),

            // Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: status == 'succes' ? () => Nav.toAll(WelcomePage()) : () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5E7EB),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child:  Text(
                  status == 'succes' ? "Kembali di Laman Log Masuk" : "Semak Semula",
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
