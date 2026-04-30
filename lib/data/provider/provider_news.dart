import 'package:flutter/material.dart';
import 'package:rikod_dev/core/exceptions/either.dart';
import 'package:rikod_dev/core/exceptions/failure.dart';
import 'package:rikod_dev/data/model/news/res_detail_news.dart';
import 'package:rikod_dev/data/model/news/res_news.dart';

import '../repositories/repository_news.dart';

class ProviderNews extends ChangeNotifier {
  final RepoNews repo = RepoNews();

  //== Loading states
  bool isLoadingNews = false;
  bool isLoadingDetail = false;

  //== Responses
  ResGetNews? newsResponse;
  ResGetDetailNews? detailResponse;

  //== Mendapatkan list berita
  Future<void> getNews(BuildContext context) async {
    isLoadingNews = true;
    notifyListeners();

    Either<Failure, ResGetNews> response = await repo.GetNews();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil list berita: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mengambil berita: ${e.message}")),
        );
      },
      success: (res) {
        newsResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data.length} berita");
      },
    );

    isLoadingNews = false;
    notifyListeners();
  }

  //== Mendapatkan detail berita berdasarkan slug/title
  Future<void> getDetailNews(BuildContext context, String slug) async {
    isLoadingDetail = true;
    notifyListeners();

    final response = await repo.GetDetailNews(slug);

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil detail berita: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mengambil detail berita: ${e.message}")),
        );
      },
      success: (res) {
        detailResponse = res;
        debugPrint("📰 Detail berita: ${res.data?.title}");
      },
    );

    isLoadingDetail = false;
    notifyListeners();
  }


  //== Untuk reset data detail (opsional, berguna saat pindah halaman)
  void clearDetail() {
    detailResponse = null;
    notifyListeners();
  }
}
