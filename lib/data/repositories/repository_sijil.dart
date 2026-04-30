import 'dart:io';
import 'package:rikod_dev/core/network/base_url.dart';
import 'package:rikod_dev/data/model/sijil/res_sijil.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../data_source/data_global.dart';
import '../model/Base_Response.dart';



class RepoSijil {
  Future<Either<Failure, ResGetNoSijil>> GetNoSijil() async {
    try {
      Response res = await dio.get(
        Api.noSijil,
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetNoSijil.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, Uint8List>> getPdfSijil(String noSijil) async {
    try {
      Response res = await dio.get(
        Api.imageSijil(noSijil),
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          responseType: ResponseType.bytes, // penting untuk PDF/binary
        ),
      );

      return Either.success(Uint8List.fromList(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


}


