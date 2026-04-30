import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:rikod_dev/core/utilis/notification_utils.dart';

import '../../presentation/pages/Home/fitur/Renewal/web_view.dart';
import '../data_source/data_global.dart';
import '../model/renewal/res_get_detail_renewal.dart';
import '../model/renewal/res_get_renewal.dart';
import '../model/renewal/res_post_renewal.dart';
import '../repositories/repository_renewal.dart';

class ProviderRenewal extends ChangeNotifier {
  final RepoRenewal repo = RepoRenewal();

  // ---------- STATE ----------
  bool isLoadingCheck = false;
  bool isLoadingDetail = false;
  bool isLoadingPost = false;

  // ---------- DATA ----------
  ResCheckRenewal? checkRenewalResponse;
  ResGetDetailRenewal? detailRenewalResponse;
  ResPostRenewal? postRenewalResponse;

  // ---------- CHECK RENEWAL ----------
  Future<void> checkRenewal(BuildContext context) async {
    isLoadingCheck = true;
    notifyListeners();

    final response = await repo.checkRenewal();

    response.when(
      success: (res) {
        checkRenewalResponse = res;
        dataGlobal.setRenewel(checkRenewalResponse?.data);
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

    isLoadingCheck = false;
    notifyListeners();
  }

  // ---------- DETAIL RENEWAL ----------
  Future<void> detailRenewal(BuildContext context) async {
    isLoadingDetail = true;
    notifyListeners();

    final response = await repo.detailRenewal();

    response.when(
      success: (res) {
        detailRenewalResponse = res;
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

    isLoadingDetail = false;
    notifyListeners();
  }

  // ---------- POST RENEWAL ----------
  Future<void> postRenewal(BuildContext context) async {
    isLoadingPost = true;
    notifyListeners();

    final response = await repo.postRenewal();

    response.when(
      success: (res) {
        postRenewalResponse = res;

        final url = res.data.paymentUrl;
        if (url.isNotEmpty) {
          Nav.toAll(PaymentRenewal(url: url,title: 'Renewal',));
        } else {
          NotificationUtils.showDialogError(
            context,
                () => Navigator.pop(context),
            widget: const Text(
              "URL pembayaran kosong.",
              textAlign: TextAlign.center,
            ),
          );
        }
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

    isLoadingPost = false;
    notifyListeners();
  }
}
