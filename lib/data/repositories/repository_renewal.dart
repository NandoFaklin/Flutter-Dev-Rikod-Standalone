import 'package:rikod_dev/core/network/base_url.dart';
import 'package:rikod_dev/data/model/renewal/res_get_detail_renewal.dart';
import 'package:rikod_dev/data/model/renewal/res_post_renewal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../data_source/data_global.dart';
import '../model/renewal/res_get_renewal.dart';

class RepoRenewal {
  // ---------- Check Renewal ----------
  Future<Either<Failure, ResCheckRenewal>> checkRenewal() async {
    try {
      Response res = await dio.get(
        Api.checkRenewal,
        queryParameters: {
          'id_user': dataGlobal.profileData?.id.toString() ?? "",
        },
        options: Options(
          headers: {
            'Authorization': dataGlobal.token,
          },
          validateStatus: (status) =>
          status != null && (status == 200 || status == 400),
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResCheckRenewal.fromJson(res.data));
      } else {
        return Either.error(
          Failure('Unexpected status code: ${res.statusCode}'),
        );
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- Detail Renewal ----------
  Future<Either<Failure, ResGetDetailRenewal>> detailRenewal() async {
    try {
      Response res = await dio.get(
        Api.getDetailRenewal,
        queryParameters: {
          'id_user': dataGlobal.profileData?.id.toString() ?? "",
        },
        options: Options(
          headers: {
            'Authorization': dataGlobal.token,
          },
          validateStatus: (status) =>
          status != null && (status == 200 || status == 400),
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetDetailRenewal.fromJson(res.data));
      } else {
        return Either.error(
          Failure('Unexpected status code: ${res.statusCode}'),
        );
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- Post Renewal ----------
  Future<Either<Failure, ResPostRenewal>> postRenewal() async {
    try {
      Response res = await dio.post(
        Api.postRenewal,
        queryParameters: {
          'id_user': dataGlobal.profileData?.id.toString() ?? "",
        },
        options: Options(
          headers: {
            'Authorization': dataGlobal.token,
          },
          validateStatus: (status) =>
          status != null && (status == 200 || status == 201 || status == 400),
        ),
      );
      if (res.statusCode == 200 || res.statusCode == 201 || res.statusCode == 400) {
        return Either.success(ResPostRenewal.fromJson(res.data));
      }
      else {
        return Either.error(
          Failure('Unexpected status code: ${res.statusCode}'),
        );
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }
}
