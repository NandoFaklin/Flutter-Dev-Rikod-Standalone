import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/new_email.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/pop_up_succes.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/send_email.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/provider/provider_auth.dart';

class HasilSemakan extends StatefulWidget {
  String oldemail;
  String oldic;
  HasilSemakan({super.key, required this.oldemail,required this.oldic});

  @override
  State<HasilSemakan> createState() => _HasilSemakanState();
}

class _HasilSemakanState extends State<HasilSemakan> {
  final TextEditingController icController = TextEditingController();

  @override
  void initState() {
    super.initState();
    icController.text = widget.oldemail; // ⬅️ AUTO ISI OLD EMAIL
  }

  @override
  void dispose() {
    icController.dispose();
    super.dispose();
  }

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
                        'Hasil Semakan',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Adakah ini emel anda?',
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
                        enabled: false,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          border: InputBorder.none,
                          hintText: 'Masukkan no MyKad anda',
                        ),
                      ),
                      SizedBox(height: 10,),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Nav.to(SendNewEmail(oldemail: widget.oldemail,ic: widget.oldic,));
                          },
                          child: Text(
                            'Bukan Emel Saya',
                            style: TextStyle(
                              color: primaryColor, // warna text
                              decoration: TextDecoration.underline, // garis bawah
                            ),
                          ),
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
                onPressed: provider.isLoadingResetEmail
                    ? null
                    : () {
                  final email = widget.oldemail;
                 provider.resetPasswordEmail(context, email);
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
                child: provider.isLoadingResetEmail
                    ? const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                )
                    : const Text('Ya, ini emel saya'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
