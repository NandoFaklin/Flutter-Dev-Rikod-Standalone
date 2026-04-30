import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/presentation/pages/Settings/DeleteAcount/penghapusan_2.dart';
import 'package:flutter/material.dart';

import '../../../../core/utilis/nav_utils.dart';
import '../../../../core/utilis/pink_button.dart';
import '../../KadAhli/kad_pembayaran.dart';

class Penghapusan1 extends StatelessWidget {
  const Penghapusan1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Penghapusan Akaun"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset(
              "assets/images/logo-pink.png", // ganti dengan path logo-mu
              height: 180,
            ),
            const SizedBox(height: 20),
            const Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                  "Cras nisi lectus, sagittis eu porta non, fermentum a leo. "
                  "Donec pellentesque ex odio ut interdum. Fusce faucibus varius velit.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),



          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
            height: 50,
            child: CustomButton(text: 'Penghapusan akaun', onPressed: () => Nav.to(Penghapusan2()),)),
      ),
    );
  }
}
