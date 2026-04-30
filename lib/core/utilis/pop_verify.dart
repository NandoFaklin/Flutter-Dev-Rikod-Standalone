import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/provider/provider_auth.dart';
import '../constants/app_color.dart';


class VerifyPopup extends StatelessWidget {
  final VoidCallback onConfirm;

  const VerifyPopup({super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/logoapp.png',
            width: 140,
            height: 140,
          ),
          const SizedBox(height: 20),
          const Text(
            "Selamat Datang User Rikod",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            "Sila Verify emel dahulu",
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Consumer<ProviderAuth>(
           builder: (context, value, child) {
             return ElevatedButton(
               onPressed:  value.isLoadingSendEmail ? null :onConfirm,
               style: ElevatedButton.styleFrom(
                 backgroundColor: value.isLoadingSendEmail ? Colors.grey : primaryColor,
                 minimumSize: const Size(double.infinity, 45),
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(10),
                 ),
               ),
               child: const Text("Verify emel",style: TextStyle(color: Colors.white),),
             );
           },
          ),
        ],
      ),
    );
  }
}
