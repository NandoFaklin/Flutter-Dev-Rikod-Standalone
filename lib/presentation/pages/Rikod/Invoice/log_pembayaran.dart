import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Invoice/tambah_pembayaran.dart';
import 'package:flutter/material.dart';

class LogPembayaranPage extends StatelessWidget {
  const LogPembayaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data
    final String tanggal = "2025-09-11 12:52:51";
    final String metode = "CASH";
    final double jumlah = 10.00;
    final String bukti = "Tidak ada";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Log Pembayaran"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tanggal & Metode
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  tanggal,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: ungumudaColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    metode,
                    style:  TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: secondColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Jumlah
            Text(
              "RM${jumlah.toStringAsFixed(2)}",
              style:  TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            // Bukti & Tanda tangan
            Row(
              children: [
                const Text(
                  "Bukti dan Tanda Tangan: ",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                Text(
                  bukti,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            GapHeight.md,
            // Tombol Tambahkan Pembayaran
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side:  BorderSide(color: primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Nav.to(TambahPembayaranPage());
                },
                child:  Text(
                  "Tambahkan Pembayaran",
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
