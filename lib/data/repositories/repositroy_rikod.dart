import 'dart:convert';
import 'dart:io';

import 'dart:typed_data';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rikod_dev/core/network/base_url.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:rikod_dev/data/model/rikod/res_get_category_company.dart';
import 'package:rikod_dev/data/model/rikod/res_get_country.dart';

import 'package:rikod_dev/data/model/rikod/res_post_company.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../model/rikod/res_category.dart';
import '../model/rikod/res_check_rikod.dart';
import '../model/rikod/res_detail_transaction.dart';
import '../model/rikod/res_get_city.dart';
import '../model/rikod/res_get_company.dart';
import '../model/rikod/res_get_mecompany.dart';
import '../model/rikod/res_get_packages.dart';
import '../model/rikod/res_get_pdf_history.dart';
import '../model/rikod/res_get_state.dart';
import '../model/rikod/res_post_bank.dart';
import '../model/rikod/res_post_renewal.dart';
import '../model/rikod/res_post_transaction.dart';
import '../model/rikod/res_product.dart';
import '../model/rikod/res_update_transaction.dart';

class RepoRikod {
  // Get Product
  Future<Either<Failure, ResGetProduct>> getProduct() async {
    try {
      Response res = await dio.get(
        Api.getProduct,
        data: {
          'id_company' : dataGlobal.loginData?.data?.user?.companyId.toString() ?? ""
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetProduct.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // Get Category
  Future<Either<Failure, ResGetCategory>> getCategory({int page = 1}) async {
    try {
      Response res = await dio.get(
        Api.getCategory,
        data: {
          'id_company' : dataGlobal.loginData?.data?.user?.companyId.toString() ?? ""
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      // Pastikan res.data Map
      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetCategory.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // Post Transaction
  // Post Transaction Aman
  Future<Either<Failure, ResPostTransaction>> postTransaction({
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
    required bool imageRequired,
    File? signature,  // <-- bisa null
    File? report,
  }) async {
    try {
      final formData = FormData.fromMap({
        'id_user': idUser,
        'transaction_note': transactionNote,
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'is_quotation': isQuotation,
        'id_customer': idCustomer,
        'payment_method': paymentMethod,
        'total_price': totalPrice.toString(),
        'discount': discount.toString(),
        'item_product[]': itemProduct,
        'item_price[]': itemPrice,
        'item_qty[]': itemQty,
        'tambah_name[]': tambahName,
        'tambah_qty[]': tambahQty,
        'tambah_price[]': tambahPrice,
        'tambah_total[]': tambahTotal,
        'image_required': imageRequired ? 1 : 0,
        if (signature != null)
          'signature': await MultipartFile.fromFile(signature.path,
              filename: signature.path.split('/').last),
        if (report != null)
          'report': await MultipartFile.fromFile(report.path,
              filename: report.path.split('/').last),
      });

      Response res = await dio.post(
        Api.postTransaction,
        data: formData,
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      dynamic data;

      // Aman dari crash jika response bukan JSON
      if (res.data is String) {
        final trimmed = (res.data as String).trim();
        if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
          data = jsonDecode(trimmed);
        } else {
          // Jika bukan JSON, log & return error
          if (kDebugMode) print('Response bukan JSON: $trimmed');
          return Either.error(Failure( 'Server error / response tidak valid JSON'));
        }
      } else if (res.data is Map) {
        data = res.data;
      } else {
        return Either.error(Failure('Response tidak dikenali'));
      }

      return Either.success(ResPostTransaction.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  //== helper untuk menulis PDF ke temporary file

  Future<Either<Failure, Uint8List>> getPdf(String idPdf) async {
    try {
      Response res = await dio.get(
        Api.getPdf(idPdf),
        options: Options(
          responseType: ResponseType.bytes, // penting untuk PDF/binary
        ),
      );

      return Either.success(Uint8List.fromList(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler
          .handle(e)
          .failure);
    }
  }

  Future<Either<Failure, ResGetPdfHistory>> getPdfHisotry(String category) async {
    try {
      Response res = await dio.post(
        Api.getpdfTransaction,
        queryParameters: {
          'id_user': dataGlobal.loginData?.data?.user?.idUser.toString(),
          'category_transaction': category,
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetPdfHistory.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ------------------- CEK STATUS RIKOD -------------------
  Future<Either<Failure, ResCheckRikod>> checkRikod() async {
    try {
      Response res = await dio.post(
        Api.checkAccountRikod, // pastikan endpoint-nya sesuai dengan API kamu
        queryParameters: {
          'id_user': dataGlobal.loginData?.data?.user?.idUser.toString(),
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResCheckRikod.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ------------------- RENEW / CREATE PAYMENT RIKOD -------------------
  Future<Either<Failure, ResPostRikodRenewal>> postRikodRenewal({
    required String idPackage,
  }) async {
    try {
      Response res = await dio.post(
        Api.renewalAccountRikod, // pastikan endpoint sesuai dengan API kamu
        data: {
          // 'email': dataGlobal.profileData?.emailBusiness,
          'email': dataGlobal.user?.userEmail,
          'id_package': idPackage,
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResPostRikodRenewal.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, PostBankAccountResponse>> updateBank(
      String accountname,
      String bankname,
      String accountnumber,
      File? qr, // sekarang nullable
      ) async {
    try {
      // ✅ Siapkan FormData
      FormData formData = FormData.fromMap({
        'id_user': dataGlobal.loginData?.data?.user?.idUser.toString(),
        'account_holder_name': accountname,
        'bank_name': bankname,
        'account_number': accountnumber,
        // ✅ Kirim file QR hanya kalau ada
        if (qr != null)
          'qr_payment': await MultipartFile.fromFile(
            qr.path,
            filename: qr.path.split('/').last,
          ),
      });

      // ✅ Kirim POST
      Response res = await dio.post(
        Api.postBankAccount,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      // ✅ Parsing JSON
      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(PostBankAccountResponse.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }




  Future<Either<Failure, ResDetailTransaction>> getDetailTransaction(String idTransaction) async {
    try {
      final Response res = await dio.post(
        Api.getdetailTransaction,
        queryParameters: {
          'id_transaction': idTransaction,
        },
        options: Options(
          validateStatus: (status) => status != null && status >= 200 && status < 500,
        ),
      );

      // Pastikan body bisa di-decode
      final data = res.data is String ? jsonDecode(res.data) : res.data;

      // Cek jika status bukan 200 tapi API tetap balikan respon dengan message
      if (res.statusCode != 200) {
        return Either.error(
          Failure('Gagal mengambil detail transaksi'),
        );
      }

      // Parsing ke model
      final result = ResDetailTransaction.fromJson(data);
      return Either.success(result);

    } catch (e, st) {
      if (kDebugMode) {
        print("Error getDetailTransaction: $e");
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResUpdateTransaction>> updateTransaction(String idTransaction, String status,String? reassonVoid, String paymenMethod) async {
    try {
      final Response res = await dio.post(
        Api.updateTransaction,
        queryParameters: {
          'id_transaction': idTransaction,
          'transaction_status': status,
          'reason_void': reassonVoid,
          'payment_method': paymenMethod,
        },
        options: Options(
          validateStatus: (status) => status != null && status >= 200 && status < 500,
        ),
      );

      // Pastikan body bisa di-decode
      final data = res.data is String ? jsonDecode(res.data) : res.data;

      // Cek jika status bukan 200 tapi API tetap balikan respon dengan message
      if (res.statusCode != 200) {
        return Either.error(
          Failure('Gagal update transaksi'),
        );
      }

      // Parsing ke model
      final result = ResUpdateTransaction.fromJson(data);
      return Either.success(result);

    } catch (e, st) {
      if (kDebugMode) {
        print("Error update Transaction: $e");
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetCompany>> getCompanyDetail() async {
    try {
      final Response res = await dio.post(
        Api.getCompany,
        queryParameters: {
          'id_user': dataGlobal.loginData?.data?.user?.idUser.toString(),
          'id_company': dataGlobal.loginData?.data?.user?.companyId.toString() ?? "",
        },
        options: Options(
          validateStatus: (status) => status != null && status >= 200 && status < 500,
        ),
      );

      // Pastikan body bisa di-decode
      final data = res.data is String ? jsonDecode(res.data) : res.data;

      // Cek jika status bukan 200 tapi API tetap balikan respon dengan message
      if (res.statusCode != 200) {
        return Either.error(
          Failure('Gagal mengambil detail transaksi'),
        );
      }

      // Parsing ke model
      final result = ResGetCompany.fromJson(data);
      return Either.success(result);

    } catch (e, st) {
      if (kDebugMode) {
        print("Error getDetailTransaction: $e");
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  // ------------------- CEK STATUS RIKOD -------------------
  Future<Either<Failure, ResGetPackage>> checkPackage() async {
    try {
      Response res = await dio.post(
        Api.checkPackageRikod,
        queryParameters: {
          'id': dataGlobal.loginData?.data?.user?.idUser.toString(),
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetPackage.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  Future<Either<Failure, ResGetCompanyme>> getCompany() async {
    try {
      Response res = await dio.post(
        Api.getCompany,
        queryParameters: {
          'id_company': dataGlobal.loginData?.data?.user?.companyId.toString(),
          'id_user': dataGlobal.loginData?.data?.user?.idUser.toString(),
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetCompanyme.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResUpdateCompany>> updateCompany(
      String companyName,
      String numberLisence,
      String idCategoryCompany,
      String companyAddress,
      String companyPostcode,
      String companyEmail,
      String companyTelp,
      String idCity,
      String idState,
      String idCountry,
      String ownerName,
      String signName,
      String signPosition,
      ) async {
    try {
      Response res = await dio.post(
        Api.updateCompany,
        queryParameters: {
          'id_company': dataGlobal.loginData?.data?.user?.companyId.toString(),
          'id_user': dataGlobal.loginData?.data?.user?.idUser.toString(),
          "company_name": companyName,
          "number_lisence": numberLisence,
          "id_category_company": idCategoryCompany,
          "company_telp": companyTelp,
          "company_address": companyAddress,
          "company_postcode": companyPostcode,
          "id_city": idCity,
          "id_state": idState,
          "id_country": idCountry,
          "owner_name": ownerName,
          "company_email": companyEmail,
          "sign_name": signName,
          "sign_position": signPosition
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResUpdateCompany .fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetCategoryCompany>> getCategoryCompany() async {
    try {
      Response res = await dio.post(
        Api.getCategoryCompany,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetCategoryCompany.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetCountry>> getCountryCompany() async {
    try {
      Response res = await dio.post(
        Api.getCountryCompany,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetCountry.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetState>> getStateCompany(String idCountry) async {
    try {
      Response res = await dio.post(
        Api.getStateCompany,
        queryParameters: {
          'id_country': idCountry,
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetState.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetCity>> getCityCompany(String idState) async {
    try {
      Response res = await dio.post(
        Api.getCityCompany,
        queryParameters: {
          'id_state': idState,
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetCity.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

}
