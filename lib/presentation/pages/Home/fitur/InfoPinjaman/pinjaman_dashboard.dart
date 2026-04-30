import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/utilis/global_loading.dart';
import '../../../../../data/provider/provider_news.dart';
import '../Berita/detail_berita.dart';
import '../InfoLesenNiaga/lesen_detail.dart';
import 'pinjaman_detail.dart';

class PinjamanDashboard extends StatefulWidget {
  const PinjamanDashboard({super.key});

  @override
  State<PinjamanDashboard> createState() => _PinjamanDashboardState();
}

class _PinjamanDashboardState extends State<PinjamanDashboard> {
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<ProviderNews>(context, listen: false).getNews(context));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'Info Pinjaman',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Consumer<ProviderNews>(
          builder: (context, provider, child) {
            if (provider.isLoadingNews) {
              return const GlobalLoading();
            }

            final allNews = provider.newsResponse?.data ?? [];

            // Filter hanya kategori "lesen"
            final lesenNews = allNews.where((item) {
              final category = item.categories.isNotEmpty
                  ? item.categories.first.toLowerCase()
                  : '';
              return category == 'pinjaman' &&
                  item.title.toLowerCase().contains(searchQuery.toLowerCase());
            }).toList();

            if (lesenNews.isEmpty) {
              return const Center(
                child: Text("Belum ada info lesen tersedia."),
              );
            }

            return Column(
              children: [
                // Search Bar
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Carian",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() => searchQuery = value);
                    },
                  ),
                ),

                // List berita kategori "lesen"
                Expanded(
                  child: ListView.builder(
                    itemCount: lesenNews.length,
                    itemBuilder: (context, index) {
                      final news = lesenNews[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: GestureDetector(
                          onTap: () async {
                            await provider.getDetailNews(context, news.slug);

                            final detail = provider.detailResponse?.data;
                            if (detail != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailBerita(
                                    title: detail?.slug ?? "",
                                    type: 'Maklumat Pinjaman',
                                  ),
                                ),
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Thumbnail
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    news.coverUrl,
                                    width: 140,
                                    height: 100,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Container(
                                          width: 140,
                                          height: 100,
                                          color: Colors.grey[300],
                                          child:
                                          const Icon(Icons.image_not_supported),
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 10),

                                // Text Info
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          news.title,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              news.categories.isNotEmpty
                                                  ? news.categories.first
                                                  : '-',
                                              style: const TextStyle(
                                                  color: Colors.grey),
                                            ),
                                            Text(
                                              news.createdAt,
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          news.excerpt,
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                          style:
                                          const TextStyle(fontSize: 11),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}