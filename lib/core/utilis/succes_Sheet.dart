import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:flutter/material.dart';

import '../../presentation/pages/Home/costum_button_nav.dart';
import '../../presentation/pages/Rikod/SebutHarga/pdf.dart';
import '../constants/app_color.dart';
import 'ads_nav_helper.dart';
import 'nav_utils.dart';

class SuccessSheet extends StatelessWidget {
  final int? id; // optional id, bisa null
  final String? title; // optional id, bisa null

  const SuccessSheet({super.key, this.id, this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "${title} berjaya dihasilkan!",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          const Text(
            "Pilih tindakan seterusnya",
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildMenuItem(
                icon: Icons.home,
                label: "Kembali ke home",
                onTap: () {
                  // DEBUG LOG
                  final isPremium = dataGlobal.resCheckRikod?.isFree;
                  print("--- DEBUG SUCCESS SHEET ---");
                  print("Button: Kembali ke home");
                  print("Is Login Data Null? ${dataGlobal.resCheckRikod == null}");
                  print("Is Free User? $isPremium");

                  if (isPremium == true) {
                    print("Status: User Gratis, mencoba menampilkan iklan...");
                    AdsHelper.showAdAndThenNavigate(() {
                      print("Navigating to Home after Ad/Fallback");
                      Nav.toAll(CustomNavBarDemo());
                    });
                  } else {
                    print("Status: User Premium, langsung navigasi.");
                    Nav.toAll(CustomNavBarDemo());
                  }
                },
              ),
              const SizedBox(width: 24),

              _buildMenuItem(
                icon: Icons.picture_as_pdf,
                label: "Jana $title",
                onTap: () {
                  final isPremium = dataGlobal.resCheckRikod?.isFree;
                  print("--- DEBUG SUCCESS SHEET ---");
                  print("Button: Kembali ke home");
                  print("Is Login Data Null? ${dataGlobal.resCheckRikod == null}");
                  print("Is Free User? $isPremium");
                  if (isPremium == true) {
                    print("Status: User Gratis, mencoba menampilkan iklan...");
                    AdsHelper.showAdAndThenNavigate(() {
                      print("Navigating to Home after Ad/Fallback");
                      Nav.toAll(JanaanPdfPage(id: id));
                    });
                  } else {
                    print("Status: User Premium, langsung navigasi.");
                    Nav.toAll(JanaanPdfPage(id: id));
                    debugPrint(dataGlobal.profileData?.ispremium);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: ungumudaColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryColor, size: 40),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
