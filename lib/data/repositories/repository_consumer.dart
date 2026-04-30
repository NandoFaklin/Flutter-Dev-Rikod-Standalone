import 'dart:convert';

import 'package:rikod_dev/core/network/base_url.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../model/costumer/res_create_consumer.dart';
import '../model/costumer/res_get_consumer.dart';
import '../model/costumer/res_search_costumer.dart';
import '../model/costumer/res_update_costumer.dart';


class RepoCustomer {
  // Create Customer
  Future<Either<Failure, ResCreateCustomer>> createCustomer({
    required int idCompany,
    required String customerName,
    required String customerTelp,
    required String customerEmail,
    required String customerAddress,
    String customerImage = '',
  }) async {
    try {
      final Map<String, dynamic> data = {
        'id_company': idCompany,
        'customer_name': customerName,
        'customer_telp': customerTelp,
        'customer_email': customerEmail,
        'customer_address': customerAddress,
      };

      // ✅ kirim image HANYA jika ada
      if (customerImage.isNotEmpty) {
        data['customer_image'] = customerImage;
      }

      Response res = await dio.post(
        Api.postCostumer,
        data: data,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      return Either.success(ResCreateCustomer.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  // Get All Customers
  int _currentPage = 1;
  bool _hasMore = true;
  bool isLoadingMore = false;

  List customers = [];
  void resetPagination() {
    _currentPage = 1;
    _hasMore = true;
    customers.clear();
  }


  Future<Either<Failure, ResGetCustomer>> getCustomers({
    required int page,
    int perPage = 1000,
  }) async {
    try {
      final companyId =
          dataGlobal.loginData?.data?.user?.companyId ?? "";

      Response res = await dio.get(
        Api.getCostumer +
            '?per_page=$perPage&page=$page&id_company=$companyId',
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final Map<String, dynamic> data = res.data is String
          ? jsonDecode(res.data)
          : res.data;

      return Either.success(ResGetCustomer.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print('Error fetching customers: $st');
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }



  // Search Customer by name
  Future<Either<Failure, ResSearchCustomer>> searchCustomer({
    required String customerName,
    required String idCompany,
  }) async {
    try {
      Response res = await dio.post(
        Api.searchCostumer,
        data: {
          'id_company': idCompany,
          'customer_name': customerName,
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResSearchCustomer.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // Update Customer
  Future<Either<Failure, ResUpdateCustomer>> updateCustomer({
    required int idCustomer,
    required String customerName,
    required String customerTelp,
    required String customerEmail,
    required String customerAddress,
    String customerImage = '',
  }) async {
    try {
      Response res = await dio.post(
        Api.updateCostumer,
        data: {
          'id_customer': idCustomer,
          'customer_name': customerName,
          'customer_telp': customerTelp,
          'customer_email': customerEmail,
          'customer_address': customerAddress,
          'customer_image': customerImage,
        },
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      return Either.success(ResUpdateCustomer.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }
}
