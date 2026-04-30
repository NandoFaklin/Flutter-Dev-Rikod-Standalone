// lib/email_sent_screen.dart

import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/welcome_page.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_color.dart';
import 'new_password.dart';

class SendEmail extends StatelessWidget {
  final String email;
  const SendEmail({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(15)
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset('assets/images/logo_ppk.png',height: 250,)),

                const Text(
                  'Emel Dihantar',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text.rich(
                  TextSpan(
                    style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                    children: [
                      const TextSpan(text: 'Emel pengesahan pengubatan password telah dihantar ke emel '),
                       TextSpan(
                        text: email,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar:  Padding(
          padding: const EdgeInsets.all(15),
          child:  SizedBox(
            width: double.infinity,
            child: MaterialButton(
              onPressed: () {
                Nav.toAll(WelcomePage());
              },
              color: primaryColor,      // Properti langsung
              textColor: whiteColor,    // Properti langsung
              padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text('Kembali Ke Laman Log Masuk'),
            ),
          )
      ),
    );
  }
}