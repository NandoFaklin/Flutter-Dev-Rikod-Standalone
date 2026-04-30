import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Costumer/senarai_costumer.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SebutHarga/pdf.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';

class TransaksiAkhirPage extends StatefulWidget {
  const TransaksiAkhirPage({super.key});

  @override
  State<TransaksiAkhirPage> createState() => _TransaksiAkhirPageState();
}

class _TransaksiAkhirPageState extends State<TransaksiAkhirPage> {
  final TextEditingController remarkController = TextEditingController();
  bool tanpaDataPelanggan = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Transaksi Akhir",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search pelanggan
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: "Cari Pelanggan",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: () {
                      Nav.to(SenaraiCostumer());
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Checkbox tanpa data pelanggan
            Row(
              children: [
                Checkbox(
                  value: tanpaDataPelanggan,
                  activeColor: primaryColor,
                  onChanged: (value) {
                    setState(() {
                      tanpaDataPelanggan = value ?? false;
                    });
                  },
                ),
                 Text(
                  "Tidak perlukan data pelanggan",
                  style: TextStyle(color: primaryColor),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Terma & syarat
            const Text("Terma dan Syarat"),
            const SizedBox(height: 6),
            TextField(
              controller: remarkController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Masukkan catatan / remark",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const Spacer(),

            // Jumlah Keseluruhan
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Jumlah Keseluruhan :", style: TextStyle(fontSize: 14)),
                SizedBox(height: 4),
                Text(
                  "RM40.36",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Tombol
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _showSuccessSheet,
                child: const Text(
                  "JANA SEBUT HARGA",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }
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
                "Sebut Harga berjaya dihasilkan!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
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
                    icon: Icons.picture_as_pdf,
                    label: "Resit PDF",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 24),
                  _buildMenuItem(
                    icon: Icons.receipt_long,
                    label: "Jana Ivois",
                    onTap: () {
                      Nav.to(JanaanPdfPage());

                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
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
          )
        ],
      ),
    );
  }

}


