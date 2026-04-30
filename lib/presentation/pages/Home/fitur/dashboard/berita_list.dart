import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../data/provider/provider_news.dart';
import '../Berita/detail_berita.dart';

class BeritaList extends StatefulWidget {
  const BeritaList({super.key});

  @override
  State<BeritaList> createState() => _BeritaListState();
}

class _BeritaListState extends State<BeritaList> {
  @override
  void initState() {
    super.initState();
    // panggil API berita saat widget pertama kali dibuat
    Future.microtask(() {
      context.read<ProviderNews>().getNews(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderNews>();
    final newsList = provider.newsResponse?.data ?? [];

    if (provider.isLoadingNews) {
      return const Center(child: CircularProgressIndicator());
    }

    if (newsList.isEmpty) {
      return const Center(
        child: Text("Tiada berita ditemukan"),
      );
    }

    // tampilkan max 6 berita
    final limitedList =
    newsList.length > 6 ? newsList.take(6).toList() : newsList;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: limitedList.length,
      itemBuilder: (context, index) {
        final berita = limitedList[index];
        return GestureDetector(
          onTap: () {
            Nav.to(DetailBerita(title: berita.slug ?? "",type: 'Maklumat Berita',));
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar berita
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    berita.coverUrl ?? "",
                    width: 100,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image_not_supported, size: 50),
                  ),
                ),
                const SizedBox(width: 12),

                // Judul + deskripsi
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        berita.title ?? "-",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        berita.excerpt ?? "-",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
