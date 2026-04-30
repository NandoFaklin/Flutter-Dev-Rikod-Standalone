import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/pop_up_succes.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/send_email.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/provider/provider_auth.dart';

class SendNewEmail extends StatefulWidget {
  String oldemail;
  String ic;
  SendNewEmail({super.key, required this.oldemail,required this.ic});

  @override
  State<SendNewEmail> createState() => _SendNewEmailState();
}

class _SendNewEmailState extends State<SendNewEmail> {
  final TextEditingController icController = TextEditingController();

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
                        'Sila Isi emel baharu',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Pengesahan akan dikirim ke emel baharu anda. ',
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
                        decoration: const InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          border: InputBorder.none,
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
                onPressed: provider.isLoadingCheck || provider.isLoadingSendEmail ? () {} : () {
                  provider.checkAvailableEmail(context,widget.oldemail, icController.text,widget.ic);
                },
                color: provider.isLoadingCheck || provider.isLoadingSendEmail ? Colors.grey : primaryColor,
                textColor: whiteColor,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child:  const Text('Hantar Permohonan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
