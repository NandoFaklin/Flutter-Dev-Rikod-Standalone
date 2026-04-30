import 'package:rikod_dev/presentation/pages/Rikod/TetapanRikod/tetapan_rikod.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:rikod_dev/presentation/pages/onBoarding/on_Boarding1.dart';
import 'package:flutter/material.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/failure.dart';
import '../../core/utilis/nav_utils.dart';
import '../../core/utilis/notification_utils.dart';
import '../../data/model/payment/res_create_payment.dart';
import '../../data/model/payment/res_package.dart';
import '../../presentation/pages/Auth/Register/succes_boarding1.dart';
import '../../presentation/pages/Rikod/TetapanRikod/web_view.dart';
import '../repositories/repository_payment.dart';

class ProviderPayment extends ChangeNotifier {
  final RepoPaymnet repo = RepoPaymnet();

  //==loading
  bool isLoadingPackages = false;
  bool isLoadingCreatePayment = false;

  //==response
  ResGetPackages? resGetPackages;
  ResCreatePayment? resCreatePayment;

  //==get packages
  Future<void> getPackages(BuildContext context) async {
    isLoadingPackages = true;
    notifyListeners();

    Either<Failure, ResGetPackages> response = await repo.GetPackages();

    response.when(
      error: (e) {
        debugPrint("Gagal ambil packages: ${e.message}");
        // bisa tambahkan dialog error jika perlu
        NotificationUtils.showDialogError(
          context,
          () {
            Nav.back();
          },
          widget: Text(
            'Gagal ambil packages: ${e.message}',
            textAlign: TextAlign.center,
          ),
        );
      },
      success: (res) {
        resGetPackages = res;
      },
    );

    isLoadingPackages = false;
    notifyListeners();
  }

  //==create payment
  Future<void> createPayment(
    BuildContext context,
    String email,
    String idPackage,
    String? type,
  ) async {
    isLoadingCreatePayment = true;
    notifyListeners();

    Either<Failure, ResCreatePayment> response = await repo.CreatePayment(
      email,
      idPackage,
    );

    response.when(
      error: (e) {
        debugPrint("Gagal membuat payment: ${e.message}");
        // bisa tambahkan dialog error jika perlu
      },
      success: (res) {
        resCreatePayment = res;

        if (res.success != true) {
          NotificationUtils.showDialogError(
            context,
                () => Nav.back(),
            widget: Text(
              res.message,
              textAlign: TextAlign.center,
            ),
          );
          return;
        }

        final paymentUrl = res.data?.payment?.paymentUrl;
        final isUpgrade = res.data?.isUpgrade ?? false;

        /// CASE 1: ADA PAYMENT URL → buka halaman pembayaran
        if (paymentUrl != null && paymentUrl.isNotEmpty) {
          if (type == "rikod") {
            Nav.to(
              PaymentPackage(
                url: paymentUrl,
                title: 'Rikod Upgrade',
              ),
            );
          } else if (type == "register") {
            Nav.to(
              PaymentPackage(
                url: paymentUrl,
                title: 'Register Package',
              ),
            );
          }
          return;
        }

        /// CASE 2: TIDAK ADA PAYMENT → berarti upgrade langsung berhasil
        if (isUpgrade && type == "rikod") {
          NotificationUtils.showDialogSuccess(
            context,
                () =>  Nav.toAll(TetapanRikod()),
            widget: Text(
              res.message,
              textAlign: TextAlign.center,
            ),
          );
        } else {
          Nav.toAll(RekodDashboard());
        }
      },

    );

    isLoadingCreatePayment = false;
    notifyListeners();
  }
}
