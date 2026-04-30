import 'package:flutter/material.dart';
import 'package:rikod_dev/core/exceptions/either.dart';
import 'package:rikod_dev/core/exceptions/failure.dart';
import '../model/costumer/res_create_consumer.dart';
import '../model/costumer/res_get_consumer.dart';
import '../model/costumer/res_search_costumer.dart';
import '../model/costumer/res_update_costumer.dart';
import '../repositories/repository_consumer.dart';

class ProviderCustomer extends ChangeNotifier {
  final RepoCustomer repo = RepoCustomer();

  //== Loading states
  bool isLoadingCreate = false;
  bool isLoadingGet = false;
  bool isLoadingSearch = false;
  bool isLoadingUpdate = false;

  //== Responses
  ResCreateCustomer? createResponse;
  ResGetCustomer? getResponse;
  ResSearchCustomer? searchResponse;
  ResUpdateCustomer? updateResponse;


  //== Create Customer
  Future<void> createCustomer(
      BuildContext context, {
        required int idCompany,
        required String customerName,
        required String customerTelp,
        required String customerEmail,
        required String customerAddress,
        String customerImage = '',
      }) async {
    isLoadingCreate = true;
    notifyListeners();

    final response = await repo.createCustomer(
      idCompany: idCompany,
      customerName: customerName,
      customerTelp: customerTelp,
      customerEmail: customerEmail,
      customerAddress: customerAddress,
      customerImage: customerImage,
    );

    response.when(
      error: (e) {
        debugPrint("❌ Gagal membuat customer: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal membuat customer: ${e.message}")),
        );
      },
      success: (res) {
        createResponse = res;
        debugPrint("✅ Customer berhasil dibuat: ${res.data.customerName}");
      },
    );

    isLoadingCreate = false;
    notifyListeners();
  }

  //== Get All Customers
  int _currentPage = 1;
  bool _hasMore = true;
  bool isLoadingMore = false;
  bool get hasMore => _hasMore;

  List customers = [];
  void resetPagination() {
    _currentPage = 1;
    _hasMore = true;
    customers.clear();
  }

  Future<void> getCustomers(
      BuildContext context, {
        bool loadMore = false,
        bool refresh = false,
      }) async {
    // ⛔ Cegah double hit
    if (isLoadingGet || isLoadingMore) return;

    // 🔄 REFRESH
    if (refresh) {
      isLoadingGet = true;
      resetPagination();
      _hasMore = true;
      customers.clear();
    }
    // 📥 LOAD MORE
    else if (loadMore) {
      if (!_hasMore) return;
      isLoadingMore = true;
    }
    // 🚀 FIRST LOAD
    else {
      isLoadingGet = true;
      resetPagination();
    }

    notifyListeners();

    final response = await repo.getCustomers(page: _currentPage);

    response.when(
      error: (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      },
      success: (res) {
        final newData = res.data;

        // 🔚 Jika data kurang dari limit → habis
        if (newData.length < 1000) {
          _hasMore = false;
        }

        customers.addAll(newData);
        _currentPage++;
      },
    );

    isLoadingGet = false;
    isLoadingMore = false;
    notifyListeners();
  }



  //== Search Customer
  Future<void> searchCustomer(
      BuildContext context, {
        required String customerName,
        required String idCompany,
      }) async {
    isLoadingSearch = true;
    notifyListeners();

    final response = await repo.searchCustomer(
      customerName: customerName,
      idCompany: idCompany,
    );

    response.when(
      error: (e) {
        debugPrint("❌ Gagal mencari customer: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mencari customer: ${e.message}")),
        );
      },
      success: (res) {
        searchResponse = res;
        debugPrint("✅ Ditemukan ${res.data.length} customer");
      },
    );

    isLoadingSearch = false;
    notifyListeners();
  }

  //== Update Customer
  Future<void> updateCustomer(
      BuildContext context, {
        required int idCustomer,
        required String customerName,
        required String customerTelp,
        required String customerEmail,
        required String customerAddress,
        String customerImage = '',
      }) async {
    isLoadingUpdate = true;
    notifyListeners();

    final response = await repo.updateCustomer(
      idCustomer: idCustomer,
      customerName: customerName,
      customerTelp: customerTelp,
      customerEmail: customerEmail,
      customerAddress: customerAddress,
      customerImage: customerImage,
    );

    response.when(
      error: (e) {
        debugPrint("❌ Gagal update customer: ${e.message}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal update customer: ${e.message}")),
        );
      },
      success: (res) {
        updateResponse = res;
        debugPrint("✅ Customer berhasil diupdate: ${res.data.customerName}");
      },
    );

    isLoadingUpdate = false;
    notifyListeners();
  }
}
