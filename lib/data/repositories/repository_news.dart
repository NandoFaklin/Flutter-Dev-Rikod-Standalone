import 'package:rikod_dev/core/network/base_url.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../model/news/res_detail_news.dart';
import '../model/news/res_news.dart';



class RepoNews {
  Future<Either<Failure, ResGetNews>> GetNews() async {
    try {
      Response res = await dio.get(
        Api.getNews,
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetNews.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetDetailNews>> GetDetailNews(String title) async {
    try {
      Response res = await dio.get(
        Api.getdetailNews(title),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetDetailNews.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }




}


