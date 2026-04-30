import 'dart:async';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/presentation/pages/Auth/Register/sijil_keahlian.dart';
import 'package:flutter/material.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  int dotCount = 1;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    // Animasi titik-titik
    timer = Timer.periodic(const Duration(milliseconds: 500), (t) {
      setState(() {
        dotCount = (dotCount % 3) + 1; // 1 → 2 → 3 → balik lagi
      });
    });

    // Navigasi setelah 2 detik
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        timer?.cancel(); // stop animasi
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const SijilKeahlianPage()),
        );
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
    String dots = '.' * dotCount;

    return Scaffold(
      backgroundColor: primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo_ppk.png"),
            Text(
              "Sedang Proses\nSila Tunggu$dots",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            )
          ],
        ),
      ),
    );
  }
}
