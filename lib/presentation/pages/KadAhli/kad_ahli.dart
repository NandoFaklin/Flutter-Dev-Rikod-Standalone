import 'dart:io';

import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/data/provider/provider_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

import '../../../core/network/base_url.dart';

class KadAhli extends StatefulWidget {
  const KadAhli({super.key});

  @override
  State<KadAhli> createState() => _KadAhliState();
}

class _KadAhliState extends State<KadAhli> {
  String? pdfPath;
  bool isLoadingPdf = true;

  double downloadProgress = 0.0;
  bool isDownloading = false;
  bool isDownloaded = false;

  @override
  void initState() {
    super.initState();

    // Load provider data
    Future.microtask(() {
      Provider.of<ProviderAuth>(context, listen: false)
          .getKadUsahawan(context);
    });

    // Load PDF for preview
    loadPdf();
  }

  // 🔥 Load PDF from API (for preview)
  Future<void> loadPdf() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final filePath =
          "${dir.path}/kad_ahli_preview_${dataGlobal.user?.idUser}.pdf";

      final dio = Dio();
      final response = await dio.get(
        Api.getrKadUsahawan2(dataGlobal.user?.idUser),
        options: Options(responseType: ResponseType.bytes),
      );

      final file = File(filePath);
      await file.writeAsBytes(response.data);

      setState(() {
        pdfPath = filePath;
        isLoadingPdf = false;
      });
    } catch (e) {
      setState(() {
        isLoadingPdf = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal memuat PDF: $e")),
      );
    }
  }

  // 🔥 Download PDF (for user)
  Future<void> downloadKad() async {
    try {
      setState(() {
        isDownloading = true;
        downloadProgress = 0.0;
      });

      final dir = await getApplicationDocumentsDirectory();
      final savePath =
          "${dir.path}/kad_ahli_${dataGlobal.user?.idUser}.pdf";

      final dio = Dio();

      await dio.download(
        Api.downloadKadUsahawan2(dataGlobal.user?.idUser),
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            setState(() {
              downloadProgress = received / total;
            });
          }
        },
      );

      setState(() {
        isDownloading = false;
        isDownloaded = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Download selesai!\nDisimpan di: $savePath"),
        ),
      );
    } catch (e) {
      setState(() {
        isDownloading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal download: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kad Ahli"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Consumer<ProviderAuth>(
        builder: (context, value, child) {
          if (value.isLoading || isLoadingPdf) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Fungsi Kad Usahawan",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  const Text("1. Digital ID"),
                  const Text("2. Mudah Dicetak"),
                  const Text("3. Web Katalog"),
                  const SizedBox(height: 12),

                  // 📄 PDF VIEW
                  Container(
                    height: 550,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: pdfPath == null
                        ? const Center(child: Text("PDF tidak tersedia"))
                        : Container(
                      height: 550,
                      width: double.infinity,
                      child: RotatedBox(
                        quarterTurns: 1, // ⬅️ PUTAR 90°
                        child: PDFView(
                          filePath: pdfPath!,
                          enableSwipe: true,
                          swipeHorizontal: true,
                          autoSpacing: false,
                          pageFling: true,
                          onError: (error) {
                            debugPrint(error.toString());
                          },
                        ),
                      ),
                    ),

                  ),
                ],
              ),
            ),
          );
        },
      ),

      // ⬇️ DOWNLOAD BUTTON
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            padding:
            const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: isDownloading ? null : downloadKad,
          child: isDownloading
              ? Text(
            "Downloading ${(downloadProgress * 100).toStringAsFixed(0)}%",
          )
              : isDownloaded
              ? const Text("Downloaded")
              : const Text("Download Kad PDF"),
        ),
      ),
    );
  }
}
