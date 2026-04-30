import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

import 'butiran_sebut_harga.dart';


class RekodSebutHarga extends StatelessWidget {
  final List<Map<String, dynamic>> records = List.generate(3, (index) {
    return {
      "date": "12.30.2023",
      "no": "#PNN-39102031",
      "name": "Imran",
      "items": "4 Barang (2 Jenis)",
      "price": "RM100.00",
      "image": "assets/images/man_236832.png" // Ganti dengan URL gambar profil asli
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rekod Sebutharga",style: TextStyle(color: Colors.white),),
        backgroundColor: primaryColor,
        leading: GestureDetector(
            onTap: () => Nav.back(),
            child: Image.asset('assets/images/Logout.png')),

      ),
      body: ListView.builder(
        itemCount: records.length,
        itemBuilder: (context, index) {
          final record = records[index];
          return GestureDetector(
            onTap: () => Nav.to(ButiranSebuthargaScreen()),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${record["date"]}   ${record["no"]}"),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage(record["image"]),
                        radius: 30,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              record["name"],
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text("Barang dibeli: ${record["items"]}"),
                            const SizedBox(height: 4),
                            Text(
                              record["price"],
                              style: const TextStyle(
                                color: Colors.pink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );

        },
      ),
    );
  }
}
