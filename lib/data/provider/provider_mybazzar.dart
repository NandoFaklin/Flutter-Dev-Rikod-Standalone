import 'dart:io';

import 'package:rikod_dev/presentation/pages/MyBazzar/jualan_saya.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/utilis/nav_utils.dart';
import '../../core/utilis/notification_utils.dart';
import '../data_source/data_global.dart';
import '../model/auth/location_user.dart';
import '../model/mybazzar/Base_res.dart';
import '../model/mybazzar/res_get_banners.dart';
import '../model/mybazzar/res_get_business.dart';
import '../model/mybazzar/res_get_business_activity.dart';
import '../model/mybazzar/res_get_business_category.dart';
import '../model/mybazzar/res_get_category.dart';
import '../model/mybazzar/res_get_detail_category.dart';
import '../model/mybazzar/res_get_detail_product.dart';
import '../model/mybazzar/res_get_product.dart';
import '../model/mybazzar/res_post_business.dart';
import '../model/mybazzar/res_post_category.dart';
import '../model/mybazzar/res_post_product.dart';
import '../model/mybazzar/res_update_category.dart';
import '../repositories/resposity_mybazzar.dart';

class ProviderMyBazzar extends ChangeNotifier {
  final RespositoryMybazzar repo = RespositoryMybazzar();

  // ---------- Loading States ----------
  bool isLoadingProductList = false;
  bool isLoadingCategoryList = false;
  bool isLoadingProductDetail = false;
  bool isLoadingCategoryDetail = false;
  bool isLoadingPostProduct = false;
  bool isLoadingUpdateProduct = false;
  bool isLoadingDeleteProduct = false;
  bool isLoadingPostCategory = false;
  bool isLoadingUpdateCategory = false;
  bool isLoadingDeleteCategory = false;

  // ---------- Data ----------
  GetProduct? productList;
  GetCategory? categoryList;
  ResGetDetailProduct? productDetail;
  ResGetDetailCategory? categoryDetail;
  ResPostCreateProduct? postProductResponse;
  ResPostUpdateProduct? updateProductResponse;
  BaseRes? deleteProductResponse;
  ResPostCategory? postCategoryResponse;

  // ---------- GET Product LIST ----------
  Future<void> getProductList(BuildContext context, bool status) async {
    isLoadingProductList = true;
    notifyListeners();

    final response = await repo.getProduct(status);
    response.when(
      success: (res) => productList = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingProductList = false;
    notifyListeners();
  }

  // ---------- GET Category LIST ----------
  Future<void> getCategoryList(BuildContext context) async {
    isLoadingCategoryList = true;
    notifyListeners();

    final response = await repo.getCategory();
    response.when(
      success: (res) => categoryList = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingCategoryList = false;
    notifyListeners();
  }

  // ---------- GET Product DETAIL ----------
  Future<void> getProductDetail(BuildContext context, int id) async {
    isLoadingProductDetail = true;
    notifyListeners();

    final response = await repo.getProductDetail(id);
    response.when(
      success: (res) => productDetail = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingProductDetail = false;
    notifyListeners();
  }

  // ---------- GET Category DETAIL ----------
  Future<void> getCategoryDetail(BuildContext context, int id) async {
    isLoadingCategoryDetail = true;
    notifyListeners();

    final response = await repo.getCategoryDetail(id);
    response.when(
      success: (res) => categoryDetail = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingCategoryDetail = false;
    notifyListeners();
  }

  // ---------- POST Product ----------
  Future<void> postProduct(
      BuildContext context, {
        required String idCategory,
        required String name,
        required double price,
        required int discount,
        required String description,
        required bool status,
        required List<File> images,
        int primaryIndex = 0,
      }) async {
    isLoadingPostProduct = true;
    notifyListeners();

    final response = await repo.postProduct(
      idCategory: idCategory,
      name: name,
      price: price,
      discount: discount,
      description: description,
      status: status,
      images: images,
      primaryIndex: primaryIndex,
    );

    response.when(
      success: (res) {
        postProductResponse = res;
        NotificationUtils.showDialogSuccess(
          widget: Center(child: const Text('Berjaya Menambahkan Product')),
          context,
              () {
           Nav.toAll(JualanSayaPage());
          },
        );
      },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingPostProduct = false;
    notifyListeners();
  }

  // ---------- UPDATE Product ----------
  Future<void> updateProduct(
      BuildContext context, {
        required String idproduct,

        String? idCategory,
        String? name,
        double? price,
        int? discount,
        String? description,
        bool? status,
        List<File>? images,
        int? primaryIndex,
      }) async {
    isLoadingPostProduct = true;
    notifyListeners();

    final response = await repo.updateProduct(
      idProduct: idproduct,
      idCategory: idCategory,
      name: name,
      price: price,
      discount: discount,
      description: description,
      status: status,
      images: images,
      primaryIndex: primaryIndex,
    );

    response.when(
      success: (res) {
        updateProductResponse = res;

        NotificationUtils.showDialogSuccess(
          widget: const Center(
            child: Text('Berjaya Update Product'),
          ),
          context,
              () {
            Nav.toAll(JualanSayaPage());
          },
        );
      },
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Navigator.pop(context),
          widget: Text(
            e.message,
            textAlign: TextAlign.center,
          ),
        );
      },
    );

    isLoadingPostProduct = false;
    notifyListeners();
  }


  // ---------- DELETE Product ----------
  Future<void> deleteProduct(BuildContext context, {required String idProduct}) async {
    isLoadingDeleteProduct = true;
    notifyListeners();

    final response = await repo.DeleteProduct(idProduct: idProduct);
    response.when(
      success: (res) {
        deleteProductResponse = res;
        NotificationUtils.showDialogSuccess(context, widget: Center(child: Text('Berjaya Delete Product')),() => Nav.toAll(JualanSayaPage()),);
        getProductList(context, false);
      },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingDeleteProduct = false;
    notifyListeners();
  }
  Future<void> postCategory(
      BuildContext context, {
        required String name,
        required String description,
        required bool status,
        required File? image,
      }) async {
    isLoadingPostCategory = true;
    notifyListeners();

    final response = await repo.postCategory(
      name: name,
      description: description,
      status: status,
      image: image,
    );

    response.when(
      success: (res) => postCategoryResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingPostCategory = false;
    notifyListeners();
  }

// ---------- UPDATE Category ----------
  Future<void> updateCategory(
      BuildContext context, {
        required String id,
        required String name,
        required String description,
        required bool status,
        required File? image,
      }) async {
    isLoadingUpdateCategory = true;
    notifyListeners();

    final response = await repo.updateCategory(
      id: id,
      name: name,
      description: description,
      status: status,
      image: image,
    );

    response.when(
      success: (res) => postCategoryResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingUpdateCategory = false;
    notifyListeners();
  }

// ---------- DELETE Category ----------
  Future<void> deleteCategory(
      BuildContext context, {
        required String idCategory,
      }) async {
    isLoadingDeleteCategory = true;
    notifyListeners();

    final response = await repo.DeleteCategory(idCategory: idCategory);
    response.when(
      success: (res) => deleteProductResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingDeleteCategory = false;
    notifyListeners();
  }

  // ------------------ GET Business ------------------
  bool isLoadingBusiness = false;
  ResGetBusinessBazzar? businessData;

  Future<void> getBusiness(BuildContext context) async {
    isLoadingBusiness = true;
    notifyListeners();

    final response = await repo.GetBusiness();
    response.when(
      success: (res) => businessData = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingBusiness = false;
    notifyListeners();
  }

  // ------------------ GET Category ------------------
  bool isLoadingCategory = false;
  ResGetBusinessCategoryBazzar? categoryData;

  Future<void> getCategoryBusiness(BuildContext context) async {
    isLoadingCategory = true;
    notifyListeners();

    final response = await repo.GetCategoryBusiness();
    response.when(
      success: (res) => categoryData = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingCategory = false;
    notifyListeners();
  }

  // ------------------ GET Activity ------------------
  bool isLoadingActivity = false;
  ResGetBusinessActivityBazzar? activityData;

  Future<void> getActivityBusiness(BuildContext context) async {
    isLoadingActivity = true;
    notifyListeners();

    final response = await repo.GetActivityBusiness();
    response.when(
      success: (res) => activityData = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingActivity = false;
    notifyListeners();
  }

  // ------------------ POST Business ------------------
  bool isPostingBusiness = false;
  ResPostBusiness? postBusinessData;

  Future<void> postBusiness(
      BuildContext context, {
        String? nameBusiness,
        String? typeBusiness,
        String? emailBusiness,
        String? phoneNumberBusiness,
        String? idActivityBusiness,
        String? idCategoryBusiness,
        required String addressBusiness,
        File? imageBusiness,
      }) async {
    isPostingBusiness = true;
    notifyListeners();

    final response = await repo.PostBusiness(
      nameBusiness: nameBusiness,
      typeBusiness: typeBusiness,
      emailBusiness: emailBusiness,
      phoneNumberBusiness: phoneNumberBusiness,
      idActivityBusiness: idActivityBusiness,
      idCategoryBusiness: idCategoryBusiness,
      addressBusiness: addressBusiness,
      imageBusiness: imageBusiness,
    );

    response.when(
      success: (res) {
        postBusinessData = res;
        NotificationUtils.showDialogSuccess(
          widget: Center(child: const Text('Berjaya Update Business')),
          context,
        () {
          Nav.back();
          Nav.back();
        }, );
      },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isPostingBusiness = false;
    notifyListeners();
  }

  UserLocation? userLocation;
  bool isLoadingLocation = false;


  Future<void> fetchUserLocation() async {
    try {
      debugPrint("Fetching location...");
      isLoadingLocation = true;
      notifyListeners();

      // 1. Periksa permission location
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          debugPrint("Location permission denied");
          isLoadingLocation = false;
          notifyListeners();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint("Location permission denied forever");
        isLoadingLocation = false;
        notifyListeners();
        return;
      }

      // 2. Ambil posisi user
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // 3. Convert ke alamat
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        // 4. Simpan di model UserLocation
        userLocation = UserLocation(
          latitude: position.latitude,
          longitude: position.longitude,
          province: place.administrativeArea,
          city: place.subAdministrativeArea ?? place.locality,
          district: place.subLocality ?? place.thoroughfare,
        );

        // 🔹 Simpan di DataGlobal juga
        dataGlobal.setUserLocation(userLocation);

        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching location: $e");
    } finally {
      isLoadingLocation = false;
      notifyListeners();
    }
  }

  bool isLoadingBanner = false;
  ResGetBanners? bannersResponse;

  Future<void> getBanners(BuildContext context) async {
    isLoadingBanner = true;
    notifyListeners();

    final result = await repo.getBanners();

    result.when(
      success: (res) {
        bannersResponse = res;
      },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(
          e.message,
          textAlign: TextAlign.center,
        ),
      ),
    );

    isLoadingBanner = false;
    notifyListeners();
  }
}
