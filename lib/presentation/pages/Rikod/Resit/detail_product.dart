import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

class DetailProdukPage extends StatefulWidget {
  const DetailProdukPage({super.key});

  @override
  State<DetailProdukPage> createState() => _DetailProdukPageState();
}

class _DetailProdukPageState extends State<DetailProdukPage> {
  int jumlah = 1;
  final double harga = 70.0;

  @override
  Widget build(BuildContext context) {
    double total = jumlah * harga;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Detail Produk",style: TextStyle(color: Colors.white),),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,color: Colors.white,),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header produk
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.orange.shade100,
                  child: Image.asset('assets/images/box.jpg'),
                ),
                const SizedBox(width: 12),
                const Text(
                  "category 45",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Gambar produk
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/images/box.jpg", // ganti dengan gambar asset / network
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            /// Harga
            Text(
              "RM ${harga.toStringAsFixed(0)}",
              style:  TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            /// Deskripsi
            const Text(
              "new",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            const Divider(height: 24),

            /// Stepper jumlah
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (jumlah > 1) {
                      setState(() {
                        jumlah--;
                      });
                    }
                  },
                  icon: const Icon(Icons.remove, color: Colors.black87),
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.grey.shade300),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    jumlah.toString(),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      jumlah++;
                    });
                  },
                  icon: const Icon(Icons.add, color: Colors.black87),
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.grey.shade300),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Total harga
            Center(
              child: Text(
                "Jumlah: RM${total.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),

      /// Tombol bawah
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Nav.back();
            },
            child: const Text(
              "SIMPAN KE BAKUL",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
