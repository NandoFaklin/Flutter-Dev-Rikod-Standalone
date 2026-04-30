import 'dart:io';
import 'package:rikod_dev/presentation/pages/Auth/Register/pilih_pakej.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import '../../../../core/constants/app_asset.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/constants/gap.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../../../../data/provider/provider_sijil.dart';


class SijilKeahlianPage extends StatelessWidget {
  const SijilKeahlianPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Panggil provider untuk load nomor dan PDF
    final provider = Provider.of<ProviderSijil>(context, listen: false);
    if (provider.noSijilResponse == null) {
      provider.getNoSijil(context);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AppAsset.imgprimary, width: 200),
          
              const SizedBox(height: 20),
          
              // Tampilkan PDF atau fallback gambar
              Consumer<ProviderSijil>(
                builder: (context, provider, _) {
                  if (provider.isLoadingImageSijil) {
                    return SizedBox(
                      width: 200,
                      height: 200,
                      child: Center(
                        child: CircularProgressIndicator(color: primaryColor),
                      ),
                    );
                  } else if (provider.imageSijilBytes != null) {
                    return FutureBuilder<File>(
                      future: provider.writePdfTemp(provider.imageSijilBytes!),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return SizedBox(
                            width: 200,
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(color: primaryColor),
                            ),
                          );
                        } else if (snapshot.hasData) {
                          return SizedBox(
                            height: 300,
                            child: PDFView(
                              filePath: snapshot.data!.path,
                            ),
                          );
                        } else {
                          return Image.asset(AppAsset.imgSijil, width: 200);
                        }
                      },
                    );
                  } else {
                    return Image.asset(AppAsset.imgSijil, width: 200);
                  }
                },
              ),
          
              SizedBox(height: 20,),
          
              // Tombol download
              // Tombol download
              Consumer<ProviderSijil>(
                builder: (context, provider, _) {
                  return Column(
                    children: [
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: primaryColor, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: provider.imageSijilBytes == null
                            ? null
                            : () async {
                          final file = await provider.downloadPdf(context);
                          if (file != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("PDF berjaya dimuat turun: ${file.path}")),
                            );
                          }
                        },
                        icon: Icon(Icons.download, color: primaryColor),
                        label: Text(
                          "Muat Turun Sijil Ahli",
                          style: TextStyle(color: primaryColor),
                        ),
                      ),
                      if (provider.isDownloading) ...[
                        const SizedBox(height: 10),
                        const LinearProgressIndicator(), // indikator download
                      ]
                    ],
                  );
                },
              ),


              SizedBox(height: 20,),

              // Card info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    const Text(
                      "No Sijil Keahlian",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Consumer<ProviderSijil>(
                      builder: (context, provider, _) {
                        return Text(
                          provider.noSijilResponse?.data?.sijilNo ??
                              "Memuat nomor sijil...",
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "No sijil keahlian ini adalah unik untuk setiap ahli. "
                          "No ini digunakan untuk mengaktifkan fungsi-fungsi Datappk",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(padding: EdgeInsetsGeometry.all(10),
      child:  SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: () {
            Nav.to(PilihanPakejPage(type: "register"));
          },
          child: const Text(
            "Aktifkan Aplikasi",
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ),
      ),
    );
  }
}

