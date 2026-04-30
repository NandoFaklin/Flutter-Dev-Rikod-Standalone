// lib/forgot_password_screen.dart

import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/provider/provider_auth.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/ic_password.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/send_email.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<ProviderAuth>(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                width: 160,
                child: Image.asset('assets/images/logo-pink.png'),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: psqColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text(
                        'Lupa Kata Laluan?',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Anda dapat mengubah semula kata laluan anda dengan membuat pengesahan emel. Sila isi emel anda semula.',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // --- AMBIL EMAIL DARI CONTROLLER ---
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          border: InputBorder.none,
                          hintText: 'Masukkan emel anda',
                        ),
                      ),

                      const SizedBox(height: 15),
                      Center(
                        child: TextButton(
                          onPressed: () => Nav.to(ForgotPasswordIc()),
                          style: ButtonStyle(
                            foregroundColor:
                            MaterialStateProperty.all(primaryColor),
                          ),
                          child: Text('Saya lupa emel saya'),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // ----------------------
      //       BUTTON BAWAH
      // ----------------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  Nav.back();
                },
                child: const Text(
                  'Kembali',
                  style: TextStyle(color: Colors.black45),
                ),
              ),
            ),
            const SizedBox(width: 16),

            Expanded(
              child: MaterialButton(
                onPressed: authProvider.isLoadingResetEmail
                    ? null
                    : () {
                  final email = emailController.text.trim();
                  authProvider.resetPasswordEmail(context, email);
                },
                color: primaryColor,
                textColor: whiteColor,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: authProvider.isLoadingResetEmail
                    ? const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                )
                    : const Text('Hantar Pengesahan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
