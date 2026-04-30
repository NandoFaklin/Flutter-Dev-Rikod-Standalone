import 'dart:convert';
import 'dart:io';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/network/base_url.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../model/rikod/BaseResPost.dart';
import '../model/rikod/res_Get_Category.dart';
import '../model/rikod/res_get_list_product.dart';


class RepoProductCategory {

  // GET Product
  Future<Either<Failure, ResGetProduct>> getProducts({int limit = 10, int offset = 0}) async {
    try {
      Response res = await dio.get(
        Api.getProductList,
        data: {
          'id_company' : dataGlobal.loginData?.data?.user?.companyId.toString() ?? ""
        },
        options: Options(
          validateStatus: (status) => status != null && (status == 200 || status == 400),
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetProduct.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print("Error parsing getProducts: $e\n$st");
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResPostProduct>> postProduct({
    required int idUser,
    required int idKategori,
    required String productName,
    required String productDesc,
    required double productPrice,
    required int productStock,
    required String isActive,
    required File? imageFile,
  }) async {
    try {
      // Data dasar
      FormData formData = FormData.fromMap({
        "id_user": idUser,
        "id_kategori": idKategori,
        "product_name": productName,
        "product_desc": productDesc,
        "product_price": productPrice.toString(),
        "product_stock": productStock,
        "is_active": isActive,
      });

      // 🔥 Tambahkan image hanya jika tidak null
      if (imageFile != null) {
        formData.files.add(
          MapEntry(
            "product_image",
            await MultipartFile.fromFile(
              imageFile.path,
              filename: imageFile.path.split('/').last,
            ),
          ),
        );
      }

      Response res = await dio.post(
        Api.postProductList,
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
          },
          validateStatus: (status) =>
          status != null && status >= 200 && status < 500,
        ),
      );

      final Map<String, dynamic> json =
      res.data is String ? jsonDecode(res.data) : res.data;

      if (res.statusCode == 200) {
        return Either.success(ResPostProduct.fromJson(json));
      } else {
        return Either.error(Failure(json['message'] ?? 'Unknown error'));
      }
    } catch (e, st) {
      if (kDebugMode) {
        print("Error in postProduct (multipart): $e\n$st");
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }



  // Update Product
  // Update Product
  Future<Either<Failure, ResPostProduct>> updateProduct({
    required String idProduct,
    required String idUser,
    required String idKategori,
    required String productName,
    required String productDesc,
    required double productPrice,
    required String productStock,
    required String isActive,
    File? imageFile, // File image yang bisa null
  }) async {
    try {
      // Membuat FormData untuk multipart
      Map<String, dynamic> data = {
        "id_user": idUser,
        "id_product": idProduct,
        "id_kategori": idKategori,
        "product_name": productName,
        "product_desc": productDesc,
        "product_price": productPrice.toString(),
        "product_stock": productStock,
        "is_active": isActive,
      };

      // Tambahkan product_image hanya jika imageFile tidak null
      if (imageFile != null) {
        data["product_image"] = await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        );
      }

      FormData formData = FormData.fromMap(data);

      Response res = await dio.post(
        Api.updateProductList,
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
          },
          validateStatus: (status) =>
          status != null && (status >= 200 && status < 500),
        ),
      );

      final Map<String, dynamic> json =
      res.data is String ? jsonDecode(res.data) : res.data;

      if (res.statusCode == 200) {
        return Either.success(ResPostProduct.fromJson(json));
      } else {
        return Either.error(Failure(json['message'] ?? 'Unknown error'));
      }
    } catch (e, st) {
      if (kDebugMode) print("Error in updateProduct (multipart): $e\n$st");
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }




  // GET Category
  Future<Either<Failure, ResGetCategory>> getCategories({int page = 1}) async {
    try {
      Response res = await dio.get(
        Api.getCategory,
        queryParameters: {
          'id_company' : dataGlobal.loginData?.data?.user?.companyId.toString() ?? "",
          "page": page},
        options: Options(
          validateStatus: (status) => status != null && (status == 200 || status == 400),
        ),
      );

      final data = res.data is String ? jsonDecode(res.data) : res.data;
      return Either.success(ResGetCategory.fromJson(data));
    } catch (e, st) {
      if (kDebugMode) print("Error parsing getCategories: $e\n$st");
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  // POST Category
  Future<Either<Failure, ResPostProduct>> postCategory({
    required int idUser,
    required String Categori,
    required String Desc,
    required String isActive,
    File? imageFile, // optional
  }) async {
    try {
      final Map<String, dynamic> data = {
        "id_user": idUser,
        "category": Categori,
        "description": Desc,
        "is_active": isActive,
        "format": "image/png_",
      };

      // 👉 hanya tambahkan jika image ada
      if (imageFile != null) {
        data["product_image"] = await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        );
      }

      FormData formData = FormData.fromMap(data);

      Response res = await dio.post(
        Api.postCategoryList,
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
          },
          validateStatus: (status) =>
          status != null && status >= 200 && status < 500,
        ),
      );

      final Map<String, dynamic> json =
      res.data is String ? jsonDecode(res.data) : res.data;

      if (res.statusCode == 200) {
        return Either.success(ResPostProduct.fromJson(json));
      } else {
        return Either.error(Failure(json['message'] ?? 'Unknown error'));
      }
    } catch (e, st) {
      if (kDebugMode) {
        print("Error in postCategory: $e\n$st");
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  // Update Category
  Future<Either<Failure, ResPostProduct>> updateCategory({
    required int idUser,
    required int idCategori,
    required String Categori,
    required String Desc,
    required String isActive,
     File? imageFile, // File image yang diupload
  }) async {
    try {
      // Membuat FormData untuk multipart
      Map<String, dynamic> data = {
        "id_user": idUser,
        "id_category": idCategori,
        "category": Categori,
        "description": Desc,
        "is_active": isActive,
        "format": 'image/png_',
      };
      // Tambahkan product_image hanya jika imageFile tidak null
      if (imageFile != null) {
        data["product_image"] = await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        );
      }

      FormData formData = FormData.fromMap(data);

      Response res = await dio.post(
        Api.updateCategoryList,
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
          },
          validateStatus: (status) => status != null && (status >= 200 && status < 500),
        ),
      );

      final Map<String, dynamic> json = res.data is String ? jsonDecode(res.data) : res.data;

      if (res.statusCode == 200) {
        return Either.success(ResPostProduct.fromJson(json));
      } else {
        return Either.error(Failure(json['message'] ?? 'Unknown error'));
      }
    } catch (e, st) {
      if (kDebugMode) print("Error in postProduct (multipart): $e\n$st");
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


}
