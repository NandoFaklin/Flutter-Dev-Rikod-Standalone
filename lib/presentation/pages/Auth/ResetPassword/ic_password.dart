import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/send_email.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/provider/provider_auth.dart';

class ForgotPasswordIc extends StatelessWidget {
  ForgotPasswordIc({super.key});

  final TextEditingController icController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderAuth>(context);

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
                        'Sila isi No MYKAD anda',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Sekretariat DataPPK akan menyemak akun berdaftar mengikut No. Kad Pengenalan anda',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // ⬇ Tambah controller — UI tetap sama
                      TextField(
                        controller: icController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          border: InputBorder.none,
                          hintText: 'Masukkan no MyKad anda',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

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
                onPressed: provider.isLoadingResetIC
                    ? null
                    : () async {
                  final ic = icController.text.trim();

                  if (ic.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Sila masukkan No MyKad")),
                    );
                    return;
                  }

                  // 🔥 CALL PROVIDER
                  await provider.resetPasswordIC(context, ic);

                  // Jika success, data berhasil diambil → arahkan ke langkah berikutnya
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
                child: provider.isLoadingResetIC
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Hantar Pengesahan'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
