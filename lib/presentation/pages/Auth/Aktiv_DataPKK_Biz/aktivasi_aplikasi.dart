import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/constants/app_asset.dart';
import 'package:rikod_dev/core/constants/app_color.dart';

import '../Register/pilih_pakej.dart';

class AktivasiAplikasiPage extends StatelessWidget {
  const AktivasiAplikasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();

    // ambil ukuran layar
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.06, // padding kiri kanan 6% layar
            vertical: screenHeight * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              Image.asset(
                AppAsset.imgprimary,
                width: screenWidth * 0.5, // 50% dari lebar layar
              ),

              GapHeight.md,

              // Sertifikat contoh
              Image.asset(
                AppAsset.imgSijil,
                width: screenWidth * 0.65, // fleksibel
                fit: BoxFit.contain,
              ),

              GapHeight.xs,

              Text(
                "*contoh sijil keahlian DataPPK",
                style: TextStyle(
                  color: primaryColor,
                  fontSize: screenWidth * 0.03, // fleksibel
                ),
                textAlign: TextAlign.center,
              ),

              GapHeight.lg,

              // Card info + input
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(screenWidth * 0.05),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pengaktifan aplikasi untuk ahli DataPPK",
                      style: TextStyle(
                        fontSize: screenWidth * 0.045,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    GapHeight.sm,

                    Text(
                      "Sila masukkan no sijil keahlian anda untuk "
                          "mengaktifkan aplikasi Datappk Biz\n\n"
                          "Sijil keahlian boleh didapatkan di laman sesawang "
                          "DataPPK di pautan ",
                      style: TextStyle(fontSize: screenWidth * 0.035),
                    ),

                    // Link teks "Sini"
                    GestureDetector(
                      onTap: () {
                        // TODO: buka url ke halaman DataPPK
                      },
                      child: Text(
                        "Sini",
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          fontSize: screenWidth * 0.035,
                        ),
                      ),
                    ),

                    GapHeight.lg,

                    // TextField
                    TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "A - ",
                        hintStyle: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w800,
                          fontSize: screenWidth * 0.04,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.04,
                          vertical: screenHeight * 0.015,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                          BorderSide(color: primaryColor, width: 2),
                        ),
                      ),
                    ),

                    GapHeight.xxl,

                    // Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          padding: EdgeInsets.symmetric(
                            vertical: screenHeight * 0.02,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          Nav.to(PilihanPakejPage(type: 'aktivasi'));
                        },
                        child: Text(
                          "Aktifkan Aplikasi",
                          style: TextStyle(
                            fontSize: screenWidth * 0.04,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              GapHeight.xxl,
            ],
          ),
        ),
      ),
    );
  }
}
