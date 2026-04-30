import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';

class CustomPopup {
  static void showComingSoon(BuildContext context) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 90,
        left: MediaQuery.of(context).size.width * 0.25,  // jarak kiri
        right: MediaQuery.of(context).size.width * 0.25, // jarak kanan
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/icon_primary.jpg",
                  width: 44,
                  height: 44,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    "Coming Soon",
                    overflow: TextOverflow.ellipsis, // supaya text tidak melebihi lebar container
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

          ),
        ),
      ),
    );

    // masukkan ke overlay
    overlay.insert(overlayEntry);

    // hilangkan setelah 2 detik
    Future.delayed(const Duration(seconds: 2), () {
      overlayEntry.remove();
    });
  }
}
