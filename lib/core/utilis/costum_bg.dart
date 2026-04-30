import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';

enum BgImagePosition { top, center, bottom }

class CustomBackground extends StatelessWidget {
  final Widget child;
  final BgImagePosition position;

  const CustomBackground({
    super.key,
    required this.child,
    this.position = BgImagePosition.bottom, // default bawah
  });

  @override
  Widget build(BuildContext context) {
    Alignment alignment;

    switch (position) {
      case BgImagePosition.top:
        alignment = Alignment.topCenter;
        break;
      case BgImagePosition.center:
        alignment =  const Alignment(0.0, - 0.2);
        break;
      case BgImagePosition.bottom:
      default:
        alignment = Alignment.bottomCenter;
    }

    return Stack(
      children: [
        // Warna dasar
        Scaffold(
          body: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(color: primaryColor), // atas
              ),
              Expanded(
                flex: 1,
                child: Container(color: Colors.white), // bawah
              ),
            ],
          ),
        ),

        // Background image
        Positioned.fill(
          child: Align(
            alignment: alignment,
            child: Image.asset(
              "assets/images/bg.png",
              fit: BoxFit.fitWidth,
              width: MediaQuery.of(context).size.width,
            ),
          ),
        ),

        // Konten utama
        child,
      ],
    );
  }
}
