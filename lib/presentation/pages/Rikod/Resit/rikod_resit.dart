import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

import 'maklumat_resit.dart';

// --- MODEL UNTUK DATA FILTER ---
class FilterCategory {
  final String name;
  final String imageAsset;

  FilterCategory({required this.name, required this.imageAsset});
}

// --- MODEL UNTUK DATA INVOICE (sama seperti sebelumnya) ---
class InvoiceRecord {
  final String date;
  final String no;
  final String name;
  final String items;
  final String price;
  final String image;

  InvoiceRecord({
    required this.date,
    required this.no,
    required this.name,
    required this.items,
    required this.price,
    required this.image,
  });
}

class RekodResitScreen extends StatefulWidget {
  const RekodResitScreen({super.key});

  @override
  State<RekodResitScreen> createState() => _RekodResitScreenState();
}

class _RekodResitScreenState extends State<RekodResitScreen> {
  // --- State untuk menyimpan filter yang aktif ---
  int _selectedIndex = 0;

  // --- Data untuk filter horizontal ---
  final List<FilterCategory> filterCategories = [
    FilterCategory(name: 'Semua Transaksi', imageAsset: 'assets/images/semua.png'),
    FilterCategory(name: 'Tunai', imageAsset: 'assets/images/tunai.png'),
    FilterCategory(name: 'Transaksi Bank', imageAsset: 'assets/images/bank.png'),
    FilterCategory(name: 'Jualan Terbatal', imageAsset: 'assets/images/batal.png'),
  ];

  // --- Data untuk daftar transaksi ---
  final List<InvoiceRecord> records = List.generate(5, (index) {
    return InvoiceRecord(
      date: "12.30.2023",
      no: "#IMN-391021031",
      name: "Imran",
      items: "4 Barang (2 Jenis)",
      price: "RM100.00",
      image: "assets/images/man_236832.png",
    );
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFD9006C);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rekod Resit", style: TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                'All Trans',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // --- WIDGET UNTUK FILTER HORIZONTAL ---
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: SizedBox(
              height: 45, // Tentukan tinggi untuk area filter
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filterCategories.length,
                itemBuilder: (context, index) {
                  final category = filterCategories[index];
                  final bool isSelected = _selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                      // Di sini Anda bisa menambahkan logika untuk filter data
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor.withOpacity(0.1) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? primaryColor : Colors.grey.shade300,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            category.imageAsset,
                            height: 20,
                            width: 20,
                            // Beri warna pada ikon sesuai status terpilih
                            color: isSelected ? primaryColor : Colors.grey.shade600,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            category.name,
                            style: TextStyle(
                              color: isSelected ? primaryColor : Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // --- WIDGET UNTUK DAFTAR TRANSAKSI ---
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: records.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                    // onTap: () => Nav.to(MaklumatResit()),
                    child: InvoiceCardUpdated(record: records[index]));
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- CARD TRANSAKSI YANG SUDAH DIUPDATE DENGAN TOMBOL BANK ---
class InvoiceCardUpdated extends StatelessWidget {
  final InvoiceRecord record;

  const InvoiceCardUpdated({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          // Baris pertama untuk tanggal, nomor, dan tombol bank
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${record.date}   ${record.no}",
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                    backgroundColor: ungumudaColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
                ),
                child:  Text('Bank', style: TextStyle(color: secondColor, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Baris kedua untuk avatar dan detail
          Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(record.image),
                radius: 28,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text("Barang dibeli: ${record.items}", style: TextStyle(color: Colors.grey[700])),
                    const SizedBox(height: 4),
                    Text(
                      record.price,
                      style: const TextStyle(
                        color: Color(0xFFD9006C),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}