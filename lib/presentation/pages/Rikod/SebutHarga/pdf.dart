import 'dart:io';

import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/provider/provider_rikod.dart';
import 'package:rikod_dev/presentation/pages/Home/costum_button_nav.dart';
import 'package:rikod_dev/presentation/pages/Home/utama.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/pdf.dart';
import 'package:share_plus/share_plus.dart';

class JanaanPdfPage extends StatelessWidget {
  final int? id; // optional id, bisa null
  final String? type; // optional id, bisa null
  const JanaanPdfPage({super.key, this.id,this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${type ?? ""} PDF",style: const TextStyle(color: Colors.white),),
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back,color: Colors.white,),
        //   onPressed: () => Navigator.pop(context),
        // ),
        backgroundColor: primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Bagian tengah: icon PDF
            Column(
              children: [
                const SizedBox(height: 40),
                Image.asset(
                  "assets/images/icon-pdf.png", // ganti dengan icon PDF kamu
                  height: 220,
                ),
                const SizedBox(height: 40),
                // Tombol buka PDF
                Consumer<ProviderRikod>(
                 builder: (context, provider, child) {
                   return SizedBox(
                     width: double.infinity,
                     child: ElevatedButton(
                       style: ElevatedButton.styleFrom(
                         backgroundColor: primaryColor,
                         padding: const EdgeInsets.symmetric(vertical: 14),
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(12),
                         ),
                       ),
                       onPressed: () async {
                         if (provider.imageSijilBytes != null) {
                           final file = await provider.writePdfTemp(provider.imageSijilBytes!);
                           Navigator.push(
                             context,
                             MaterialPageRoute(
                               builder: (_) => PDFViewScreen(file: file),
                             ),
                           );
                         } else {
                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(content: Text("PDF belum tersedia")),
                           );
                         }
                       },

                       child: const Text(
                         "Buka Fail PDF",
                         style: TextStyle(fontSize: 16,color: Colors.white),
                       ),
                     ),
                   );
                 } ,
                ),
                const SizedBox(height: 16),
                // Tombol hantar PDF
                Consumer<ProviderRikod>(
                 builder: (context, provider, child) {
                   return  SizedBox(
                     width: double.infinity,
                     child: ElevatedButton(
                       style: ElevatedButton.styleFrom(
                         backgroundColor: primaryColor,
                         padding: const EdgeInsets.symmetric(vertical: 14),
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(12),
                         ),
                       ),
                       onPressed: () {
                         showModalBottomSheet(
                           context: context,
                           shape: const RoundedRectangleBorder(
                             borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                           ),
                           builder: (context) {
                             return Padding(
                               padding: const EdgeInsets.all(20),
                               child: Column(
                                 mainAxisSize: MainAxisSize.min,
                                 children: [
                                   const Text(
                                     "Pilih Tindakan",
                                     style: TextStyle(
                                         fontWeight: FontWeight.bold, fontSize: 16),
                                   ),
                                   const SizedBox(height: 20),
                                   ListTile(
                                     leading: const Icon(Icons.download),
                                     title: const Text("Download PDF"),
                                     onTap: () async {
                                       Navigator.pop(context);
                                       final file = await provider.downloadPdf(context);
                                       if (file != null) {
                                         ScaffoldMessenger.of(context).showSnackBar(
                                           SnackBar(
                                               content:
                                               Text("PDF berjaya dimuat turun: ${file.path}")),
                                         );
                                       } else {
                                         ScaffoldMessenger.of(context).showSnackBar(
                                           const SnackBar(
                                               content: Text("Gagal muat turun PDF")),
                                         );
                                       }
                                     },
                                   ),
                                   ListTile(
                                     leading: const Icon(Icons.share),
                                     title: const Text("Share PDF"),
                                     onTap: () async {
                                       if (provider.imageSijilBytes == null) return;

                                       Navigator.pop(context);
                                       final tempFile = await provider.writePdfTemp(provider.imageSijilBytes!);
                                       await Share.shareXFiles(
                                         [XFile(tempFile.path)],
                                         text: "Sila lihat PDF ini",
                                       );
                                     },
                                   ),

                                 ],
                               ),
                             );
                           },
                         );
                       },
                       child: const Text(
                         "Hantar Fail",
                         style: TextStyle(fontSize: 16,color: Colors.white),
                       ),
                     ),
                   );},
                ),
              ],
            ),

            // Tombol kembali ke laman utama
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Nav.toAll(RekodDashboard());
                },
                child: const Text(
                  "Kembali ke Laman Utama",
                  style: TextStyle(fontSize: 16,color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
