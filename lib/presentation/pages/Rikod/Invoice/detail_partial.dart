import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Invoice/tambah_pembayaran.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../SebutHarga/pdf.dart';
import 'log_pembayaran.dart';

class InvoiceDetailPartialPage extends StatelessWidget {
  const InvoiceDetailPartialPage({super.key});

  @override
  Widget build(BuildContext context) {
    void _showSuccessSheet() {
      showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Invoice berjaya dihasilkan!",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Pilih tindakan seterusnya",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 20),
                // Tombol Cetak
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: primaryColor, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      // Tambahkan fungsi cetak di sini
                    },
                    child: Text(
                      "CETAK",
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Tombol PDF
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: primaryColor, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Nav.to(JanaanPdfPage());
                      // Tambahkan fungsi generate PDF di sini
                    },
                    child: Text(
                      "JANA SEBUT HARGA PDF",
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Maklumat Pembeli
            Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage("assets/images/man_236832.png"),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Customer 1",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("58856886658"),
                      Text("Barang Dibeli : 4 Barang (2 Jenis)"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 🔹 Maklumat Lain-lain
            const Text(
              "Maklumat Lain-lain",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const InfoRow(title: "Tanggal Pembelian", value: "09-07-2025"),
            const InfoRow(title: "Kode Pembelian", value: "#RYS-001001024"),
            InfoRow(
              title: "Status Pembayaran",
              value: "PARTIAL",
              valueColor: Colors.green,
            ),
            const SizedBox(height: 20),

            // 🔹 Produk Dibeli
            const Text(
              "Produk Dibeli",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade100,
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage("assets/images/box.jpg"),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Pasu Bunga",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("Qty 2  •  RM90.00 x 2"),
                      ],
                    ),
                  ),
                  const Text(
                    "RM180.00",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            GapHeight.md,
            TextField(
              enabled: true,
              onTap: () => Nav.to(LogPembayaranPage()),
              decoration: InputDecoration(
                hintText: ' Telah di bayar(RM10.00)',
                suffixIcon: Icon(CupertinoIcons.forward),
              ),
            ),
            GapHeight.md,
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Nav.to(TambahPembayaranPage());
                },
                child: Text(
                  "Tambahkan Pembayaran",
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Spacer(),

            // 🔹 Ringkasan Pembayaran
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade50,
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  SummaryRow(title: "Jumlah Perbelanjaan", value: "RM180.00"),
                  SummaryRow(title: "Telah Dibayar", value: "RM0.00"),
                  Divider(),
                  SummaryRow(
                    title: "Perlu Dibayar",
                    value: "RM180.00",
                    valueColor: primaryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // 🔹 Tombol Bayar
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            backgroundColor: secondColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: _showSuccessSheet,
          child: const Text(
            "Buat Lunas",
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String title;
  final String value;
  final Color? valueColor;
  const InfoRow({
    super.key,
    required this.title,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(child: Text("${title} :")),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class SummaryRow extends StatelessWidget {
  final String title;
  final String value;
  final Color? valueColor;
  const SummaryRow({
    super.key,
    required this.title,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
