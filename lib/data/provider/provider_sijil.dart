import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/failure.dart';
import '../../core/utilis/nav_utils.dart';
import '../../data/model/sijil/res_sijil.dart';
import '../model/Base_Response.dart';
import '../repositories/repository_sijil.dart';

class ProviderSijil extends ChangeNotifier {
  final RepoSijil repo = RepoSijil();

  //==loading
  bool isLoadingNoSijil = false;
  bool isLoadingImageSijil = false;
  bool isDownloading = false; // untuk indikator download

  //==response
  ResGetNoSijil? noSijilResponse;
  Uint8List? imageSijilBytes; // untuk menyimpan PDF/binary


  //==get nomor sijil
  Future<void> getNoSijil(BuildContext context) async {
    isLoadingNoSijil = true;
    notifyListeners();

    Either<Failure, ResGetNoSijil> response = await repo.GetNoSijil();

    response.when(
      error: (e) {
        debugPrint("Gagal ambil nomor sijil: ${e.message}");
        // bisa tambahkan dialog error jika perlu
      },
      success: (res) {
        noSijilResponse = res;
        getImageSijil(context, res.data?.idUser ?? "");
      },
    );

    isLoadingNoSijil = false;
    notifyListeners();
  }

  //==get image sijil
  Future<void> getImageSijil(BuildContext context, String noSijil) async {
    isLoadingImageSijil = true;
    notifyListeners();

    Either<Failure, Uint8List> response = await repo.getPdfSijil(noSijil);

    response.when(
      error: (e) {
        debugPrint("Gagal ambil PDF sijil: ${e.message}");
      },
      success: (res) {
        imageSijilBytes = res; // simpan bytes PDF
      },
    );

    isLoadingImageSijil = false;
    notifyListeners();
  }

  //== helper untuk menulis PDF ke temporary file
  Future<File> writePdfTemp(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/sijil_temp.pdf');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  //== download pdf ke file lokal
  Future<File?> downloadPdf(BuildContext context) async {
    if (imageSijilBytes == null) return null;

    try {
      isDownloading = true;
      notifyListeners();

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/sijil_download.pdf');
      await file.writeAsBytes(imageSijilBytes!, flush: true);

      isDownloading = false;
      notifyListeners();

      return file;
    } catch (e) {
      debugPrint("Gagal download PDF: $e");
      isDownloading = false;
      notifyListeners();
      return null;
    }
  }



}
