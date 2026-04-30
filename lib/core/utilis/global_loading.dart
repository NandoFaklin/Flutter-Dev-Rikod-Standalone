import 'dart:async';
import 'package:flutter/material.dart';
import 'package:rikod_dev/core/constants/app_color.dart';

class GlobalLoading extends StatefulWidget {
  const GlobalLoading({super.key});

  @override
  State<GlobalLoading> createState() => _GlobalLoadingState();
}

class _GlobalLoadingState extends State<GlobalLoading>
    with SingleTickerProviderStateMixin {
  int dotCount = 1;
  Timer? timer;
  late AnimationController _controller;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    // animasi titik berputar terus
    timer = Timer.periodic(const Duration(milliseconds: 500), (t) {
      setState(() {
        dotCount = (dotCount % 3) + 1;
      });
    });

    // animasi opacity agar halus
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _opacity = Tween(begin: 0.5, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String dots = '.' * dotCount;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _opacity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/logoapp.png",height: 100,),
              const SizedBox(height: 20),
              Text(
                "Sedang Proses\nSila Tunggu$dots",
                textAlign: TextAlign.center,
                style:  TextStyle(
                  color: primaryColor,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
