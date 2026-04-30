import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

import '../../core/utilis/notification_utils.dart';
import '../../presentation/pages/khursus/WebView_Payment.dart';
import '../model/course/res_detail_course.dart';
import '../model/course/res_list_course.dart';
import '../model/course/res_post_payment.dart';
import '../repositories/repository_course.dart';

class ProviderCourse extends ChangeNotifier {
  final RepoCourse repo = RepoCourse();

  // Loading states
  bool isLoadingList = false;
  bool isLoadingDetail = false;

  // Data
  ResGetListCourse? courseListResponse;
  DetailCourseResponse? courseDetailResponse;

  // ---------- GET COURSE LIST ----------
  Future<void> getCourseList(BuildContext context) async {
    isLoadingList = true;
    notifyListeners();

    final response = await repo.getCourseList();

    response.when(
      success: (res) {
        courseListResponse = res;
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

    isLoadingList = false;
    notifyListeners();
  }

  // ---------- GET COURSE DETAIL ----------
  Future<void> getCourseDetail(BuildContext context, int id) async {
    isLoadingDetail = true;
    notifyListeners();

    final response = await repo.getCourseDetail(id);

    response.when(
      success: (res) {
        courseDetailResponse = res;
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

    isLoadingDetail = false;
    notifyListeners();
  }

  bool isLoadingPayment = false;

  // Data
  ResPostPayment? postPaymentResponse;

  // ---------- POST PAYMENT ----------
  Future<void> postPayment(BuildContext context, {required String idCourse}) async {
    isLoadingPayment = true;
    notifyListeners();

    final response = await repo.postPayment(idcourse: idCourse);

    response.when(
      success: (res) {
        postPaymentResponse = res;
        if (res.data?.course == 'Kursus Gratis') {
          NotificationUtils.showDialogSuccess(
            context,
                () {
              Nav.back();
              Nav.back();
            },
            widget: const Text(
              'berjaya',
              textAlign: TextAlign.center,
            ),
          );
        }  else if (res.message == 'You have already joined this course') {
          NotificationUtils.showDialogSuccess(
            context,
                () {
              Nav.back();
              Nav.back();
            },
            widget: Text(
              '${res.message}',
              textAlign: TextAlign.center,
            ),
          );
        }else{
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PaymentWebView(url: res.data?.paymentUrl.toString() ?? ''),
            ),
          );
        }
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

    isLoadingPayment = false;
    notifyListeners();
  }
}
