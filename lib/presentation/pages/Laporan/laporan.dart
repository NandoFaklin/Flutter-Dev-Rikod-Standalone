import 'package:flutter/material.dart';
import '../Home/costum_button_nav.dart';

class LaporanPage extends StatelessWidget {
  const LaporanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Laporan",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian laporan niaga
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Laporan Niaga",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("Ubah Sasaran"),
                ),
              ],
            ),
            const SizedBox(height: 10),

            _buildCard(
              title: "JUMLAH PENDAPATAN",
              value: "RM0.00",
              progressText: "75% menuju sasaran (RM200.00)",
              progressValue: 0.75,
            ),
            const SizedBox(height: 12),
            _buildCard(
              title: "JUMLAH RESIT",
              value: "0 Receipts",
              progressText: "50% menuju sasaran (6 Resit)",
              progressValue: 0.5,
            ),
            const SizedBox(height: 20),

            // Bagian laporan lainnya
            const Text(
              "Laporan Lainnya",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildSimpleCard("WANG DIMILIKI", "RM0.00", subtitle: "Clearance : RM0.00"),
            _buildSimpleCard("TRANSAKSI ONLINE", "RM0.00", subtitle: "Clearance : RM0.00"),
            _buildSimpleCard("SEBUT HARGA", "RM0.00"),
            _buildSimpleCard("TAGIHAN/BELUM DIBAYAR", "RM0.00"),
            _buildSimpleCard("PEMBAYARAN TERBATAL", "RM0.00"),
            _buildSimpleCard("KEMASUKAN", "RM0.00"),
            _buildSimpleCard("PENGELUARAN", "RM0.00"),
          ],
        ),
      ),
    );
  }

  // Card dengan progress bar
  Widget _buildCard({
    required String title,
    required String value,
    required String progressText,
    required double progressValue,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(progressText, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progressValue,
              backgroundColor: Colors.pink.shade100,
              color: Colors.pink.shade800,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }

  // Card simple tanpa progress bar
  Widget _buildSimpleCard(String title, String value, {String? subtitle}) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
