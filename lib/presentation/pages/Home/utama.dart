
import 'package:flutter/rendering.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:flutter/material.dart';
import 'fitur/Berita/berita_dashboard.dart';
import 'fitur/dashboard/MenuItem.dart';
import 'fitur/dashboard/berita_list.dart';
import 'fitur/dashboard/header.dart';
import 'fitur/dashboard/header_common_user.dart';

class Utama extends StatelessWidget {
  const Utama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              // HeaderCommon(),
              HeaderWithSearch(),
              SizedBox(height: 40),
              // SizedBox(height: 10),
              // WalletCard(balance: "RM 120.00"),
              SizedBox(height: 20),
              Text(
                'Pilih Keperluan anda',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 10),
              HomeMenu(),
              SizedBox(
                height: 10,
              ),
              Container(
                height: 100,
                width: double.infinity,
                color: Colors.black,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:  [
                  Text(
                    "Berita Terkini!",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () => Nav.to(BeritaDashboard()),
                    child: Text(
                      "Lihat semua >",
                      style: TextStyle(
                        color: Colors.pink,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                  height: 250,
                  child: BeritaList()),
            ],
          ),
        ),
      ),
    );
  }
}
