import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../data/provider/provider_news.dart';
import 'package:flutter_html/flutter_html.dart';

class DetailBerita extends StatefulWidget {
  final String title; // title dikirim dari list berita
  final String type; // title dikirim dari list berita

  const DetailBerita({
    super.key,
    required this.title,
    required this.type,
  });

  @override
  State<DetailBerita> createState() => _DetailBeritaState();
}

class _DetailBeritaState extends State<DetailBerita> {
  @override
  void initState() {
    super.initState();
    // panggil API detail saat halaman dibuka
    Future.microtask(() {
      context.read<ProviderNews>().getDetailNews(context, widget.title);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderNews>();
    final detail = provider.detailResponse?.data;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title:  Text(
          widget.type,
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: provider.isLoadingDetail
            ? const Center(child: CircularProgressIndicator())
            : detail == null
            ? const Center(
          child: Text("Tiada data berita ditemukan"),
        )
            : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                        detail.coverUrl ?? "",
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image_not_supported),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Judul + tanggal
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          detail.title ?? "-",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              detail.categories.first ?? "-",
                              style:
                              const TextStyle(color: Colors.grey),
                            ),
                            Text(
                              detail.createdAt ?? "-",
                              style:
                              const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Isi berita
                    Html(
                      data: detail.content ?? "-",
                      style: {
                        "body": Style(
            fontSize: FontSize(15.0),
            lineHeight: LineHeight(1.5),
                        ),
                      },)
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
