import 'dart:convert';

import 'package:rikod_dev/presentation/pages/Auth/welcome_page.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:rikod_dev/presentation/pages/onBoarding/on_Boarding1.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import '../../../core/constants/app_asset.dart';
import '../../../core/constants/app_color.dart';
import '../../../core/utilis/prefs.dart';
import '../../../data/data_source/data_global.dart';
import '../../../data/model/auth/res_login.dart';
import '../Home/costum_button_nav.dart';

final PrefsUtils prefs = PrefsUtils();

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _dotsController;
  late AnimationController _circleController;
  late AnimationController _expandController;
  late AnimationController _logoController;

  @override
  void initState() {
    super.initState();

    // step 1: bola kecil
    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    // step 2: lingkaran besar (pop)
    _circleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // step 3: lingkaran melebar jadi background
    _expandController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    // step 4: logo pop-up
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // setelah bola menyatu → lingkaran besar pop
    _dotsController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _circleController.forward();
        _logoController.forward(); // ⬅️ gambar ikut pop saat lingkaran besar muncul
      }
    });

    // setelah lingkaran pop selesai → expand background
    _circleController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _expandController.forward();
      }
    });

    // pindah halaman setelah semua animasi selesai
    // Timer splash
    Timer(const Duration(seconds: 4), () async {
      // Ambil token dan user dari SharedPreferences
      String? token = await prefs.get<String>('token');
      String? userJson = await prefs.get<String>('user');
      String? loginJson = await prefs.get<String>('login');

      if (userJson != null && loginJson != null) {
        // Set data global
        // dataGlobal.setToken(token);
        dataGlobal.setUser(User.fromJson(jsonDecode(userJson)));
        dataGlobal.setLoginData(ResLogin.fromJson(jsonDecode(loginJson)));

        // Langsung ke halaman utama
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => RekodDashboard()),
        );
      } else {
        // Belum login, lanjut ke onboarding/login
        SharedPreferences prefs = await SharedPreferences.getInstance();
        bool hasSeenOnboarding = prefs.getBool('onboarding_seen') ?? false;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const WelcomePage()), // ganti sesuai login page kamu
        );
      }
    });
  }

  @override
  void dispose() {
    _dotsController.dispose();
    _circleController.dispose();
    _expandController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _dotsController,
        _circleController,
        _expandController,
        _logoController,
      ]),
      builder: (context, child) {
        return Scaffold(
          body: Stack(
            alignment: Alignment.center,
            children: [
              // background putih default
              Container(color: primaryColor),

              // lingkaran besar → pop lalu expand jadi background
              if (_circleController.value > 0 || _expandController.value > 0)
                Transform.scale(
                  scale: (1 +
                      5 *
                          Curves.easeOutBack.transform(
                            _circleController.value,
                          )) +
                      (size.width *
                          2 /
                          80 *
                          Curves.easeOut.transform(_expandController.value)),
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

              // bola-bola kecil (muncul sebelum lingkaran besar)
              if (_circleController.value == 0)
                ..._buildDots(_dotsController.value),

              // logo muncul sekali bareng lingkaran besar
              if (_logoController.value > 0)
                Transform.scale(
                  scale: Curves.elasticOut.transform(_logoController.value),
                  child: Image.asset(
                    AppAsset.imgSplashScreen,
                    width: 250,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildDots(double t) {
    final positions = [
      const Offset(-80, -60),
      const Offset(80, -60),
      const Offset(-80, 60),
      const Offset(80, 60),
      const Offset(0, 100),
    ];

    return positions.map((pos) {
      return Transform.translate(
        offset: pos * (1 - t),
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      );
    }).toList();
  }
}
