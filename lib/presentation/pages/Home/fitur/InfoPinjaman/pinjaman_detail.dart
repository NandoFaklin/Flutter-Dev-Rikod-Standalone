import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';

class PinjamanDetail extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final String content;
  final String image;

  const PinjamanDetail({
    super.key,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.content,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'Maklumat Pinjaman',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white, // <-- ini bikin ikon back jadi putih
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Konten
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gambar utama
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        image,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Judul + tanggal
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(subtitle,
                                style: const TextStyle(color: Colors.grey)),
                            Text(
                              date,
                              style: const TextStyle(color: Colors.grey),
                            )
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Isi berita
                    Text(
                      content,
                      style: const TextStyle(fontSize: 15, height: 1.5),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
