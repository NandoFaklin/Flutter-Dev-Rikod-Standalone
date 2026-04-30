import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/provider/provider_auth.dart';

class VerifyEmail extends StatelessWidget {
  const VerifyEmail({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderAuth>(context, listen: false);

    // mulai polling otomatis saat popup muncul
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.cekVerifyEmail(context,'verify');
    });

    return Scaffold(
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/WHITE BACKGROUND MALAY VERSION 28-8-24 (1).png',
            width: 250,
            height: 250,
          ),
          Container(
            margin: EdgeInsetsGeometry.all(20),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(15)),
              color: psqColor
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Image Header

                const SizedBox(height: 20),

                // Title
                const Text(
                  "Sila verifikasi email anda terlebih dahulu",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 10),

                // Description
                const Text(
                  "Pautan verifikasi telah dihantar ke email anda. Sila klik tautan di email untuk meneruskan.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 20),

                // Email display
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:  Text(
                    dataGlobal.user?.userEmail ?? "", // bisa diganti sesuai user
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 15),

                // Tombol resend email
                Consumer<ProviderAuth>(
                  builder: (context, value, child) {
                    bool isloading = value.isLoadingCekVerify && !value.isLoadingSendEmail;
                    return Column(
                      children: [
                        TextButton(
                          onPressed: isloading ? null : () async {
                            await value.sendEmail(context);
                          },
                          child: isloading
                              ? const CircularProgressIndicator(color: Colors.white)
                              :  Text(
                            "Hantar email semula",
                            style: TextStyle(color: primaryColor),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Tombol kembali ke login
                        ElevatedButton(
                          onPressed: isloading ? null :() {
                            provider.cekVerifyEmail(context,'verify');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:isloading ? Colors.grey: primaryColor,
                            minimumSize: const Size(double.infinity, 45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Sudah Verifikasi? Kembali ke Home",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
