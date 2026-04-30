import 'dart:convert';
import 'dart:io';

import 'package:rikod_dev/data/model/rikod/res_get_category_company.dart';
import 'package:rikod_dev/data/model/rikod/res_get_country.dart';
import 'package:rikod_dev/data/model/rikod/res_get_mecompany.dart';
import 'package:rikod_dev/data/model/rikod/res_post_company.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:rikod_dev/core/exceptions/either.dart';
import 'package:rikod_dev/core/exceptions/failure.dart';
import '../../core/exceptions/safe_api_call.dart';
import '../../core/utilis/nav_utils.dart';
import '../../core/utilis/notification_utils.dart';
import '../../core/utilis/succes_Sheet.dart';
import '../../presentation/pages/Home/costum_button_nav.dart';
import '../../presentation/pages/Home/fitur/Renewal/web_view.dart';
import '../../presentation/pages/Rikod/SebutHarga/succes_update.dart';
import '../../presentation/pages/SplashScreen/SplashScreen.dart';
import '../data_source/data_global.dart';
import '../model/rikod/res_category.dart';
import '../model/rikod/res_check_rikod.dart';
import '../model/rikod/res_detail_transaction.dart';

import '../model/rikod/res_get_city.dart';
import '../model/rikod/res_get_company.dart';
import '../model/rikod/res_get_packages.dart';
import '../model/rikod/res_get_pdf_history.dart';
import '../model/rikod/res_get_state.dart';
import '../model/rikod/res_post_bank.dart';
import '../model/rikod/res_post_renewal.dart';
import '../model/rikod/res_post_transaction.dart';
import '../model/rikod/res_product.dart';
import '../model/rikod/req_cart.dart';
import '../model/rikod/res_update_transaction.dart';
import '../model/sijil/res_sijil.dart';
import '../repositories/repositroy_rikod.dart';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';

class ProviderRikod extends ChangeNotifier {
  final RepoRikod repo = RepoRikod();

  //== Loading states
  bool isLoadingProduct = false;
  bool isLoadingCategory = false;

  //== Responses
  ResGetProduct? productResponse;
  ResGetCategory? categoryResponse;
  Uint8List? imageSijilBytes;

  //== Cart
  List<CartItem> cart = [];

  //== Mendapatkan list product
  Future<void> getProduct(BuildContext context) async {
    isLoadingProduct = true;
    notifyListeners();

    final response = await repo.getProduct();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil list product: ${e.message}");
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Gagal mengambil product: ${e.message}")),
        // );
      },
      success: (res) {
        productResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data.length} product");
      },
    );

    isLoadingProduct = false;
    notifyListeners();
  }

  bool isLoadingPdfHistory = false;
  ResGetPdfHistory? pdfHistoryResponse;

  /// Fungsi untuk mengambil riwayat PDF berdasarkan kategori
  Future<void> getPdfHistory(BuildContext context, String category) async {
    isLoadingPdfHistory = true;
    notifyListeners();

    final response = await repo.getPdfHisotry(category);

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil riwayat PDF: ${e.message}");
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Gagal mengambil PDF history: ${e.message}")),
        // );
      },
      success: (res) {
        pdfHistoryResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data?.length ?? 0} riwayat PDF");
      },
    );

    isLoadingPdfHistory = false;
    notifyListeners();
  }

  void clearPdfHistory() {
    pdfHistoryResponse = null;
    notifyListeners();
  }

  //== Mendapatkan list category
  Future<void> getCategory(BuildContext context, {int page = 1}) async {
    isLoadingCategory = true;
    notifyListeners();

    final response = await repo.getCategory(page: page);

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil list category: ${e.message}");
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Gagal mengambil category: ${e.message}")),
        // );
      },
      success: (res) {
        categoryResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data} category");
      },
    );

    isLoadingCategory = false;
    notifyListeners();
  }

  // Cart management
  void addToCart(CartItem item) {
    final index = cart.indexWhere((i) => i.id == item.id);
    if (index >= 0) {
      cart[index].count = item.count; // update jumlah
    } else {
      cart.add(item);
    }
    notifyListeners();
  }

  void removeFromCart(String id) {
    final index = cart.indexWhere((item) => item.id == id);
    if (index >= 0) {
      if (cart[index].count > 1) {
        cart[index].count -= 1;
      } else {
        cart.removeAt(index);
      }
    }
    notifyListeners();
  }

  //== Loading state untuk post transaction
  bool isPostingTransaction = false;

//== Response
  ResPostTransaction? transactionResponse;

//== Post Transaction
  Future<void> postTransaction(
      BuildContext context, {
        required String idUser,
        required String transactionNote,
        required double latitude,
        required double longitude,
        required bool isQuotation,
        required int idCustomer,
        required String paymentMethod,
        required double totalPrice,
        required double discount,
        required List<String> itemProduct,
        required List<double> itemPrice,
        required List<int> itemQty,
        required List<String> tambahName,
        required List<int> tambahQty,
        required List<double> tambahPrice,
        required List<double> tambahTotal,

        // 🔥 Tambahan baru
        required bool imageRequired,
        required File? signature,
        required File? report, required String type,
      }) async {
    isPostingTransaction = true;
    notifyListeners();

    final response = await repo.postTransaction(
      idUser: idUser,
      transactionNote: transactionNote,
      latitude: latitude,
      longitude: longitude,
      isQuotation: isQuotation,
      idCustomer: idCustomer,
      paymentMethod: paymentMethod,
      totalPrice: totalPrice,
      discount: discount,
      itemProduct: itemProduct,
      itemPrice: itemPrice,
      itemQty: itemQty,
      tambahName: tambahName,
      tambahQty: tambahQty,
      tambahPrice: tambahPrice,
      tambahTotal: tambahTotal,

      // 🔥 Kirim data baru ke repo
      imageRequired: imageRequired,
      signature: signature,
      report: report,
    );

    response.when(
      error: (Failure e) {
        debugPrint("❌ Gagal mengirim transaksi: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal kirim transaksi: ${e.message}")),
        );
      },
      success: (res) {
        final errorMessage = res.data;
        transactionResponse = res;
        debugPrint("✅ Transaksi sukses");
        debugPrint("✅ $errorMessage");
        getPdf(context, res.data.idTransaction.toString());
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => SuccessSheet(id: res.data.idTransaction,title: type,),
        );
        cart.clear(); // kosongkan cart setelah transaksi
      },
    );

    isPostingTransaction = false;
    notifyListeners();
  }



  //================func cart===============================/
  double discountAmount = 0.0;

  void setDiscount(double value) {
    discountAmount = value;
    notifyListeners();
  }

  double get totalPriceWithDiscount => totalPrice - discountAmount;

  int get totalItems => cart.fold(0, (sum, item) => sum + item.count);
  double get totalPrice => cart.fold(0, (sum, item) => sum + (item.price * item.count));


  bool isDownloading = false;


  Future<File> writePdfTemp(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/pdf_temp.pdf');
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
      final file = File('${dir.path}/pdf_download.pdf');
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

  bool isLoadingPdf = false;

  Future<void> getPdf(BuildContext context, String id) async {
    isLoadingPdf = true;
    notifyListeners();

    Either<Failure, Uint8List> response = await repo.getPdf(id);

    response.when(
      error: (e) {
        debugPrint("Gagal ambil PDF sijil: ${e.message}");
      },
      success: (res) {
        imageSijilBytes = res; // simpan bytes PDF
      },
    );

    isLoadingPdf = false;
    notifyListeners();
  }

  bool isLoadingUpdateBank = false;
  PostBankAccountResponse? updateBankResponse;

  Future<void> updateBank(
      BuildContext context,
      String accountName,
      String bankName,
      String accountNumber,
      File? qrFile, // ✅ Tambah file QR
      ) async {
    isLoadingUpdateBank = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

    // ✅ Panggil repo dengan tambahan parameter File
    Either<Failure, PostBankAccountResponse> response = await safeApiCall(
      call: () => repo.updateBank(accountName, bankName, accountNumber, qrFile),
      context: context,
    );

    response.when(
      error: (e) {
        isLoadingUpdateBank = false;
        notifyListeners();

        NotificationUtils.showDialogError(
          context,
              () {
            Nav.back();
          },
          widget: const Text(
            'Tidak berjaya mengemaskini akaun bank. Sila cuba lagi.',
            textAlign: TextAlign.center,
          ),
        );
      },
      success: (res) async {
        isLoadingUpdateBank = false;
        notifyListeners();

        // ✅ Ganti res.success → res.isSuccess
        if (res.isSuccess == true) {
          updateBankResponse = res;

          NotificationUtils.showDialogSuccess(
            context,
                () {
              Nav.back(); // tutup popup
              Nav.back(); // kembali ke page sebelumnya
            },
            widget: const Text(
              'Maklumat bank berjaya dikemaskini!',
              textAlign: TextAlign.center,
            ),
          );
        } else {
          // ✅ Jika server balas success = false
          NotificationUtils.showDialogError(
            context,
                () {
              Nav.back();
            },
            widget: Text(
              res.message ?? 'Gagal mengemaskini akaun bank.',
              textAlign: TextAlign.center,
            ),
          );
        }
      },
    );



  isLoadingUpdateBank = false;
    notifyListeners();
  }

  bool isLoadingDetail = false;

  ResDetailTransaction? detailTransactionResponse;

  //== Mendapatkan detail transaksi
  Future<void> getDetailTransaction(BuildContext context, String idTransaction) async {
    isLoadingDetail = true;
    notifyListeners();

    final response = await repo.getDetailTransaction(idTransaction);

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil detail transaksi: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mengambil detail transaksi: ${e.message}")),
        );
      },
      success: (res) {
        detailTransactionResponse = res;
        debugPrint("✅ Berhasil mengambil detail transaksi: ${res.message}");
      },
    );

    isLoadingDetail = false;
    notifyListeners();
  }

  bool isLoadingCompanyDetail = false;
  ResGetCompany? companyDetailResponse;

  //== Mendapatkan detail company
  Future<void> getCompanyDetail(BuildContext context) async {
    isLoadingCompanyDetail = true;
    notifyListeners();

    final response = await repo.getCompanyDetail();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil detail company: ${e.message}");
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text("Gagal mengambil detail company: ${e.message}"),
        //     backgroundColor: Colors.redAccent,
        //   ),
        // );
      },
      success: (res) {
        companyDetailResponse = res;
        dataGlobal.setCompanyData(res.data!.first);
        debugPrint("✅ Berhasil mengambil detail company: ${res.message}");
      },
    );

    isLoadingCompanyDetail = false;
    notifyListeners();
  }

  bool isLoadingUpdate = false;
  ResUpdateTransaction? updateTransactionResponse;

  Future<void> updateTransaction(
      BuildContext context, {
        required String idTransaction,
        required String status,
        String? reasonVoid,
        required String paymentMethod,
      }) async {
    isLoadingUpdate = true;
    notifyListeners();

    final response = await repo.updateTransaction(
      idTransaction,
      status,
      reasonVoid,
      paymentMethod,
    );

    response.when(
      success: (res) {
        if(status == 'INVOICE') { showSuccessPopup(context);}
        else if (status == 'VOID SALES'){
          NotificationUtils.showDialogSuccess(
            context,
                () {
              Nav.toAll(RekodDashboard());
            },
            widget: const Text(
              'berjaya',
              textAlign: TextAlign.center,
            ),
          );
        }else{
          NotificationUtils.showDialogSuccess(
            context,
                () {
              Nav.toAll(RekodDashboard());
            },
            widget: const Text(
              'berjaya',
              textAlign: TextAlign.center,
            ),
          );
        }
        isLoadingUpdate = false;
        updateTransactionResponse = res;

      },
      error: (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal update transaksi: ${e.message}")),
        );
      },
    );

    isLoadingUpdate = false;
    notifyListeners();
  }
  void showSuccessPopup(BuildContext context) {
    showDialog(
      context: context,
      // barrierDismissible: false, // Opsional: user harus menekan tombol
      builder: (BuildContext context) {
        return const SuccessPopupDialog(); // Widget dialog kustom kita
      },
    );
  }

  // ---------------- STATE ----------------
  bool isLoadingCheck = false;
  bool isLoadingRenewal = false;

  ResCheckRikod? checkResponse;
  ResPostRikodRenewal? renewalResponse;

  // ---------------- CEK RIKOD ----------------
  Future<void> fetchCheckRikod(BuildContext context) async {
    isLoadingCheck = true;
    notifyListeners();

    Either<Failure, ResCheckRikod> response = await repo.checkRikod();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal cek akun RIKOD: ${e.message}");
      },
      success: (res) async {
        debugPrint("✅ Berhasil cek akun RIKOD");
        checkResponse = res;
        dataGlobal.setStatusRikod(checkResponse!);
      },
    );

    isLoadingCheck = false;
    notifyListeners();
  }

  // ---------------- POST RENEWAL ----------------
  Future<void> PostRikodRenewal(BuildContext context, String idPackage) async {
    isLoadingRenewal = true;
    notifyListeners();

    Either<Failure, ResPostRikodRenewal> response =
    await repo.postRikodRenewal(idPackage: idPackage);

    response.when(
      error: (e) {
        debugPrint("❌ Gagal perpanjang RIKOD: ${e.message}");
      },
      success: (res) {
        debugPrint("✅ Berhasil membuat renewal RIKOD");
        renewalResponse = res;

        dynamic? priceSubscribe;
        if (res.data is Map &&
            res.data['history'] is Map) {
          priceSubscribe =
              res.data['history']['price_subscribe']?.toString();
        }
        debugPrint("Price subscribe: $priceSubscribe");
        // ambil URL dari field 'data' di resPostRikodRenewal
        final sqlError = res.data ?? '';

        // regex untuk ambil URL
        final urlRegex = RegExp(r'https?://[^\s,]+');
        final match = urlRegex.firstMatch(sqlError.toString());
        final callbackUrl = match?.group(0);

        print('Callback URL: $callbackUrl');

        if (callbackUrl != null && callbackUrl.isNotEmpty) {
          Nav.to(PaymentRenewal(url: callbackUrl, title: 'Renewal'));
        } else if(callbackUrl == null && priceSubscribe == 0 || priceSubscribe == null || priceSubscribe == "0"){
          NotificationUtils.showDialogSuccess(
            context,
                () => Nav.toAll(RekodDashboard()),
            widget: const Text(
              "Update Pakej Berjaya",
              textAlign: TextAlign.center,
            ),
          );
        }else {
          NotificationUtils.showDialogError(
            context,
                () => Nav.back(),
            widget: const Text(
              "URL pembayaran kosong.",
              textAlign: TextAlign.center,
            ),
          );
        }
      },
    );

    isLoadingRenewal = false;
    notifyListeners();
  }

  bool isLoadingCheckPackage = false;
  ResGetPackage? checkPackageResponse;

  // ---------------- CEK STATUS PAKET ----------------
  Future<void> fetchCheckPackage(BuildContext context) async {
    isLoadingCheckPackage = true;
    notifyListeners();

    final Either<Failure, ResGetPackage> response =
    await repo.checkPackage();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal cek paket: ${e.message}");
      },
      success: (res) {
        debugPrint("✅ Berhasil cek paket");
        checkPackageResponse = res;
      },
    );

    isLoadingCheckPackage = false;
    notifyListeners();
  }

  // ================== COMPANY ==================
  bool isLoadingCompany = false;
  ResGetCompanyme? companyResponse;

// ================== UPDATE COMPANY ==================
  bool isLoadingUpdateCompany = false;
  ResUpdateCompany? updateCompanyResponse;

// ================== CATEGORY COMPANY ==================
  bool isLoadingCategoryCompany = false;
  ResGetCategoryCompany? categoryCompanyResponse;

// ================== COUNTRY ==================
  bool isLoadingCountry = false;
  ResGetCountry? countryResponse;

// ================== STATE ==================
  bool isLoadingState = false;
  ResGetState? stateResponse;

// ================== CITY ==================
  bool isLoadingCity = false;
  ResGetCity? cityResponse;


  Future<void> getCompany(BuildContext context) async {
    isLoadingCompany = true;
    notifyListeners();

    final response = await repo.getCompany();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil company: ${e.message}");
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Gagal mengambil data company")),
        // );
      },
      success: (res) {
        companyResponse = res;
        debugPrint("✅ Berhasil mengambil data company");
      },
    );

    isLoadingCompany = false;
    notifyListeners();
  }

  Future<bool> updateCompany(
      BuildContext context, {
        required String companyName,
        required String numberLisence,
        required String idCategoryCompany,
        required String companyAddress,
        required String companyPostcode,
        required String companyEmail,
        required String companyTelp,
        required String idCity,
        required String idState,
        required String idCountry,
        required String ownerName,
        required String signName,
        required String signPosition,
      }) async {
    bool isSuccess = false;

    isLoadingUpdateCompany = true;
    notifyListeners();

    try {
      final response = await repo.updateCompany(
        companyName,
        numberLisence,
        idCategoryCompany,
        companyAddress,
        companyPostcode,
        companyEmail,
        companyTelp,
        idCity,
        idState,
        idCountry,
        ownerName,
        signName,
        signPosition,
      );

      response.when(
        error: (e) {
          debugPrint("❌ Gagal update company: ${e.message}");
          isSuccess = false;
        },
        success: (res) {
          updateCompanyResponse = res;
          debugPrint("✅ Berhasil update company");
          Nav.toAll(RekodDashboard());
          isSuccess = true;
        },
      );
    } catch (e) {
      debugPrint("❌ Exception update company: $e");
      isSuccess = false;
    } finally {
      isLoadingUpdateCompany = false;
      notifyListeners();
    }

    return isSuccess;
  }


  Future<void> getCategoryCompany(BuildContext context) async {
    isLoadingCategoryCompany = true;
    notifyListeners();

    final response = await repo.getCategoryCompany();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil category company: ${e.message}");
      },
      success: (res) {
        categoryCompanyResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data.length} category company");
      },
    );

    isLoadingCategoryCompany = false;
    notifyListeners();
  }

  Future<void> getCountry(BuildContext context) async {
    isLoadingCountry = true;
    notifyListeners();

    final response = await repo.getCountryCompany();

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil country: ${e.message}");
      },
      success: (res) {
        countryResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data.length} country");
      },
    );

    isLoadingCountry = false;
    notifyListeners();
  }

  Future<void> getState(BuildContext context, String idCountry) async {
    isLoadingState = true;
    notifyListeners();

    final response = await repo.getStateCompany(idCountry);

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil state: ${e.message}");
      },
      success: (res) {
        stateResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data.length} state");
      },
    );

    isLoadingState = false;
    notifyListeners();
  }


  Future<void> getCity(BuildContext context, String idState) async {
    isLoadingCity = true;
    notifyListeners();

    final response = await repo.getCityCompany(idState);

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mengambil city: ${e.message}");
      },
      success: (res) {
        cityResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data.length} city");
      },
    );

    isLoadingCity = false;
    notifyListeners();
  }


}
