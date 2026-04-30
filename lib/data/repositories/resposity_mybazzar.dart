import 'dart:io';

import 'package:rikod_dev/core/exceptions/errror_handler.dart';
import 'package:rikod_dev/core/network/base_url.dart';
import 'package:rikod_dev/data/model/mybazzar/Base_res.dart';
import 'package:rikod_dev/data/model/mybazzar/res_get_business.dart';
import 'package:rikod_dev/data/model/mybazzar/res_get_business_activity.dart';
import 'package:rikod_dev/data/model/mybazzar/res_get_business_category.dart';
import 'package:rikod_dev/data/model/mybazzar/res_get_category.dart';
import 'package:rikod_dev/data/model/mybazzar/res_get_detail_category.dart';
import 'package:rikod_dev/data/model/mybazzar/res_get_detail_product.dart';
import 'package:rikod_dev/data/model/mybazzar/res_post_category.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../data_source/data_global.dart';
import '../model/mybazzar/res_get_banners.dart';
import '../model/mybazzar/res_get_product.dart';
import '../model/mybazzar/res_post_business.dart';
import '../model/mybazzar/res_post_product.dart';
import '../model/mybazzar/res_update_category.dart';



class RespositoryMybazzar {

  // ---------- GET Product LIST ----------
  Future<Either<Failure, GetProduct>> getProduct(bool status) async {
    try {
      Response res = await dio.get(
        Api.getProductBazzar, // ganti sesuai endpoint API list course
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? "",'is_public': status ? '1' : '0'},
        options: Options(

          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(GetProduct.fromJson(res.data));
      } else {
        return Either.error(
            Failure('Unexpected status code: ${res.statusCode}'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- GET Category LIST ----------
  Future<Either<Failure, GetCategory>> getCategory() async {
    try {
      Response res = await dio.get(
        Api.postCategoryBazzar, // ganti sesuai endpoint API list course
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? ""},
        options: Options(
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(GetCategory.fromJson(res.data));
      } else {
        return Either.error(
            Failure('Unexpected status code: ${res.statusCode}'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- GET product DETAIL ----------
  Future<Either<Failure, ResGetDetailProduct>> getProductDetail(int id) async {
    try {
      Response res = await dio.get(
        Api.getDetailProductBazzar(id), // endpoint detail course
        options: Options(
          headers: {'user_email': dataGlobal.profileData?.email ?? ""},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetDetailProduct.fromJson(res.data));
      } else {
        return Either.error(
            Failure('Unexpected status code: ${res.statusCode}'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- GET category DETAIL ----------
  Future<Either<Failure, ResGetDetailCategory>> getCategoryDetail(int id) async {
    try {
      Response res = await dio.get(
        Api.getDetailCategoryBazzar(id), // endpoint detail course
        options: Options(
          headers: {'user_email': dataGlobal.profileData?.email ?? ""},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetDetailCategory.fromJson(res.data));
      } else {
        return Either.error(
            Failure('Unexpected status code: ${res.statusCode}'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  // ---------- POST Product ----------
  Future<Either<Failure, ResPostCreateProduct>> postProduct({
    required String idCategory,
    required String name,
    required double price,
    required int discount,
    required String description,
    required bool status, // true = ENABLE, false = DISABLE
    required List<File> images, // list file images
    required int primaryIndex, // index image primary
  }) async {
    try {
      // buat map untuk is_primary
      Map<String, bool> isPrimaryMap = {};
      for (int i = 0; i < images.length; i++) {
        isPrimaryMap['is_primary[$i]'] = (i == primaryIndex);
      }

      // buat map form data
      // buat map form data
      final formDataMap = {
        'id_category': idCategory,
        'name': name,
        'price': price,
        'description': description,
        'discount': discount,
        'status': status ? "ENABLE" : "DISABLE",
        ...isPrimaryMap,
      };

// ubah ini
      for (int i = 0; i < images.length; i++) {
        formDataMap['images[$i]'] = MultipartFile.fromFileSync(
          images[i].path,
          filename: images[i].path.split('/').last,
        );
      }

      final formData = FormData.fromMap(formDataMap);


      Response res = await dio.post(
        Api.postProductBazzar,
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? ""},
        data: formData,
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 201 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400 || res.statusCode == 201) {
        return Either.success(ResPostCreateProduct.fromJson(res.data));
      } else {
        return Either.error(Failure('Unexpected status code: ${res.statusCode}'));
      }
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }



  // ---------- Update Product ----------
  Future<Either<Failure, ResPostUpdateProduct>> updateProduct({
    required String idProduct,
    String? idCategory,
    String? name,
    double? price,
    int? discount,
    String? description,
    bool? status,
    List<File>? images,
    int? primaryIndex,
  }) async {
    try {
      final Map<String, dynamic> formDataMap = {};

      if (idCategory != null) formDataMap['id_category'] = idCategory;
      if (name != null) formDataMap['name'] = name;
      if (price != null) formDataMap['price'] = price;
      if (description != null) formDataMap['description'] = description;
      if (discount != null) formDataMap['discount'] = discount;
      if (status != null) {
        formDataMap['status'] = status ? "ENABLE" : "DISABLED";
      }

      if (images != null && images.isNotEmpty) {
        if (primaryIndex != null) {
          for (int i = 0; i < images.length; i++) {
            formDataMap['is_primary[$i]'] = (i == primaryIndex);
          }
        }

        for (int i = 0; i < images.length; i++) {
          formDataMap['images[$i]'] = MultipartFile.fromFileSync(
            images[i].path,
            filename: images[i].path.split('/').last,
          );
        }
      }

      final formData = FormData.fromMap(formDataMap);

      Response res = await dio.post(
        Api.updateProductBazzar(idProduct),
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? ""},
        data: formData,
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) =>
          status != null && (status == 200 || status == 201 || status == 400),
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 201 || res.statusCode == 400) {
        return Either.success(ResPostUpdateProduct.fromJson(res.data));
      } else {
        return Either.error(Failure('Unexpected status code: ${res.statusCode}'));
      }
    } on DioException catch (e) {
      return Either.error(handleApiError(e)); // pakai fungsi handleApiError
    }
  }





  // ---------- Delete Product ----------
  Future<Either<Failure, BaseRes>> DeleteProduct({
    required String idProduct,
  }) async {
    try {
      Response res = await dio.delete(
        Api.deleteProductBazzar(idProduct), // ganti sesuai endpoint payment
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? ""},
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(BaseRes.fromJson(res.data));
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

  // ---------- POST Category ----------//
  Future<Either<Failure, ResPostCategory>> postCategory({
    required String name,
    required String description,
    required bool status,
    required File? image,
  }) async {
    try {
      Response res = await dio.post(
        Api.postCategoryBazzar, // ganti sesuai endpoint payment
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? ""},
        data: {
          'name': name,
          'description': description,
          'status': status,
          'image': image,
        },
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResPostCategory.fromJson(res.data));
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

  // ---------- update Category ----------//
  Future<Either<Failure, ResPostCategory>> updateCategory({
    required String id,
    required String name,
    required String description,
    required bool status,
    required File? image,
  }) async {
    try {
      Response res = await dio.post(
        Api.updateCategoryBazzar(id), // ganti sesuai endpoint payment
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? ""},
        data: {
          'name': name,
          'name': name,
          'description': description,
          'status': status,
          'image': image,
        },
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResPostCategory.fromJson(res.data));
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

  // ---------- Delete Product ----------
  Future<Either<Failure, BaseRes>> DeleteCategory({
    required String idCategory,
  }) async {
    try {
      Response res = await dio.delete(
        Api.deleteCategoryBazzar(idCategory), // ganti sesuai endpoint payment
        queryParameters: {'user_email': dataGlobal.profileData?.email ?? ""},
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(BaseRes.fromJson(res.data));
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


  // ---------- Get Business ----------
  Future<Either<Failure, ResGetBusinessBazzar>> GetBusiness() async {
    try {
      Response res = await dio.get(
        Api.getBusiness(dataGlobal.profileData?.idMybazzar ?? ''), // ganti sesuai endpoint payment
        options: Options(
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetBusinessBazzar.fromJson(res.data));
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

  // ---------- Get Business Category ----------
  Future<Either<Failure, ResGetBusinessCategoryBazzar>> GetCategoryBusiness() async {
    try {
      Response res = await dio.get(
        Api.getCategoryBusiness, // ganti sesuai endpoint payment
        options: Options(
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetBusinessCategoryBazzar.fromJson(res.data));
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

  // ---------- Get Business Category ----------
  Future<Either<Failure, ResGetBusinessActivityBazzar>> GetActivityBusiness() async {
    try {
      Response res = await dio.get(
        Api.getActivityBusiness, // ganti sesuai endpoint payment
        options: Options(
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetBusinessActivityBazzar.fromJson(res.data));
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

  // ---------- Post Business (null-safe & optional fields) ----------
  Future<Either<Failure, ResPostBusiness>> PostBusiness({
     String? nameBusiness,
    String? typeBusiness,
     String? emailBusiness,
     String? phoneNumberBusiness,
    String? idActivityBusiness,
    String? idCategoryBusiness,
    required String addressBusiness,
    File? imageBusiness, // file image bisa null
  }) async {
    try {
      Map<String, dynamic> mapData = {
        'name_business': nameBusiness ?? '',
        'type_business': typeBusiness ?? '',
        'email_business': emailBusiness ?? '',
        'phone_number_business': phoneNumberBusiness ?? '',
        'id_activity_business': idActivityBusiness ?? '',
        'id_category_business': idCategoryBusiness ?? '',
        'address_business': addressBusiness,
      };

      if (imageBusiness != null) {
        mapData['image_business'] = await MultipartFile.fromFile(
          imageBusiness.path,
          filename: imageBusiness.path.split('/').last,
        );
      }

      FormData formData = FormData.fromMap(mapData);

      Response res = await dio.post(
        Api.postBusiness(dataGlobal.profileData?.idMybazzar ?? ''), // ganti sesuai endpoint POST business
        data: formData,
        options: Options(
          headers: {'Content-Type': 'multipart/form-data'},
          validateStatus: (status) => status != null && (status == 200 || status == 400),
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResPostBusiness.fromJson(res.data));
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

  // ---------- Get Banners ----------
  Future<Either<Failure, ResGetBanners>> getBanners() async {
    try {
      Response res = await dio.get(
        Api.getBanners, // ganti sesuai endpoint payment
        options: Options(
          validateStatus: (status) {
            return status != null && (status == 200 || status == 400);
          },
        ),
      );

      if (res.statusCode == 200 || res.statusCode == 400) {
        return Either.success(ResGetBanners.fromJson(res.data));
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


