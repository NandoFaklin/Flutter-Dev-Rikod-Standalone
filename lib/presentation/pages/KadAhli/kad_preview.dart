import 'package:rikod_dev/core/utilis/pink_button.dart';
import 'package:flutter/material.dart';

import '../../../core/utilis/nav_utils.dart';
import '../Home/costum_button_nav.dart';
import 'kad_pembayaran.dart';

class KadPreview extends StatelessWidget {
  const KadPreview({super.key});

  final Color primaryColor = Colors.pink;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kad ahli"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 8),
            Center(
              child: Image.asset("assets/images/kad profile.png",
                   fit: BoxFit.fitWidth),
            ),
            const SizedBox(height: 8),
            const Text("Paparan Hadapan",
                style: TextStyle(fontWeight: FontWeight.w600,color: Colors.grey)),
            const SizedBox(height: 20),

            Center(
              child: Image.asset("assets/images/Kad Peniagaan.png",
                   fit: BoxFit.fitWidth),
            ),
            const SizedBox(height: 8),
            const Text("Paparan Belakang",
                style: TextStyle(fontWeight: FontWeight.w600,color: Colors.grey)),

            const Spacer(),
            Expanded(
              child: SizedBox(
                  height: 50,
                  child: CustomButton(text: 'Muat Turun', onPressed: () => Nav.to(CustomNavBarDemo()),)),
            )

          ],
        ),
      ),
    );
  }
}
