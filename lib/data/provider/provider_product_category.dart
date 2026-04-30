import 'dart:io';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/senarai_dashboard.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/senarai_product.dart';
import 'package:flutter/material.dart';
import '../../core/utilis/notification_utils.dart';
import '../model/rikod/res_get_list_product.dart';
import '../model/rikod/BaseResPost.dart';
import '../model/rikod/res_Get_Category.dart';
import '../repositories/repository_product_kategory.dart';

class ProviderProductCategory extends ChangeNotifier {
  final RepoProductCategory repo = RepoProductCategory();
  //== Loading states
  bool isLoadingGetProduct = false;
  bool isLoadingPostProduct = false;
  bool isLoadingUpdateProduct = false;
  bool isLoadingGetCategory = false;
  bool isLoadingPostCategory = false;
  bool isLoadingUpdateCategory = false;

  //== Responses
  ResGetProduct? getProductResponse;
  ResPostProduct? postProductResponse;
  ResPostProduct? updateProductResponse;
  ResGetCategory? getCategoryResponse;
  ResPostProduct? postCategoryResponse;
  ResPostProduct? updateCategoryResponse;

  //== GET Products
  Future<void> getProducts(BuildContext context) async {
    isLoadingGetProduct = true;
    notifyListeners();

    final response = await repo.getProducts();

    response.when(
      success: (res) {
        getProductResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data} product");
      },
      error: (e) {
        debugPrint("❌ Gagal mengambil product: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mengambil product: ${e.message}")),
        );
      },
    );

    isLoadingGetProduct = false;
    notifyListeners();
  }

  //== POST Product
  Future<void> postProduct(
      BuildContext context, {
        required int idUser,
        required int idKategori,
        required String productName,
        required String productDesc,
        required double productPrice,
        required int productStock,
        required String isActive,
        required File? imageFile,
      }) async {
    isLoadingPostProduct = true;
    notifyListeners();

    final response = await repo.postProduct(
      idUser: idUser,
      idKategori: idKategori,
      productName: productName,
      productDesc: productDesc,
      productPrice: productPrice,
      productStock: productStock,
      isActive: isActive,
      imageFile: imageFile,
    );

    response.when(
      success: (res) {
        postProductResponse = res;
        debugPrint("✅ Product berhasil dibuat: ${productName}");
        if(res.isSuccess == true){
          Nav.toAll(SenaraiDashboard());
        }else{
          NotificationUtils.showDialogError(
            context,
                () {
              Nav.back();
            },
            widget: Text(
              res.message,
              textAlign: TextAlign.center,
            ),
          );
        }
      },
      error: (e) {
        debugPrint("❌ Gagal membuat product: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal membuat product: ${e.message}")),
        );
      },
    );

    isLoadingPostProduct = false;
    notifyListeners();
  }

  //== UPDATE Product
  Future<void> updateProduct(
      BuildContext context, {
        required String idProduct,
        required String idUser,
        required String idKategori,
        required String productName,
        required String productDesc,
        required double productPrice,
        required String productStock,
        required String isActive,
        File? imageFile,
      }) async {
    isLoadingUpdateProduct = true;
    notifyListeners();

    final response = await repo.updateProduct(
      idProduct: idProduct,
      idUser: idUser,
      idKategori: idKategori,
      productName: productName,
      productDesc: productDesc,
      productPrice: productPrice,
      productStock: productStock,
      isActive: isActive,
      imageFile: imageFile,
    );

    response.when(
      success: (res) {
        updateProductResponse = res;
        debugPrint("✅ Product berhasil diupdate: ${productName}");
        Nav.toAll(SenaraiDashboard());
      },
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () {
            Nav.back();
          },
          widget: Text(
            e.message,
            textAlign: TextAlign.center,
          ),
        );
        debugPrint("❌ Gagal update product: ${e.message}");
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Gagal update product: ${e.message}")),
        // );
      },
    );

    isLoadingUpdateProduct = false;
    notifyListeners();
  }

  //== GET Categories
  Future<void> getCategories(BuildContext context, {int page = 1}) async {
    isLoadingGetCategory = true;
    notifyListeners();

    final response = await repo.getCategories(page: page);

    response.when(
      success: (res) {
        getCategoryResponse = res;
        debugPrint("✅ Berhasil mengambil ${res.data?.data.length} category");
      },
      error: (e) {
        debugPrint("❌ Gagal mengambil category: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mengambil category: ${e.message}")),
        );
      },
    );

    isLoadingGetCategory = false;
    notifyListeners();
  }

  //== POST Category
  Future<void> postCategory(
      BuildContext context, {
        required int idUser,
        required String category,
        required String description,
        required String isActive,
        required File? imageFile,
      }) async {
    isLoadingPostCategory = true;
    notifyListeners();

    final response = await repo.postCategory(
      idUser: idUser,
      Categori: category,
      Desc: description,
      isActive: isActive,
      imageFile: imageFile,
    );

    response.when(
      success: (res) {
        postCategoryResponse = res;
        debugPrint("✅ Category berhasil dibuat: $category");
        if(res.isSuccess == true){
          Nav.toAll(SenaraiDashboard());
        }else{
          NotificationUtils.showDialogError(
            context,
                () {
              Nav.back();
            },
            widget: Text(
              res.message,
              textAlign: TextAlign.center,
            ),
          );
        }
      },
      error: (e) {
        debugPrint("❌ Gagal membuat category: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal membuat category: ${e.message}")),
        );
      },
    );

    isLoadingPostCategory = false;
    notifyListeners();
  }

  //== UPDATE Category
  Future<void> updateCategory(
      BuildContext context, {
        required int idUser,
        required int idCategory,
        required String category,
        required String description,
        required String isActive,
        File? imageFile,
      }) async {
    isLoadingUpdateCategory = true;
    notifyListeners();

    final response = await repo.updateCategory(
      idUser: idUser,
      idCategori: idCategory,
      Categori: category,
      Desc: description,
      isActive: isActive,
      imageFile: imageFile,
    );

    response.when(
      success: (res) {
        updateCategoryResponse = res;
        debugPrint("✅ Category berhasil diupdate: $category");
        if(res.isSuccess == true){
          Nav.toAll(SenaraiDashboard());
        }else{
          NotificationUtils.showDialogError(
            context,
                () {
              Nav.back();
            },
            widget: Text(
              res.message,
              textAlign: TextAlign.center,
            ),
          );
        }
      },
      error: (e) {
        debugPrint("❌ Gagal update category: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal update category: ${e.message}")),
        );
      },
    );

    isLoadingUpdateCategory = false;
    notifyListeners();
  }
}
