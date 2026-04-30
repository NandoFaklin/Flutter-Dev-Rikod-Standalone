import 'dart:convert';
import 'dart:io';
import 'package:rikod_dev/core/network/base_url.dart';
import 'package:rikod_dev/data/model/payment/res_create_payment.dart';
import 'package:rikod_dev/data/model/payment/res_package.dart';
import 'package:rikod_dev/data/model/sijil/res_sijil.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../data_source/data_global.dart';
import '../model/Base_Response.dart';



class RepoPaymnet {
  Future<Either<Failure, ResGetPackages>> GetPackages() async {
    try {
      Response res = await dio.get(
        Api.getpackage,
        options: Options(
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;

      return Either.success(ResGetPackages.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) {
        print("Error parsing GetPackages: $e\n$st");
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  Future<Either<Failure, ResCreatePayment>> CreatePayment(
      String email,
      String idPackage,
      ) async {
    try {
      Response res = await dio.post(
        Api.postpayment,
        data: {"email": email, "id_package": idPackage},
        options: Options(
          validateStatus: (status) => status! >= 200 && status < 500,
        ),
      );

      final Map<String, dynamic> json = res.data is String
          ? jsonDecode(res.data)
          : res.data;

      if (res.statusCode == 200) {
        return Either.success(ResCreatePayment.fromJson(json));
      } else {
        return Either.error(Failure(json['message'] ?? 'Unknown error'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

}


