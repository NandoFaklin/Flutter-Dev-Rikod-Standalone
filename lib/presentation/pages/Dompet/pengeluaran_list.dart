import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/presentation/pages/Dompet/tambahkan_pengeluaran.dart';
import 'package:flutter/material.dart';

import '../../../core/utilis/nav_utils.dart';

class PengeluaranList extends StatelessWidget {
  const PengeluaranList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> transactions = [
      {
        "date": "29-12-2024",
        "amount": "RM90,000.00",
        "title": "f",
        "subtitle": "f",
        "image": null,
      },
      {
        "date": "05-11-2023",
        "amount": "RM85.00",
        "title": "c",
        "subtitle": "xc",
        "image": null,
      },
      {
        "date": "28-07-2023",
        "amount": "RM20.00",
        "title": "cvv",
        "subtitle": "vvv",
        "image": null,
      },
      {
        "date": "19-06-2023",
        "amount": "RM20.00",
        "title": "tes",
        "subtitle": "cv",
        "image": null,
      },
      {
        "date": "19-06-2023",
        "amount": "RM300.00",
        "title": "",
        "subtitle": "",
        "image": null,
      },
    ];

    return Scaffold(
      body: Column(
        children: [
          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),

          // 📜 List Transaksi
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final tx = transactions[index];
                return ListTile(
                  onTap: () => Nav.to(TambahPengeluaranPage()),
                  leading: tx["image"] == null
                      ? Image.asset(
                    "assets/images/box.jpg", // fallback
                    width: 50,
                    height: 50,
                  )
                      : Image.network(tx["image"]),
                  title: Text(
                    tx["amount"],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tx["title"]),
                      Text(tx["subtitle"]),
                    ],
                  ),
                  trailing: Text(tx["date"]),
                );
              },
            ),
          ),
        ],
      ),

      // ➕ Floating Action Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        onPressed: () {
          // Aksi tambah data
        },
        child: const Icon(Icons.add,color: Colors.white,),
      ),
    );
  }
}
