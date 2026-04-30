import 'dart:async';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

import '../../Home/costum_button_nav.dart';

class Penghapusan3 extends StatefulWidget {
  const Penghapusan3({super.key});

  @override
  State<Penghapusan3> createState() => _Penghapusan3State();
}

class _Penghapusan3State extends State<Penghapusan3> {
  int counter = 5;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (counter > 1) {
        setState(() => counter--);
      } else {
        t.cancel();
        Nav.toAll(CustomNavBarDemo());
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 46,horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                "assets/images/logo-pink.png", // ganti dengan path logo-mu
                height: 180,
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: const Text(
                "VERFIKIKASI EMEL DIHANTAR",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Emel akan dihantar ke Fk***@gmail.com untuk pengesahan "
                  "penghapusan data anda, sila semak dan ikut arahan diberikan",
              textAlign: TextAlign.start,
              style: TextStyle(color: Colors.black45),
            ),
            const SizedBox(height: 230),
            Text("Laman ini akan ditutup pada $counter saat",),
          ],
        ),
      ),
    );
  }
}
