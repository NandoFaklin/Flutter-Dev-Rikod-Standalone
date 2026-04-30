import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/TetapanPerniagaan/tetapan_perniagaan.dart';

import '../../data/provider/provider_auth.dart';
import '../constants/app_color.dart';


class WelcomePopup extends StatelessWidget {
  final VoidCallback onConfirm;

  const WelcomePopup({super.key, required this.onConfirm});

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
            "Welcome to Rikod",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            "Sila lengkapkan maklumat perniagaan anda terlebih dahulu.",
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed:  () {
              Nav.back();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:  Colors.white,
              minimumSize: const Size(double.infinity, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text("Later",style: TextStyle(color: primaryColor),),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed:  () {
              Nav.back();
              Nav.to(TetapanPerniaagan());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:  primaryColor,
              minimumSize: const Size(double.infinity, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text("Continue",style: TextStyle(color: Colors.white),),
          ),
        ],
      ),
    );
  }
}
