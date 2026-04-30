import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';

class PembayaranInvoice extends StatelessWidget {
  const PembayaranInvoice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Butiran Invois",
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
      body: Padding(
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
                      children: [
                        const Text(
                          "Basic Web UI Design (Training)",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Text("Jumlah dibeli: 3"),
                        const SizedBox(height: 4),
                        Text("RM40.00", style: TextStyle(color: primaryColor)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const SizedBox(height: 16),

            /// Gambar bukti
            _buildActionRow("Gambar bukti", "Pilih Gambar", onTap: () {}),

            const SizedBox(height: 12),

            /// Tandatangan
            _buildActionRow("Tandatangan", "Tandatangan", onTap: () {}),

            Spacer(),
            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Jumlah pembayaran:",
                  style: TextStyle(fontWeight: FontWeight.w600,color: Colors.grey),
                ),
                Text(
                  "RM40.00",
                  style: TextStyle(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 22
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );





  }
  Widget _buildActionRow(String label, String actionText, {VoidCallback? onTap}) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          InkWell(
            onTap: onTap,
            child: Text(
              actionText,
              style: const TextStyle(
                color: Colors.pink,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


