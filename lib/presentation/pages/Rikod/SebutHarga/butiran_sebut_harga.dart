import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';

class ButiranSebuthargaScreen extends StatelessWidget {
  const ButiranSebuthargaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Butiran Sebutharga",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      bottomNavigationBar: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: secondColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.zero,
                ),
              ),
              child: const Text(
                "Muat Turun PDF",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  barrierDismissible:
                      false, // agar tidak bisa ditutup dengan tap luar
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "RIKOD POS",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 16),
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 60,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Invois Berjaya dibuat!",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context); // Tutup dialog
                              // Arahkan ke laman invois (misalnya navigasi ke halaman lain)
                              // Navigator.pushNamed(context, '/invoisPage');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              minimumSize: const Size.fromHeight(45),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              "Pergi ke laman invois",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              // Kembali ke laman rekod
                              // Navigator.pop(context);
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: primaryColor,
                              side:  BorderSide(color: primaryColor),
                              minimumSize: const Size.fromHeight(45),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text("Kembali ke Laman Rikod"),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.zero,
                ),
              ),
              child: const Text(
                "Jana Invois",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Maklumat Pembeli
            const Text(
              "Maklumat Pembeli",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage("assets/images/man_236832.png"),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Imran",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("+6049721837"),
                      Text("Barang dibeli: 4 Barang (2 Jenis)"),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 30),

            // Maklumat Lain
            const Text(
              "Maklumat Lain",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("Tarikh Pembelian : 05.02.2023"),
            const Text("Kod Pembelian : IMN-39102031"),
            const Divider(height: 30),

            // Produk Dibeli
            const Text(
              "Produk Dibeli",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/package.png', // Gambar produk
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Basic Web UI Design (Training)",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("Jumlah dibeli: 3"),
                        SizedBox(height: 4),
                        Text("RM40.00", style: TextStyle(color: Colors.pink)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Jumlah pembayaran:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "RM40.00",
                  style: TextStyle(
                    color: Colors.pink,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
