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
import '../model/course/res_detail_course.dart';
import '../model/course/res_list_course.dart';
import '../model/course/res_post_payment.dart';



class RepoCourse {
  // ---------- GET COURSE LIST ----------
  Future<Either<Failure, ResGetListCourse>> getCourseList() async {
    try {
      Response res = await dio.get(
        Api.getListCourse, // ganti sesuai endpoint API list course
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetListCourse.fromJson(res.data));
      } else {
        return Either.error(
            Failure('Unexpected status code: ${res.statusCode}'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- GET COURSE DETAIL ----------
  Future<Either<Failure, DetailCourseResponse>> getCourseDetail(int id) async {
    try {
      Response res = await dio.get(
        Api.getDetailCourse(id), // endpoint detail course
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(DetailCourseResponse.fromJson(res.data));
      } else {
        return Either.error(
            Failure('Unexpected status code: ${res.statusCode}'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- POST PAYMENT ----------
  Future<Either<Failure, ResPostPayment>> postPayment({
    required String idcourse,
  }) async {
    try {
      Response res = await dio.post(
        Api.postPaymentCourse, // ganti sesuai endpoint payment
        data: {
          'id_course': idcourse,
          'id_user': dataGlobal.profileData?.id.toString() ?? "",
        },
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResPostPayment.fromJson(res.data));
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


