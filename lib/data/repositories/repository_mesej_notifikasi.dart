import 'package:rikod_dev/core/network/base_url.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../data_source/data_global.dart';
import '../model/mesej&notif/getMesej.dart';

class RepoMesejNotifikasi {
  // ---------- GET Mesej LIST ----------
  Future<Either<Failure, GetResMesej>> getMesejList() async {
    try {
      Response res = await dio.get(
        Api.getListMesej,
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
        return Either.success(GetResMesej.fromJson(res.data));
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
}
